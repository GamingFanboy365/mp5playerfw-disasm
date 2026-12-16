#!/usr/bin/env python3
"""Map syscall module IDs (MOD) to the ELF module that registers them.

Modules register their API table with syscall 0x00010028
(api_register(slot, table), slot = MOD - 1). This finds the stub
    lui v1,0x0001 / ori v1,v1,0x0028 / syscall
in every ELF, each jal to it, and the a0 (li) / a1 (lui+addiu) set just before.

Usage: syscall_map.py <dir with ELF files>
"""
import os
import struct
import sys


def segments(blob):
    phoff = struct.unpack_from("<I", blob, 28)[0]
    phnum = struct.unpack_from("<H", blob, 44)[0]
    for i in range(phnum):
        p_type, off, va, _pa, fsz, _msz, _fl, _al = struct.unpack_from("<8I", blob, phoff + 32 * i)
        if p_type == 1:
            yield va, blob[off:off + fsz]


def s16(x):
    return x - 0x10000 if x & 0x8000 else x


def main(folder):
    print("MOD\tslot\tmodule\tapi_table\tcall_site")
    rows = []
    for name in sorted(os.listdir(folder)):
        blob = open(os.path.join(folder, name), "rb").read()
        if blob[:4] != b"\x7fELF":
            continue
        for va, data in segments(blob):
            n = len(data) // 4
            w = struct.unpack_from(f"<{n}I", data)
            stubs = {(va + 4 * i) & 0x0FFFFFFF for i in range(n - 2)
                     if w[i] == 0x3C030001 and w[i + 1] == 0x34630028 and w[i + 2] == 0xC}
            for i in range(n):
                if w[i] >> 26 != 3 or ((w[i] & 0x3FFFFFF) << 2) not in stubs:
                    continue
                a0, hi, lo = None, None, None
                for k in range(max(0, i - 12), min(n, i + 2)):
                    x = w[k]
                    if x >> 16 == 0x2404:
                        a0 = x & 0xFFFF
                    elif x >> 26 == 0xF:
                        hi = (x & 0xFFFF) << 16
                    elif x >> 26 == 9 and (x >> 16) & 31 == 5:
                        lo = s16(x & 0xFFFF)
                table = f"0x{(hi + lo) & 0xFFFFFFFF:08x}" if hi is not None and lo is not None else "?"
                rows.append((a0 + 1 if a0 is not None else 0, a0, name, table, va + 4 * i))
    for mod, slot, name, table, site in sorted(rows):
        print(f"0x{mod:02x}\t{slot}\t{name}\t{table}\t0x{site:08x}")


if __name__ == "__main__":
    main(sys.argv[1])
