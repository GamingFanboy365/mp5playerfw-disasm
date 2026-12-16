#!/usr/bin/env python3
# SPDX-License-Identifier: CC0-1.0
"""Check tools/emu_keyfile.py against the firmware's own game-decryption code.

Runs the code of libgb1.so (gnuboy core of ff.fw; it keeps its symbol table) in a
Unicorn MIPS32 little-endian emulator and compares every result with emu_keyfile.py:

  1. primitives: XYZ_070/071 (fold), GetCRCNumber, XYZ_064 (RC4), XYZ_023 (key swap),
     XYZ_067 (game cipher), on random data, plus RC4's published test vector;
  2. key files: each one is passed to GameCheckAndDecryptInit with a matching game;
     the in-place decoded buffer and the result are compared; a damaged copy too;
  3. synthetic games built by emu_keyfile.make_game for versions 0xA1, 0xD6, 0xD7
     (with key files) and 0x10 / 0x01 / 0x78 (key buffer absent, ignored, or 16 bytes
     as libg1 passes it): GameCheckAndDecryptInit + GameDecrypt called directly; a
     valid but wrong key file; key versions with no key file;
  4. negative cases: each damaged trailer must give the same result code;
  5. gnuboy's rom_load run on whole files, with fopen/fseek/ftell/fread/malloc/printf
     answered in Python: trailer at the end, the 8192-byte cap, key mode 2.

Other cores (stripped) can be given with --core. Their GameCheckAndDecryptInit and
GameDecrypt are found by matching libgb1's instructions (call targets and address
constants masked) and run through tests 2-4. A copy that does not match (libmmmfp.so)
is found by the key-file constant instead and also gets its version-0x78 path tested.

usage: emu_verify_gnuboy.py LIBGB1_SO [--keys FILE...] [--core SO...] [--seed N] [-v]

Nothing from the firmware is stored here: the code is read from the given files.
Needs the `unicorn` (2.x) and `pyelftools` packages.
"""
import argparse
import os
import random
import struct
import sys

from elftools.elf.elffile import ELFFile
from unicorn import Uc, UcError, UC_ARCH_MIPS, UC_MODE_MIPS32, UC_MODE_LITTLE_ENDIAN, \
    UC_HOOK_INTR, UC_HOOK_CODE
from unicorn.mips_const import UC_MIPS_REG_PC, UC_MIPS_REG_SP, UC_MIPS_REG_RA, \
    UC_MIPS_REG_V0, UC_MIPS_REG_V1, UC_MIPS_REG_A0, UC_MIPS_REG_A1, UC_MIPS_REG_A2, \
    UC_MIPS_REG_A3, UC_MIPS_REG_GP, UC_MIPS_REG_T9, UC_MIPS_REG_CP0_STATUS, \
    UC_CPU_MIPS32_74KF

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import emu_keyfile as ek  # noqa: E402

RET = 0x00100000           # return trap (mapped, never executed)
STACK, STACK_SIZE = 0x7F000000, 0x100000
HEAP, HEAP_SIZE = 0x60000000, 0x400000
STACK_FILL = 0xA5          # so "uninitialised" stack bytes are known
ARGS = (UC_MIPS_REG_A0, UC_MIPS_REG_A1, UC_MIPS_REG_A2, UC_MIPS_REG_A3)


def page(x, up=False):
    return (x + 0xFFF) & ~0xFFF if up else x & ~0xFFF


