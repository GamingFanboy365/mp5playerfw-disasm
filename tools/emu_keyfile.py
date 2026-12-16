#!/usr/bin/env python3
# SPDX-License-Identifier: CC0-1.0
"""Decode, check, decrypt and build the encrypted games and key files of ff.fw's emulators.

Reimplemented from libgb1.so (the one core that ships with symbols and DWARF):
  GetCRCNumber   -> fold_check()   XOR-fold into 20 bytes, invert, XOR the 5 words
  XYZ_070/071    -> fold20()       same fold, 20-byte result (trailer signature)
  XYZ_062/063    -> rc4()          plain RC4 (state[256], i/j kept at +256/+257)
  XYZ_023/067    -> game_cipher()  RC4 with key[3] and key[16] swapped first
  GameCheckAndDecryptInit -> check_game()   (same checks, same order, same result codes)
  rom_load (encrypted branch) -> split_game()  (trailer = last 128 bytes, length cap)
  GameDecrypt    -> decrypt_game() (the whole load: split, check, decrypt)
  make_game()    builds games the firmware accepts (the reverse of all the above)

An encrypted game is: the first Encrypt_Length bytes encrypted, the rest of the ROM
plain, then a 128-byte trailer (struct _GameFileFormat). See docs/ff_fw_emulators.md.

Checked against the firmware's own code run in an emulator (tools/emu_verify_gnuboy.py):
libgb1.so and the copies in the other cores (identical code), with the 9 shipped key
files and games built by `make` for versions 0xA1, 0xD6, 0xD7 (with key files) and
versions that use no key file. libmmmfp.so (Flash engine) has a changed copy with an
extra path for version 0x78 plus a 16-byte buffer from oem.ko (a device-code list);
`--device`/`--devices` model it. No real encrypted game was available to test.

usage: emu_keyfile.py key FILE...                       decode 64-byte key files
       emu_keyfile.py game FILE [KEYFILE] [--device N]  check a game file's trailer
       emu_keyfile.py decrypt FILE OUT [KEYFILE] [--device N]
                                                        write the plain ROM (no trailer)
       emu_keyfile.py make ROM OUT [options]            build an encrypted game
  --device N: model libmmmfp's 0x78 path for a device whose oem.ko buffer byte 6 is N.
  make options: --version V (default 0xD6)  --keyfile KEYFILE (needed for 0xA1/0xD6/0xD7)
                --elen N (bytes to encrypt, 1..8192, default min(8192, ROM size))
                --game-key HEX32  --content-id HEX10  --disk-sn N  --game-format N
                --devices N,N,... (libmmmfp 0x78 only: accepted device codes)
                (random game key and content ID if not given)
"""
import argparse
import os
import struct
import sys

MAGIC = bytes.fromhex("112233445566778899aabbccddeeff75")
KEYFILE_XOR = 0x10030424
TRAILER = 128
ELEN_CAP = 8192
KEY_VERSIONS = (0xA1, 0xD6, 0xD7)

# GameCheckAndDecryptInit's return values (read from libgb1; same in every core).
RESULTS = {
    0: "ok",
    1: "trailer buffer length is not 128",
    2: "checksum mismatch (encrypted data, or key file)",
    3: "trailer signature mismatch",
    4: "Encrypt_Length or File_Header_Length does not match",
    5: "Device_Type differs from Content_Format",
    6: "signature algorithm is not 1, or Cipher_AL_ID is not 2 x Device_Type",
    8: "Content_Format is not 3",
    15: "libmmmfp 0x78: device list length is not 1..31",
    16: "libmmmfp 0x78: device code is not 0x20/0x34/0x3c/0xc4",
    17: "libmmmfp 0x78: device code is not in the game's list",
}


