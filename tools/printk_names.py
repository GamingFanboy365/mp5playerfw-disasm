#!/usr/bin/env python3
"""Name functions from the kernel's printk calls.

Actions' µC/OS kernel and modules log with
    printk("<lvl>-%s,%d,%s--- ...", __FILE__, __LINE__, __func__, ...)
so at each call to printk, a1 = file name string, a2 = line, a3 = function
name string. This finds those calls in a raw MIPS32 little-endian image,
rebuilds a1/a3 from the lui/addiu pairs just before the call, and names the
function that contains the call.

Usage: printk_names.py <image> <base hex> <printk addr hex> [more printk addrs]
Prints TSV: func_start, name, file, line, call_site
"""
import struct
import sys


def s16(x):
    return x - 0x10000 if x & 0x8000 else x


def main():
    path, base = sys.argv[1], int(sys.argv[2], 16)
    targets = {int(a, 16) for a in sys.argv[3:]}
    data = open(path, "rb").read()
    n = len(data) // 4
    w = struct.unpack_from(f"<{n}I", data)

    def cstr(addr):
        o = addr - base
        if not 0 <= o < len(data):
            return None
        e = data.find(b"\0", o)
        if e < 0 or e - o > 120:
            return None
        s = data[o:e]
        return s.decode("latin-1") if s and all(32 <= c < 127 for c in s) else None

    def func_start(i):
        # nearest preceding "addiu sp,sp,-N"
        for k in range(i, -1, -1):
            if w[k] >> 16 == 0x27BD and w[k] & 0x8000:
                return base + 4 * k
        return None

    out = {}
    for i, x in enumerate(w):
        if x >> 26 != 3:
            continue
        tgt = (base & 0xF0000000) | ((x & 0x3FFFFFF) << 2)
        if tgt not in targets:
            continue
        regs, line = {}, None
        for k in range(max(0, i - 16), min(n, i + 2)):  # include delay slot
            y = w[k]
            op, rs, rt, imm = y >> 26, (y >> 21) & 31, (y >> 16) & 31, y & 0xFFFF
            if op == 0xF:                       # lui rt, imm
                regs[rt] = imm << 16
            elif op == 9:                       # addiu rt, rs, imm
                if rs == 0 and rt == 6:
                    line = s16(imm)
                elif rs in regs:
                    regs[rt] = (regs[rs] + s16(imm)) & 0xFFFFFFFF
            elif op == 0xD and rs in regs:      # ori rt, rs, imm
                regs[rt] = regs[rs] | imm
        name, fname = cstr(regs.get(7, 0)), cstr(regs.get(5, 0))
        start = func_start(i)
        if name and start and name.isidentifier():
            out.setdefault(start, (name, fname or "", line, base + 4 * i))
    for start, (name, fname, line, site) in sorted(out.items()):
        print(f"0x{start:08x}\t{name}\t{fname}\t{line if line is not None else ''}\t0x{site:08x}")


if __name__ == "__main__":
    main()