class Core:
    """One core .so loaded into its own Unicorn instance."""

    def __init__(self, path):
        self.path = path
        self.name = os.path.basename(path)
        with open(path, "rb") as fh:
            elf = ELFFile(fh)
            self.segs = []
            for s in elf.iter_segments():
                if s["p_type"] == "PT_LOAD":
                    self.segs.append((s["p_vaddr"], s["p_memsz"], s.data()))
            self.syms = {}
            st = elf.get_section_by_name(".symtab")
            if st is not None:
                for sym in st.iter_symbols():
                    if sym.name and sym["st_value"]:
                        self.syms[sym.name] = sym["st_value"]
        self.uc = Uc(UC_ARCH_MIPS, UC_MODE_MIPS32 + UC_MODE_LITTLE_ENDIAN)
        # The cores use DSP-ASE loads (lbux): pick a CPU with DSP and set Status.MX.
        self.uc.ctl_set_cpu_model(UC_CPU_MIPS32_74KF)
        self.uc.reg_write(UC_MIPS_REG_CP0_STATUS,
                          self.uc.reg_read(UC_MIPS_REG_CP0_STATUS) | 1 << 24)
        lo = page(min(a for a, _, _ in self.segs))
        hi = page(max(a + n for a, n, _ in self.segs), True)
        self.uc.mem_map(lo, hi - lo)
        for a, _, d in self.segs:
            self.uc.mem_write(a, d)
        self.text = (lo, self.segs[0][0] + self.segs[0][1])
        self.uc.mem_map(RET, 0x1000)
        self.uc.mem_map(STACK - STACK_SIZE, STACK_SIZE)
        self.uc.mem_map(HEAP, HEAP_SIZE)
        self.uc.hook_add(UC_HOOK_INTR, self._intr)
        self.sysnames = self._syscall_stubs()
        self.handlers = {}
        self.log = []
        self.reset_heap()

    # -- memory helpers --
    def reset_heap(self):
        self.brk = HEAP

    def alloc(self, data_or_size):
        n = data_or_size if isinstance(data_or_size, int) else len(data_or_size)
        a = self.brk
        self.brk = (self.brk + max(n, 1) + 15) & ~15
        if self.brk > HEAP + HEAP_SIZE:
            raise MemoryError("emulated heap full")
        if not isinstance(data_or_size, int):
            self.uc.mem_write(a, bytes(data_or_size))
        return a

    def read(self, a, n):
        return bytes(self.uc.mem_read(a, n))

    def cstr(self, a, limit=256):
        b = self.read(a, limit)
        return b.split(b"\0")[0]

    def u32(self, a):
        return struct.unpack("<I", self.read(a, 4))[0]

    def code(self, addr, n):
        return self.read(addr, n)

    # -- syscall stubs (lui v1,MOD; [ori v1,v1,FUNC;] syscall) --
    def _syscall_stubs(self):
        names = {}
        for name, a in self.syms.items():
            try:
                w = struct.unpack("<3I", self.code(a, 12))
            except UcError:
                continue
            if w[0] >> 16 == 0x3C03 and w[1] >> 16 == 0x3463 and w[2] == 0x0000000C:
                names[(w[0] & 0xFFFF) << 16 | (w[1] & 0xFFFF)] = name
            elif w[0] >> 16 == 0x3C03 and w[1] == 0x0000000C:
                names[(w[0] & 0xFFFF) << 16] = name
        return names

    def _intr(self, uc, intno, _):
        num = uc.reg_read(UC_MIPS_REG_V1)
        name = self.sysnames.get(num, f"syscall {num:#x}")
        h = self.handlers.get(name)
        if h is None:
            self.log.append(f"unhandled {name}")
            uc.emu_stop()
            return
        args = [uc.reg_read(r) for r in ARGS]
        sp = uc.reg_read(UC_MIPS_REG_SP)
        args += list(struct.unpack("<4I", self.read(sp + 16, 16)))
        uc.reg_write(UC_MIPS_REG_V0, h(*args) & 0xFFFFFFFF)
        uc.reg_write(UC_MIPS_REG_PC, uc.reg_read(UC_MIPS_REG_RA))

    # -- calling --
    def call(self, addr, *args, limit=50_000_000):
        """Call addr(args...) with the o32 ABI; returns v0."""
        uc = self.uc
        uc.mem_write(STACK - STACK_SIZE, bytes([STACK_FILL]) * STACK_SIZE)
        sp = STACK - 0x1000
        stack_args = args[4:]
        uc.mem_write(sp + 16, b"".join(struct.pack("<I", x & 0xFFFFFFFF) for x in stack_args))
        for r, x in zip(ARGS, args[:4]):
            uc.reg_write(r, x & 0xFFFFFFFF)
        uc.reg_write(UC_MIPS_REG_SP, sp)
        uc.reg_write(UC_MIPS_REG_RA, RET)
        uc.reg_write(UC_MIPS_REG_T9, addr)
        if "_gp" in self.syms:
            uc.reg_write(UC_MIPS_REG_GP, self.syms["_gp"])
        uc.emu_start(addr, RET, count=limit)
        pc = uc.reg_read(UC_MIPS_REG_PC)
        if pc != RET:
            raise RuntimeError(f"{self.name}: stopped at {pc:#x} ({'; '.join(self.log[-3:])})")
        return uc.reg_read(UC_MIPS_REG_V0)