def fold20(data, xyz070=False):
    """XOR-fold into 20 bytes and invert.

    xyz070=True copies a limit of XYZ_070: it counts whole 20-byte blocks in a u8 and
    the leftover bytes in a u8, so past 5119 bytes it folds only part of the data.
    The firmware only uses XYZ_070 on the 108-byte trailer, where both agree.
    """
    if xyz070:
        blocks = (len(data) // 20) & 0xFF
        rest = (len(data) - 20 * blocks) & 0xFF
        data = data[:20 * blocks + rest]
    acc = bytearray(20)
    for i, b in enumerate(data):
        acc[i % 20] ^= b
    return bytes(x ^ 0xFF for x in acc)


def fold_check(data):
    v = 0
    for w in struct.unpack("<5I", fold20(data)):
        v ^= w
    return v


def rc4(key, data):
    s = list(range(256))
    j = 0
    for i in range(256):
        j = (j + s[i] + key[i % len(key)]) & 0xFF
        s[i], s[j] = s[j], s[i]
    out = bytearray(data)
    i = j = 0
    for n in range(len(out)):
        i = (i + 1) & 0xFF
        j = (j + s[i]) & 0xFF
        s[i], s[j] = s[j], s[i]
        out[n] ^= s[(s[i] + s[j]) & 0xFF]
    return bytes(out)


def swap_key(key32, index=3):
    """XYZ_023: swap byte (index & 15) with byte 16 + ((index >> 4) & 15)."""
    k = bytearray(key32)
    a, b = index & 15, 16 + ((index >> 4) & 15)
    k[a], k[b] = k[b], k[a]
    return bytes(k)


def game_cipher(key32, data):
    """XYZ_067 with PageNumber 3, as every caller uses it. Encrypts and decrypts."""
    return rc4(swap_key(key32, 3), data)


def xor(a, b):
    return bytes(x ^ y for x, y in zip(a, b))


def keyfile_xor(raw):
    """Words 2..15 are XORed with word 0 ^ 0x10030424. The same step encodes and decodes."""
    w = list(struct.unpack("<16I", raw))
    x = w[0] ^ KEYFILE_XOR
    for i in range(2, 16):
        w[i] ^= x
    return struct.pack("<16I", *w)


def decode_keyfile(raw):
    if len(raw) != 64:
        raise ValueError("key file must be 64 bytes")
    d = keyfile_xor(raw)
    fid, flen, ver = struct.unpack_from("<HBB", d, 4)
    crc = struct.unpack_from("<I", d, 0)[0]
    return {
        "crc": crc,
        "crc_ok": fold_check(d[4:]) == crc,
        "file_id": fid,
        "file_length": flen,
        "version": ver,
        "disk_sn": struct.unpack_from("<I", d, 8)[0],
        "create_date": d[0x18:0x20],
        "key": d[0x20:0x40],
        "decoded": d,
    }


def capped_elen(elen):
    """rom_load keeps the low 16 bits of Encrypt_Length; 0 or > 8192 becomes 8192."""
    n = elen & 0xFFFF
    return n if 1 <= n <= ELEN_CAP else ELEN_CAP


def split_game(data):
    """What rom_load does: returns (encrypted part, rest, trailer), or None if no magic."""
    if len(data) < TRAILER:
        return None
    tr = data[-TRAILER:]
    # rom_load only looks at the first 4 magic bytes; GameCheckAndDecryptInit checks all 16.
    if tr[:4] != MAGIC[:4]:
        return None
    n = capped_elen(struct.unpack_from("<I", tr, 0x18)[0])
    body = data[:-TRAILER]
    return body[:n], body[n:], tr


def device_code(oem16):
    """libmmmfp's 0x78 path: byte 6 of the 16-byte device buffer, low 2 bits cleared."""
    return oem16[6] & 0xFC


DEVICE_CODES = (0x20, 0x34, 0x3C, 0xC4)   # the only codes libmmmfp's 0x78 path accepts


def trailer_key(h, mmmfp78=False):
    """Key for the 50 encrypted trailer bytes: the 16 bytes at 0x28 (libmmmfp's 0x78
    path swaps bytes 1 and 3 of it first)."""
    k = bytearray(h[0x28:0x38])
    if mmmfp78:
        k[1], k[3] = k[3], k[1]
    return bytes(k)


def check_game(trailer, enc=None, keybuf=None, mmmfp=False):
    """Mirror GameCheckAndDecryptInit.

    trailer: the 128-byte trailer.
    enc:     the bytes rom_load passes in (the first capped Encrypt_Length bytes).
    keybuf:  the key buffer the caller passes (its length is lengthKey). The emulator
             cores use it only when it is 64 bytes (a key file).
    mmmfp:   model libmmmfp.so's copy instead, which adds a path for version 0x78 with
             a 16-byte buffer (from oem.ko): a device-code whitelist, see below.
    Returns a dict: result (the function's return value), encryption (the flag),
    fields, problems, key (the game key it outputs), data (enc after the key-file
    pass of versions 0xD6/0xD7), and notes.
    """
    h = bytearray(trailer[:TRAILER])
    r = {"result": None, "encryption": 0, "fields": None, "problems": [],
         "key": None, "data": enc, "notes": []}
    if h[:16] != MAGIC:
        r["result"] = "nonzero (memcmp)"
        r["problems"].append("no magic: not an encrypted game")
        return r
    r["encryption"] = 1
    klen = None if keybuf is None else len(keybuf)
    ver = h[0x1C]
    m78 = mmmfp and klen == 16 and ver == 0x78
    flen, hlen, elen = struct.unpack_from("<3i", h, 0x10)
    # 50 bytes DiskSN..Key are RC4-encrypted with the 16 bytes at 0x28
    h[0x38:0x6A] = rc4(trailer_key(h, m78), bytes(h[0x38:0x6A]))
    f = r["fields"] = {
        "file_length": flen, "header_length": hlen, "encrypt_length": elen,
        "version": ver, "content_format": h[0x1D], "game_format": h[0x1E],
        "device_type": h[0x1F],
        "crc_encrypt_data": struct.unpack_from("<I", h, 0x20)[0],
        "crc_file": struct.unpack_from("<I", h, 0x24)[0],
        "content_id": bytes(h[0x28:0x32]),
        "disk_sn": struct.unpack_from("<I", h, 0x38)[0],
        "create_date": bytes(h[0x42:0x4A]),
        "cipher_al_id": h[0x6A], "sig_al_id": h[0x6B],
    }
    kf_field = bytes(h[0x4A:0x6A])
    # Each check in the firmware's order: (failed?, result code, message).
    checks = [
        (enc is not None and elen != len(enc), 4,
         f"Encrypt_Length {elen} is not the length passed in ({None if enc is None else len(enc)})"),
        (hlen != TRAILER, 4, f"File_Header_Length is {hlen}, not 128"),
        (h[0x1D] != 3, 8, "Content_Format is not 3"),
        (h[0x1F] != h[0x1D], 5, "Device_Type is not Content_Format"),
        (h[0x6B] != 1, 6, "signature algorithm is not 1"),
        (fold20(bytes(h[:0x6C])) != bytes(h[0x6C:0x80]), 3, "trailer signature mismatch"),
    ]
    if m78:
        code, n = device_code(keybuf), struct.unpack("b", kf_field[:1])[0]
        f["device_code"], f["device_list"] = code, kf_field[1:1 + n] if 1 <= n <= 31 else b""
        checks += [
            (code not in DEVICE_CODES, 16, f"device code {code:#x} is not 0x20/0x34/0x3c/0xc4"),
            (not 1 <= n <= 31, 15, f"device list length {n} is not 1..31"),
            (1 <= n <= 31 and code not in kf_field[1:1 + n], 17,
             f"device code {code:#x} is not in the game's list"),
        ]
    checks += [
        (h[0x6A] != 2 * h[0x1F], 6, "Cipher_AL_ID is not 2 x Device_Type"),
        (enc is not None and fold_check(enc) != f["crc_encrypt_data"], 2,
         "CRC_Number_EncryptData does not match the encrypted data"),
    ]
    for bad, code, msg in checks:
        if bad:
            r["problems"].append(msg)
            if r["result"] is None:
                r["result"] = code
    key = xor(kf_field, h[0x28:0x48])
    kf = None
    if klen == 64 and ver in KEY_VERSIONS:
        kf = decode_keyfile(keybuf)
        if not kf["crc_ok"]:
            r["problems"].append("key file checksum mismatch")
            if r["result"] is None:
                r["result"] = 2
    elif ver in KEY_VERSIONS:
        # The firmware does not refuse: it XORs with / decrypts using an uninitialised
        # 32-byte stack buffer, so the game key comes out as garbage.
        r["problems"].append(f"version {ver:#x} needs a 64-byte key file "
                             "(without one the firmware uses uninitialised stack bytes)")
    if ver == 0x78 and not m78:
        r["notes"].append("version 0x78: the emulator cores ignore the 16-byte oem.ko key "
                          "libg1 passes; only libmmmfp's copy has a 0x78 path (--device models it)")
    if kf is not None:
        if ver == 0xA1:
            key = xor(key, kf["key"])
        elif enc is not None:
            r["data"] = game_cipher(kf["key"], enc)
    r["key"] = key
    if r["result"] is None:
        r["result"] = 0
    return r


def decrypt_game(data, keybuf=None, mmmfp=False):
    """rom_load + GameCheckAndDecryptInit + GameDecrypt: returns (plain ROM, check dict)."""
    parts = split_game(data)
    if parts is None:
        return data, None
    enc, rest, tr = parts
    r = check_game(tr, enc, keybuf, mmmfp)
    if r["result"] != 0:
        return None, r
    return game_cipher(r["key"], r["data"]) + rest, r


def make_game(rom, version=0xD6, keyfile_raw=None, elen=None, game_key=None,
              content_id=None, disk_sn=0, game_format=0, create_date=bytes(8),
              misc=bytes(6), devices=None):
    """Build an encrypted game that GameCheckAndDecryptInit accepts.

    devices: for libmmmfp's 0x78 path only: the list of accepted device codes (1..31
    of them). The Key field then starts with the count and the codes, so the game key
    cannot be chosen freely; the rest of it is random (or from game_key).
    misc: Encrypt_File_Format, Miniature_Number (1 byte each), Miniature_Length (u32);
    the cores do not read them. File_Length and CRC_Number_File are not checked by
    the cores either; they are set to the output length and to fold_check of the
    stored ROM bytes (our guess at what they mean).
    """
    if elen is None:
        elen = min(ELEN_CAP, len(rom))
    if not 1 <= elen <= min(ELEN_CAP, len(rom)):
        raise ValueError("Encrypt_Length must be 1..8192 and at most the ROM size")
    game_key = game_key if game_key is not None else os.urandom(32)
    content_id = content_id if content_id is not None else os.urandom(10)
    if len(game_key) != 32 or len(content_id) != 10 or len(misc) != 6 or len(create_date) != 8:
        raise ValueError("game key is 32 bytes, content ID 10, create date 8")
    if devices is not None and (version != 0x78 or not 1 <= len(devices) <= 31):
        raise ValueError("a device list needs version 0x78 and 1..31 codes")
    kf = None
    if version in KEY_VERSIONS:
        if keyfile_raw is None:
            raise ValueError(f"version {version:#x} needs a key file")
        kf = decode_keyfile(keyfile_raw)
        if not kf["crc_ok"]:
            raise ValueError("key file checksum is bad; the cores would refuse it")
    h = bytearray(TRAILER)
    h[0:16] = MAGIC
    h[0x1C:0x20] = bytes([version, 3, game_format & 0xFF, 3])
    h[0x28:0x32] = content_id
    h[0x32:0x38] = misc
    struct.pack_into("<I", h, 0x38, disk_sn)
    h[0x42:0x4A] = create_date
    if devices is not None:
        stored = bytes([len(devices)]) + bytes(devices) + game_key[len(devices) + 1:]
        game_key = xor(stored, h[0x28:0x48])
    else:
        stored = xor(game_key, h[0x28:0x48])
        if kf is not None and version == 0xA1:
            stored = xor(stored, kf["key"])
    enc = game_cipher(game_key, rom[:elen])
    if kf is not None and version in (0xD6, 0xD7):
        enc = game_cipher(kf["key"], enc)
    body = enc + rom[elen:]
    struct.pack_into("<3i", h, 0x10, len(body) + TRAILER, TRAILER, elen)
    struct.pack_into("<II", h, 0x20, fold_check(enc), fold_check(body))
    h[0x4A:0x6A] = stored
    h[0x6A] = 6
    h[0x6B] = 1
    h[0x6C:0x80] = fold20(bytes(h[:0x6C]))
    h[0x38:0x6A] = rc4(trailer_key(h, devices is not None), bytes(h[0x38:0x6A]))
    return body + bytes(h)


def _int(s):
    return int(s, 0)


def _keybuf(a):
    """The key buffer the firmware would get: a key file, or libmmmfp's 16-byte oem buffer."""
    if a.device is not None:
        if a.keyfile:
            sys.exit("give a key file or --device, not both")
        oem = bytearray(16)
        oem[6] = a.device
        return bytes(oem), True
    return (open(a.keyfile, "rb").read() if a.keyfile else None), False


def main(argv):
    if len(argv) < 3 or argv[1] not in ("key", "game", "decrypt", "make"):
        sys.exit(__doc__)
    mode = argv[1]
    if mode == "key":
        for p in argv[2:]:
            k = decode_keyfile(open(p, "rb").read())
            print(f"{p}: checksum {'ok' if k['crc_ok'] else 'BAD'}, "
                  f"file_id={k['file_id']:#06x} len={k['file_length']} "
                  f"ver={k['version']:#04x} disk_sn={k['disk_sn']:#010x} "
                  f"date={k['create_date'].hex()} key={k['key'].hex()}")
        return
    ap = argparse.ArgumentParser(prog=f"emu_keyfile.py {mode}")
    if mode == "make":
        ap.add_argument("rom")
        ap.add_argument("out")
        ap.add_argument("--version", type=_int, default=0xD6)
        ap.add_argument("--keyfile")
        ap.add_argument("--elen", type=_int)
        ap.add_argument("--game-key", type=bytes.fromhex)
        ap.add_argument("--content-id", type=bytes.fromhex)
        ap.add_argument("--disk-sn", type=_int, default=0)
        ap.add_argument("--game-format", type=_int, default=0)
        ap.add_argument("--devices", type=lambda s: [_int(x) for x in s.split(",")])
        a = ap.parse_args(argv[2:])
        rom = open(a.rom, "rb").read()
        kf = open(a.keyfile, "rb").read() if a.keyfile else None
        try:
            out = make_game(rom, a.version, kf, a.elen, a.game_key, a.content_id,
                            a.disk_sn, a.game_format, devices=a.devices)
        except ValueError as e:
            sys.exit(f"make: {e}")
        if a.devices:
            oem = bytearray(16)
            oem[6] = a.devices[0]
            plain, r = decrypt_game(out, bytes(oem), True)
        else:
            plain, r = decrypt_game(out, kf)
        assert plain == rom and r["result"] == 0, "self-check failed"
        open(a.out, "wb").write(out)
        print(f"{a.out}: {len(out)} bytes, version {a.version:#x}, "
              f"{r['fields']['encrypt_length']} bytes encrypted, game key {r['key'].hex()}")
        return
    ap.add_argument("file")
    if mode == "decrypt":
        ap.add_argument("out")
    ap.add_argument("keyfile", nargs="?")
    ap.add_argument("--device", type=_int,
                    help="model libmmmfp's 0x78 path; byte 6 of the 16-byte oem.ko buffer")
    a = ap.parse_args(argv[2:])
    data = open(a.file, "rb").read()
    kb, mmmfp = _keybuf(a)
    if mode == "decrypt":
        plain, r = decrypt_game(data, kb, mmmfp)
        if r is None:
            sys.exit("no magic: not an encrypted game")
        if r["fields"]["version"] in KEY_VERSIONS and (kb is None or len(kb) != 64):
            sys.exit(f"version {r['fields']['version']:#x} needs the game's key file")
        if plain is None:
            sys.exit(f"refused: result {r['result']} ({RESULTS.get(r['result'], '?')}); "
                     + "; ".join(r["problems"]))
        open(a.out, "wb").write(plain)
        print(f"{a.out}: {len(plain)} bytes" +
              ("" if not r["problems"] else "; warning: " + "; ".join(r["problems"])))
        return
    parts = split_game(data)
    if parts is None:
        print("no magic: not an encrypted game")
        return
    enc, _, tr = parts
    r = check_game(tr, enc, kb, mmmfp)
    if r["fields"] is None:
        print(r["problems"][0])
        return
    for k, v in r["fields"].items():
        print(f"{k:18} {v.hex() if isinstance(v, bytes) else hex(v)}")
    print("game key          ", r["key"].hex())
    res = r["result"]
    print(f"firmware result    {res} ({RESULTS.get(res, '?')})")
    print("problems:", "; ".join(r["problems"]) or "none")
    for n in r["notes"]:
        print("note:", n)


if __name__ == "__main__":
    main(sys.argv)