def find_like(ref, ref_addr, size, other):
    """Find in `other` a function matching ref's instructions at ref_addr..+size.

    Masked: jal targets, and the 16-bit immediates of lui/addiu/ori/lw/sw/lwl/lwr
    (address constants and gp offsets differ between modules). Returns the address
    and the number of words that differ after masking (0 = same code).
    """
    def mask(words):
        out = []
        for w in words:
            op = w >> 26
            if op in (0x02, 0x03):
                out.append(op << 26)
            elif op in (0x0F, 0x09, 0x0D, 0x22, 0x26):  # lui addiu ori lwl lwr
                out.append(w & 0xFFFF0000)
            else:
                out.append(w)
        return out
    rw = struct.unpack(f"<{size // 4}I", ref.code(ref_addr, size))
    rm = mask(rw)
    lo, hi = other.text
    blob = other.code(lo, hi - lo)
    allw = struct.unpack(f"<{len(blob) // 4}I", blob[: len(blob) // 4 * 4])
    allm = mask(allw)
    anchor = rm[:6]
    best = None
    for i in range(len(allm) - len(rm)):
        if allm[i:i + 6] == anchor:
            diff = sum(1 for a, b in zip(rm, allm[i:i + len(rm)]) if a != b)
            if best is None or diff < best[1]:
                best = (lo + 4 * i, diff)
    return best


def find_by_prologue(ref, ref_addr, other):
    """Fallback for a core compiled differently: find the key-file constant 0x10030424
    (lui 0x1003 / ori 0x424), then the nearest earlier instruction equal to the first
    word of ref's function at ref_addr (its stack-frame prologue) and the nearest later
    one equal to the first word of GameDecrypt. Returns (check, decrypt) or None."""
    lo, hi = other.text
    blob = other.code(lo, hi - lo)
    w = struct.unpack(f"<{len(blob) // 4}I", blob[: len(blob) // 4 * 4])
    p1 = struct.unpack("<I", ref.code(ref_addr, 4))[0]
    p2 = struct.unpack("<I", ref.code(ref.syms["GameDecrypt"], 4))[0]
    for i in range(len(w) - 2):
        if w[i] >> 16 == 0x3C18 and w[i] & 0xFFFF == 0x1003 and \
                any(x & 0xFC00FFFF == 0x34000424 for x in w[i + 1:i + 3]):
            a = next((j for j in range(i, max(i - 400, 0), -1) if w[j] == p1), None)
            b = next((j for j in range(i, min(i + 400, len(w))) if w[j] == p2), None)
            if a is not None and b is not None:
                return lo + 4 * a, lo + 4 * b
    return None


class Results:
    def __init__(self, verbose):
        self.ok = self.bad = 0
        self.verbose = verbose
        self.failures = []

    def check(self, cond, what):
        if cond:
            self.ok += 1
            if self.verbose:
                print("  pass", what)
        else:
            self.bad += 1
            self.failures.append(what)
            print("  FAIL", what)


# ---------------------------------------------------------------- the tests

class Crypto:
    """Callable wrappers around one core's GameCheckAndDecryptInit / GameDecrypt."""

    def __init__(self, core, gcadi, gdec, mmmfp=False):
        self.c, self.gcadi, self.gdec, self.mmmfp = core, gcadi, gdec, mmmfp

    def check(self, enc, trailer, keyfile=None, keylen=None):
        """Call GameCheckAndDecryptInit the way rom_load does.

        Returns (result, encryption flag, key out, data after the call, key buffer after)."""
        c = self.c
        c.reset_heap()
        flag = c.alloc(b"\x77\x77\x77\x77")
        buf = c.alloc(enc)
        tr = c.alloc(trailer)
        kout = c.alloc(b"\xEE" * 32)
        kbuf = c.alloc(keyfile if keyfile is not None else b"\x5A" * 64)
        if keylen is None:
            keylen = len(keyfile) if keyfile is not None else 0
        ret = c.call(self.gcadi, flag, buf, len(enc), tr, ek.TRAILER, kout, kbuf, keylen)
        ret = struct.unpack("<i", struct.pack("<I", ret))[0]
        return (ret, c.read(flag, 1)[0], c.read(kout, 32), c.read(buf, len(enc)),
                c.read(kbuf, 64))

    def decrypt(self, enc, key):
        c = self.c
        c.reset_heap()
        src = c.alloc(enc)
        dst = c.alloc(len(enc))
        k = c.alloc(key)
        c.call(self.gdec, src, dst, len(enc), k)
        return c.read(dst, len(enc))


def test_primitives(c, R, rng):
    s = c.syms
    print(f"[{c.name}] primitives")
    lens = [0, 1, 5, 19, 20, 21, 50, 108, 255, 256, 1000, 5119, 8192]
    for n in lens:
        data = bytes(rng.getrandbits(8) for _ in range(n))
        c.reset_heap()
        p = c.alloc(data)
        out = c.alloc(20)
        c.call(s["XYZ_070"], p, n, out)
        R.check(c.read(out, 20) == ek.fold20(data, xyz070=True), f"XYZ_070 fold20 len {n}")
        if n > 5119:   # XYZ_070 counts 20-byte blocks in a u8: it skips data past that
            R.check(c.read(out, 20) != ek.fold20(data), f"XYZ_070 len {n} differs from a full fold")
        R.check(c.call(s["GetCRCNumber"], p, n) == ek.fold_check(data),
                f"GetCRCNumber len {n}")
        if n:
            sig = c.alloc(ek.fold20(data))
            sig = c.alloc(ek.fold20(data, xyz070=True))
            R.check(c.call(s["XYZ_071"], p, sig, n) & 0xFF == 0, f"XYZ_071 accepts len {n}")
        for kl in (1, 5, 16, 32):
            key = bytes(rng.getrandbits(8) for _ in range(kl))
            c.reset_heap()
            kp, bp, st = c.alloc(key), c.alloc(data), c.alloc(258)
            c.call(s["XYZ_064"], kp, kl, bp, n, st)
            R.check(c.read(bp, n) == ek.rc4(key, data), f"XYZ_064 RC4 key {kl} len {n}")
        key = bytes(rng.getrandbits(8) for _ in range(32))
        c.reset_heap()
        kp, bp, st = c.alloc(key), c.alloc(data), c.alloc(258)
        c.call(s["XYZ_067"], kp, 3, bp, n, st)
        R.check(c.read(bp, n) == ek.game_cipher(key, data), f"XYZ_067 game cipher len {n}")
    # RC4 published test vector (key "Key", text "Plaintext")
    c.reset_heap()
    kp, bp, st = c.alloc(b"Key"), c.alloc(b"Plaintext"), c.alloc(258)
    c.call(s["XYZ_064"], kp, 3, bp, 9, st)
    R.check(c.read(bp, 9).hex() == "bbf316e8d940af0ad3" == ek.rc4(b"Key", b"Plaintext").hex(),
            "RC4 test vector")
    for idx in (3, 0x00, 0x0F, 0x21, 0xF5):
        key = bytes(range(32))
        c.reset_heap()
        kp, op = c.alloc(key), c.alloc(32)
        c.call(s["XYZ_023"], kp, op, 32, idx)
        R.check(c.read(op, 32) == ek.swap_key(key, idx), f"XYZ_023 swap index {idx:#x}")


def test_keyfiles(cr, R, keyfiles, rng):
    print(f"[{cr.c.name}] key files")
    rom = bytes(rng.getrandbits(8) for _ in range(300))
    for path, raw in keyfiles:
        k = ek.decode_keyfile(raw)
        R.check(k["crc_ok"], f"{os.path.basename(path)}: emu_keyfile checksum ok")
        game = ek.make_game(rom, 0xD6, raw)
        enc, _, tr = ek.split_game(game)
        ret, flag, _, _, kbuf = cr.check(enc, tr, raw)
        R.check(ret == 0 and flag == 1, f"{os.path.basename(path)}: firmware accepts it (ret {ret})")
        R.check(kbuf == k["decoded"],
                f"{os.path.basename(path)}: firmware's in-place decode equals emu_keyfile's")
        bad = bytearray(raw)
        bad[40] ^= 0x01
        ret, flag, _, _, _ = cr.check(enc, tr, bytes(bad))
        py = ek.check_game(tr, enc, bytes(bad))
        R.check(ret == 2 and py["result"] == 2 and not ek.decode_keyfile(bytes(bad))["crc_ok"],
                f"{os.path.basename(path)} with one bit flipped: both refuse with 2 (fw {ret})")


def game_cases(keyfiles):
    cases = []
    distinct = {}
    for p, raw in keyfiles:
        distinct.setdefault(raw, p)
    for raw, p in distinct.items():
        for v in ek.KEY_VERSIONS:
            cases.append((v, raw, os.path.basename(p), 64))
    cases.append((0x10, None, "none", 0))
    cases.append((0x01, keyfiles[0][1], os.path.basename(keyfiles[0][0]) + " (ignored)", 64))
    cases.append((0x78, os.urandom(16) + bytes(48), "16-byte oem key (as libg1)", 16))
    return cases


def test_games(cr, R, keyfiles, rng):
    print(f"[{cr.c.name}] synthetic games: GameCheckAndDecryptInit + GameDecrypt")
    for v, kf, kname, klen in game_cases(keyfiles):
        for size, elen in ((1, 1), (300, 100), (20000, 8192), (9000, 4096)):
            rom = bytes(rng.getrandbits(8) for _ in range(size))
            mk_kf = kf if v in ek.KEY_VERSIONS else None
            game = ek.make_game(rom, v, mk_kf, elen)
            enc, rest, tr = ek.split_game(game)
            ret, flag, key, data, _ = cr.check(enc, tr, kf, klen)
            kb = kf[:klen] if kf is not None and klen else None
            py = ek.check_game(tr, enc, kb, cr.mmmfp)
            tag = f"ver {v:#04x} key {kname} rom {size} elen {elen}"
            if cr.mmmfp and v == 0x78:
                # libmmmfp decrypts a 0x78 trailer with a different key: refused (3)
                R.check(ret == 3 and py["result"] == 3,
                        f"{tag}: refused by both, no device list (fw {ret}, py {py['result']})")
                continue
            R.check(ret == 0 and flag == 1 and py["result"] == 0 and not py["problems"],
                    f"{tag}: accepted (fw ret {ret} flag {flag}; py {py['result']})")
            R.check(key == py["key"], f"{tag}: same game key")
            R.check(data == py["data"], f"{tag}: same data after key-file pass")
            plain = cr.decrypt(data, key)
            R.check(plain + rest == rom, f"{tag}: GameDecrypt gives the original ROM")
            R.check(ek.decrypt_game(game, kb, cr.mmmfp)[0] == rom,
                    f"{tag}: emu_keyfile.decrypt_game gives the original ROM")
    # A valid key file that is not the game's: nothing detects it, the output is garbage.
    distinct = list({raw: p for p, raw in keyfiles}.items())
    if len(distinct) > 1:
        rom = bytes(rng.getrandbits(8) for _ in range(500))
        (right, _), (wrong, wname) = distinct[0], distinct[1]
        for v in ek.KEY_VERSIONS:
            game = ek.make_game(rom, v, right, 300)
            enc, rest, tr = ek.split_game(game)
            ret, flag, key, data, _ = cr.check(enc, tr, wrong, 64)
            py = ek.check_game(tr, enc, wrong)
            R.check(ret == 0 == py["result"] and key == py["key"] and data == py["data"]
                    and cr.decrypt(data, key) != rom[:300],
                    f"ver {v:#x} with another valid key file ({os.path.basename(wname)}): "
                    f"accepted by both (fw {ret}), decrypts to garbage")
    # Key versions with no key file: the firmware does not refuse.
    rom = bytes(rng.getrandbits(8) for _ in range(500))
    for v in ek.KEY_VERSIONS:
        game = ek.make_game(rom, v, keyfiles[0][1], 200)
        enc, rest, tr = ek.split_game(game)
        ret, flag, key, data, _ = cr.check(enc, tr, None, 0)
        py = ek.check_game(tr, enc, None)
        base = py["key"]
        if v == 0xA1:
            expect = ek.xor(base, bytes([ek_stack_byte()]) * 32)
            R.check(ret == 0 and key == expect,
                    f"ver {v:#x} without key file: fw returns 0, key XORed with stack bytes")
        else:
            expect = ek.game_cipher(bytes([ek_stack_byte()]) * 32, enc)
            R.check(ret == 0 and key == base and data == expect,
                    f"ver {v:#x} without key file: fw returns 0, data run through stack-byte key")
        R.check(py["result"] == 0 and any("needs a 64-byte key file" in p for p in py["problems"]),
                f"ver {v:#x} without key file: emu_keyfile warns")


def ek_stack_byte():
    return STACK_FILL


def damage(tr, enc):
    """Yield (name, trailer, enc) with one thing wrong, re-signing where needed."""
    def resign(h):
        # decrypt 0x38..0x69, recompute the signature, encrypt again
        h = bytearray(h)
        h[0x38:0x6A] = ek.rc4(bytes(h[0x28:0x38]), bytes(h[0x38:0x6A]))
        h[0x6C:0x80] = ek.fold20(bytes(h[:0x6C]))
        h[0x38:0x6A] = ek.rc4(bytes(h[0x28:0x38]), bytes(h[0x38:0x6A]))
        return bytes(h)

    def edit(off, val, sign=True, fmt="B"):
        h = bytearray(tr)
        struct.pack_into("<" + fmt, h, off, val)
        return resign(h) if sign else bytes(h)
    yield "magic byte 0", edit(0, 0x12), enc
    yield "magic byte 15", edit(15, 0x76), enc
    yield "File_Header_Length 0x81", edit(0x14, 0x81, fmt="i"), enc
    yield "File_Header_Length 0", edit(0x14, 0, fmt="i"), enc
    yield "Encrypt_Length + 1", edit(0x18, len(enc) + 1, fmt="i"), enc
    yield "data one byte short", tr, enc[:-1]
    yield "Content_Format 2", edit(0x1D, 2), enc
    yield "Device_Type 4", edit(0x1F, 4), enc
    yield "signature algorithm 2", edit(0x6B, 2), enc
    yield "Cipher_AL_ID 7", edit(0x6A, 7), enc
    yield "signature byte flipped", edit(0x70, tr[0x70] ^ 1, sign=False), enc
    yield "DiskSN changed without re-signing", edit(0x38, tr[0x38] ^ 1, sign=False), enc
    yield "CRC_Number_EncryptData + 1", edit(0x20, (struct.unpack_from("<I", tr, 0x20)[0] + 1)
                                             & 0xFFFFFFFF, fmt="I"), enc
    yield "encrypted data byte flipped", tr, bytes([enc[0] ^ 1]) + enc[1:]
    yield "Device_Type 4 and Content_Format 4 and Cipher 8", None, enc


def test_negative(cr, R, keyfiles, rng):
    print(f"[{cr.c.name}] damaged trailers: same result code")
    rom = bytes(rng.getrandbits(8) for _ in range(1000))
    for v, kf in ((0xD6, keyfiles[0][1]), (0x10, None)):
        game = ek.make_game(rom, v, kf, 600)
        enc, _, tr = ek.split_game(game)
        for name, t, e in damage(tr, enc):
            if t is None:   # several fields at once, consistent: content format must be 3
                h = bytearray(tr)
                h[0x38:0x6A] = ek.rc4(bytes(h[0x28:0x38]), bytes(h[0x38:0x6A]))
                h[0x1D], h[0x1F], h[0x6A] = 4, 4, 8
                h[0x6C:0x80] = ek.fold20(bytes(h[:0x6C]))
                h[0x38:0x6A] = ek.rc4(bytes(h[0x28:0x38]), bytes(h[0x38:0x6A]))
                t = bytes(h)
            ret, flag, _, _, _ = cr.check(e, t, kf)
            py = ek.check_game(t, e, kf)
            pr = py["result"]
            if isinstance(pr, str):     # no magic: firmware returns memcmp's nonzero value
                same = ret != 0 and flag == 0 and py["encryption"] == 0
            else:
                same = ret == pr and ret != 0 and flag == py["encryption"] == 1
            R.check(same, f"ver {v:#04x} {name}: fw {ret} flag {flag}, py {pr}")


def edit_key_field(tr, fn, mmmfp78=True):
    """Decrypt a trailer's 50 hidden bytes, let fn change them, re-sign, encrypt again."""
    h = bytearray(tr)
    k = ek.trailer_key(h, mmmfp78)
    h[0x38:0x6A] = ek.rc4(k, bytes(h[0x38:0x6A]))
    fn(h)
    h[0x6C:0x80] = ek.fold20(bytes(h[:0x6C]))
    h[0x38:0x6A] = ek.rc4(k, bytes(h[0x38:0x6A]))
    return bytes(h)


def test_mmmfp78(cr, R, rng):
    """libmmmfp's extra path: version 0x78 with a 16-byte buffer (device-code list)."""
    print(f"[{cr.c.name}] version 0x78 with a 16-byte oem buffer (device-code list)")
    rom = bytes(rng.getrandbits(8) for _ in range(3000))
    many = [rng.choice((0x20, 0x34, 0x3C)) for _ in range(30)] + [0xC4]
    lists = ([0x20], [0x34, 0x3C], [0xC4, 0x01, 0xFF], many, [0x3C] * 31)
    for devs in lists:
        game = ek.make_game(rom, 0x78, None, 2000, devices=devs)
        enc, rest, tr = ek.split_game(game)
        for code in (0x20, 0x23, 0x34, 0x3C, 0xC4, 0xC7, 0x10, 0x01, 0xFF):
            oem = bytearray(rng.getrandbits(8) for _ in range(16))
            oem[6] = code
            oem = bytes(oem)
            ret, flag, key, data, _ = cr.check(enc, tr, oem, 16)
            py = ek.check_game(tr, enc, oem, True)
            tag = f"0x78 list {bytes(devs[:4]).hex()}{'..' if len(devs) > 4 else ''} " \
                  f"(n={len(devs)}) device byte {code:#04x}"
            ok = ret == py["result"]
            if ok and ret == 0:
                ok = key == py["key"] and cr.decrypt(data, key) + rest == rom \
                    and ek.decrypt_game(game, oem, True)[0] == rom
            R.check(ok, f"{tag}: fw {ret}, py {py['result']}")
        # the same game through a key file or no buffer: the normal path, which
        # decrypts the trailer with the unswapped key and so fails the signature (3)
        for kb, kl in ((None, 0), (bytes(64), 64)):
            ret, *_ = cr.check(enc, tr, kb, kl)
            py = ek.check_game(tr, enc, kb, True)
            R.check(ret == 3 == py["result"],
                    f"0x78 list game with {kl}-byte buffer: fw {ret}, py {py['result']}")
    # list length out of range: 0, 32, 0x80 (signed byte -128)
    game = ek.make_game(rom, 0x78, None, 2000, devices=[0x20])
    enc, rest, tr = ek.split_game(game)
    for n in (0, 32, 0x80, 31):
        t2 = edit_key_field(tr, lambda h: h.__setitem__(0x4A, n))
        oem = bytes(6) + b"\x20" + bytes(9)
        ret, *_ = cr.check(enc, t2, oem, 16)
        py = ek.check_game(t2, enc, oem, True)
        R.check(ret == py["result"] and (ret == 15) == (n != 31),
                f"0x78 list length byte {n:#x}: fw {ret}, py {py['result']}")
    # other versions with a 16-byte buffer: the buffer is ignored
    game = ek.make_game(rom, 0x10, None, 500)
    enc, rest, tr = ek.split_game(game)
    ret, flag, key, data, _ = cr.check(enc, tr, bytes(16), 16)
    py = ek.check_game(tr, enc, bytes(16), True)
    R.check(ret == 0 == py["result"] and key == py["key"],
            f"version 0x10 with a 16-byte buffer: accepted by both (fw {ret})")


def test_rom_load(c, R, keyfiles, rng):
    """Run gnuboy's own rom_load on whole files (trailer at the end, length cap)."""
    s = c.syms
    need = ("rom_load", "romfile", "P1_key_code", "P1_key_file_len", "P1_key_code_mode",
            "pbBuffer", "Encryption", "GameDecrypt", "GameCheckAndDecryptInit", "loader_unload")
    if any(n not in s for n in need):
        print(f"[{c.name}] rom_load test skipped (symbols missing)")
        return
    print(f"[{c.name}] rom_load on whole files (stubbed fopen/fseek/ftell/fread/malloc/printf)")
    state = {}

    def fopen(name, mode, *_):
        state["pos"] = 0
        return 0x4F11E

    def fseek(fp, off, whence, *_):
        off = struct.unpack("<i", struct.pack("<I", off))[0]
        state["pos"] = [0, state["pos"], len(state["file"])][whence] + off
        return 0

    def ftell(fp, *_):
        return state["pos"]

    def fread(buf, size, n, fp, *_):
        d = state["file"][state["pos"]: state["pos"] + size * n]
        c.uc.mem_write(buf, d)
        state["pos"] += len(d)
        return len(d) // size if size else 0

    def malloc(n, *_):
        return c.alloc(n)

    def printf(fmt, a1, a2, a3, *_):
        f = c.cstr(fmt).decode("latin-1")
        try:
            args = [c.cstr(x).decode("latin-1") if "%s" in f and i == 0 else x
                    for i, x in enumerate((a1, a2, a3))]
            f = f % tuple(args[: f.count("%") - 2 * f.count("%%")])
        except (TypeError, ValueError, UcError):
            pass
        state["printed"].append(f.strip())
        return 0

    c.handlers.update(fopen=fopen, fseek=fseek, ftell=ftell, fread=fread, malloc=malloc,
                      malloc_dma=malloc, printf=printf, fclose=lambda *a: 0, free=lambda *a: 0)
    stops = {}

    def on_code(uc, addr, size, _):
        if addr == s["GameDecrypt"]:
            stops["dec_ret"] = uc.reg_read(UC_MIPS_REG_RA)
            stops["dec_args"] = [uc.reg_read(r) for r in ARGS]
        elif addr == s["GameCheckAndDecryptInit"]:
            stops["chk_ret"] = uc.reg_read(UC_MIPS_REG_RA)
        elif addr == stops.get("chk_ret"):
            stops["chk_v0"] = uc.reg_read(UC_MIPS_REG_V0)
            stops.pop("chk_ret")
            if c.read(s["Encryption"], 1)[0] == 0 or stops["chk_v0"]:
                stops["why"] = "check returned"
                uc.emu_stop()
        elif addr == stops.get("dec_ret"):
            stops["why"] = "decrypted"
            uc.emu_stop()
        elif addr == s["loader_unload"]:
            stops["why"] = "loader_unload"
            uc.emu_stop()
        elif addr == s.get("loadfile"):
            stops["why"] = "plain load"
            uc.emu_stop()
    lo, hi = c.text
    hook = c.uc.hook_add(UC_HOOK_CODE, on_code, begin=lo, end=hi)
    c.uc.ctl_flush_tb()   # code translated by earlier tests has no hook in it

    def run(game, kf, klen, mode=0):
        c.reset_heap()
        stops.clear()
        state.update(file=game, printed=[], pos=0)
        name = c.alloc(b"/mnt/sdisk/test.gb\0")
        c.uc.mem_write(s["romfile"], struct.pack("<I", name))
        c.uc.mem_write(s["P1_key_code"], (kf or bytes(64))[:64].ljust(64, b"\0"))
        c.uc.mem_write(s["P1_key_file_len"], struct.pack("<I", klen))
        c.uc.mem_write(s["P1_key_code_mode"], struct.pack("<I", mode))
        try:
            c.call(s["rom_load"])
        except RuntimeError:
            pass   # stopped by the hook on purpose
        out = None
        if stops.get("why") == "decrypted":
            dst, n = stops["dec_args"][1], stops["dec_args"][2]
            out = c.read(dst, n)
        return stops.get("why"), stops.get("chk_v0"), out, state["printed"]

    for v, kf, kname, klen in game_cases(keyfiles):
        if v == 0x78:
            continue   # the 16-byte oem key path exists only in libg1
        for size, elen in ((300, 100), (20000, 8192), (40000, 1)):
            rom = bytes(rng.getrandbits(8) for _ in range(size))
            game = ek.make_game(rom, v, kf if v in ek.KEY_VERSIONS else None, elen)
            why, v0, out, printed = run(game, kf, klen)
            tag = f"ver {v:#04x} key {kname} rom {size} elen {elen}"
            R.check(why == "decrypted" and v0 == 0 and out == rom[:elen],
                    f"{tag}: rom_load decrypts the first Encrypt_Length bytes ({why}, {v0})")
            R.check(any(p == "result=0,Encryption=1" for p in printed),
                    f"{tag}: firmware prints result=0,Encryption=1")
    # Encrypt_Length above the cap: rom_load reads 8192 bytes, the check then refuses (4).
    rom = bytes(rng.getrandbits(8) for _ in range(20000))
    game = bytearray(ek.make_game(rom, 0x10, None, 8192))
    h = bytearray(game[-128:])
    h[0x38:0x6A] = ek.rc4(bytes(h[0x28:0x38]), bytes(h[0x38:0x6A]))
    struct.pack_into("<i", h, 0x18, 10000)
    h[0x6C:0x80] = ek.fold20(bytes(h[:0x6C]))
    h[0x38:0x6A] = ek.rc4(bytes(h[0x28:0x38]), bytes(h[0x38:0x6A]))
    game[-128:] = h
    why, v0, out, printed = run(bytes(game), None, 0)
    enc, _, tr = ek.split_game(bytes(game))
    py = ek.check_game(tr, enc)
    R.check(v0 == 4 and py["result"] == 4,
            f"Encrypt_Length 10000 (> 8192): fw {v0}, py {py['result']}")
    # Key mode 2 refuses versions other than 0xA1/0xD6/0xD7 before the check.
    game = ek.make_game(rom, 0x10, None, 100)
    why, v0, out, printed = run(game, None, 0, mode=2)
    R.check(v0 is None and any("not support" in p for p in printed),
            f"key mode 2, ver 0x10: refused before the check ({why})")
    game = ek.make_game(rom, 0xD7, keyfiles[0][1], 100)
    why, v0, out, printed = run(game, keyfiles[0][1], 64, mode=2)
    R.check(why == "decrypted" and out == rom[:100], "key mode 2, ver 0xD7: accepted")
    # A plain ROM (no magic) is left alone.
    why, v0, out, printed = run(rom, None, 0)
    R.check(why == "plain load" and v0 is None and c.read(s["Encryption"], 1)[0] == 0,
            f"plain ROM: loaded as it is, no check called ({why})")
    c.uc.hook_del(hook)
    c.uc.ctl_flush_tb()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("libgb1", help="path to libgb1.so")
    ap.add_argument("--keys", nargs="*", default=[],
                    help="key files (64 bytes each); default: key_*.txt and 1234.txt "
                         "next to libgb1.so")
    ap.add_argument("--core", nargs="*", default=[], help="other cores to check (stripped ok)")
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("-v", action="store_true", help="print passes too")
    a = ap.parse_args()
    rng = random.Random(a.seed)
    keys = a.keys
    if not keys:
        d = os.path.dirname(os.path.abspath(a.libgb1))
        keys = sorted(os.path.join(d, f) for f in os.listdir(d)
                      if (f.startswith("key_") and f.endswith(".txt")) or f == "1234.txt")
    keyfiles = [(p, open(p, "rb").read()) for p in keys]
    keyfiles = [(p, r) for p, r in keyfiles if len(r) == 64]
    if not keyfiles:
        sys.exit("no 64-byte key files found; give them with --keys")
    R = Results(a.v)
    gb = Core(a.libgb1)
    s = gb.syms
    test_primitives(gb, R, rng)
    cr = Crypto(gb, s["GameCheckAndDecryptInit"], s["GameDecrypt"])
    test_keyfiles(cr, R, keyfiles, rng)
    test_games(cr, R, keyfiles, rng)
    test_negative(cr, R, keyfiles, rng)
    test_rom_load(gb, R, keyfiles, rng)
    gsize = s["GameDecrypt"] - s["GameCheckAndDecryptInit"]
    dsize = s["GetCRCNumber"] - s["GameDecrypt"]
    for path in a.core:
        other = Core(path)
        f1 = find_like(gb, s["GameCheckAndDecryptInit"], gsize, other)
        f2 = find_like(gb, s["GameDecrypt"], dsize, other)
        if f1 and f2 and f1[1] == 0 and f2[1] == 0:
            print(f"[{other.name}] GameCheckAndDecryptInit at {f1[0]:#x}, GameDecrypt at "
                  f"{f2[0]:#x}: same code as libgb1 (call targets and address constants masked)")
        else:
            fb = find_by_prologue(gb, s["GameCheckAndDecryptInit"], other)
            if not fb:
                print(f"[{other.name}] GameCheckAndDecryptInit/GameDecrypt not found")
                R.check(False, f"{other.name}: functions found")
                continue
            f1, f2 = (fb[0], None), (fb[1], None)
            print(f"[{other.name}] code differs from libgb1; found by the key-file constant: "
                  f"GameCheckAndDecryptInit at {f1[0]:#x}, GameDecrypt at {f2[0]:#x}")
        ocr = Crypto(other, f1[0], f2[0], mmmfp=f1[1] is None)
        test_keyfiles(ocr, R, keyfiles, rng)
        test_games(ocr, R, keyfiles, rng)
        test_negative(ocr, R, keyfiles, rng)
        if ocr.mmmfp:
            test_mmmfp78(ocr, R, rng)
    print(f"\n{R.ok} passed, {R.bad} failed")
    sys.exit(1 if R.bad else 0)


if __name__ == "__main__":
    main()
