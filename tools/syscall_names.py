#!/usr/bin/env python3
"""Build a name table for syscall numbers (MOD << 16 | FUNC).

Sources, best first (a table entry named only by docs/ff_fw_symbols.tsv, i.e. our own
inferred name, ranks below a stub name):
  1. "table": the exporting module registers an API table (docs/ff_fw_syscall_mods.tsv;
     an optional 6th column "entries" limits how many table words are read);
     entry FUNC points at a function, named from that module's ELF symbols or from
     docs/ff_fw_symbols.tsv. The kernel's MOD 1/2 tables are at 0xC0040998/0xC0040450.
  2. "stub": modules that kept their symbol tables have one-function stubs
     (lui v1,MOD / ori v1,v1,FUNC / syscall, or lui v1,MOD / syscall for FUNC 0);
     the stub's own name is a vote.

Usage: syscall_names.py <elf list file> <syscfg.sys> <out.tsv>
The ELF list holds one path per line; the kernel image is raw, given separately.
"""
import collections
import os
import struct
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DOCS = os.path.join(HERE, "..", "docs")
READELF = os.environ.get("READELF", "mipsel-linux-gnu-readelf")
KERNEL_TABLES = {0x01: 0xC0040998, 0x02: 0xC0040450}


class Elf:
    def __init__(self, path):
        self.path = path
        self.data = open(path, "rb").read()
        ph = subprocess.run([READELF, "-lW", path], capture_output=True, text=True).stdout
        self.segs = [(int(p[2], 16), int(p[1], 16), int(p[4], 16))
                     for p in (l.split() for l in ph.splitlines()) if p and p[0] == "LOAD"]
        out = subprocess.run([READELF, "-sW", "--dyn-syms", path],
                             capture_output=True, text=True).stdout
        self.syms = {}
        for l in out.splitlines():
            p = l.split()
            if len(p) >= 8 and p[3] == "FUNC" and p[6] != "UND":
                try:
                    self.syms.setdefault(int(p[1], 16), p[7].split("@")[0])
                except ValueError:
                    pass

    def word(self, va):
        for v, o, sz in self.segs:
            if v <= va < v + sz - 3:
                return struct.unpack_from("<I", self.data, o + va - v)[0]
        return None


def load_symbols():
    syms = collections.defaultdict(dict)
    with open(os.path.join(DOCS, "ff_fw_symbols.tsv")) as f:
        next(f)
        for l in f:
            p = l.rstrip("\n").split("\t")
            if len(p) == 5 and p[2] == "func":
                syms[p[3]][int(p[0], 16)] = p[1]
    return syms


def main(listfile, kernel, out):
    paths = [l for l in open(listfile).read().splitlines() if l]
    tsv = load_symbols()
    elves = {}
    for p in paths:
        e = Elf(p)
        elves.setdefault(os.path.basename(p), e)

    names = {}  # (mod, func) -> (name, source)
    weak = {}  # names from docs/ff_fw_symbols.tsv, used only when no stub name exists
    # 1. kernel tables
    kb = open(kernel, "rb").read()
    kw = lambda a: struct.unpack_from("<I", kb, a - 0xC0000000)[0]
    for mod, tab in KERNEL_TABLES.items():
        for i in range(256):
            a = kw(tab + 4 * i)
            if 0xC0000000 <= a < 0xC0048000 and a in tsv["syscfg.sys"]:
                names[(mod, i)] = (tsv["syscfg.sys"][a], f"table syscfg.sys 0x{a:08x}")
    # 1b. module tables
    with open(os.path.join(DOCS, "ff_fw_syscall_mods.tsv")) as f:
        next(f)
        for l in f:
            cols = l.rstrip("\n").split("\t")
            mod, _slot, module, table, _site = cols[:5]
            count = int(cols[5]) if len(cols) > 5 and cols[5] else 512
            mod = int(mod, 16)
            if mod == 0x08 or module not in elves:  # 0x08 is shared by many plugins
                continue
            e, t = elves[module], int(table, 16)
            for i in range(count):
                a = e.word(t + 4 * i)
                if a is None or a == i:
                    continue
                n = e.syms.get(a)
                if n:
                    names[(mod, i)] = (n, f"table {module} 0x{a:08x}")
                elif tsv[module].get(a):
                    # our own (inferred) name: a real stub name from another module wins
                    weak[(mod, i)] = (tsv[module][a], f"table {module} 0x{a:08x} (our name)")
    # 2. stub votes
    votes = collections.defaultdict(collections.Counter)
    for e in elves.values():
        for a, n in e.syms.items():
            ws = [e.word(a + 4 * i) for i in range(5)]
            if None in ws:
                continue
            for i in range(3):
                if ws[i] >> 16 == 0x3C03 and ws[i + 1] >> 16 == 0x3463 and ws[i + 2] == 0xC:
                    votes[(ws[i] & 0xFFFF, ws[i + 1] & 0xFFFF)][n] += 1
                    break
                # FUNC 0 needs no ori: lui v1,MOD / syscall
                if ws[i] >> 16 == 0x3C03 and ws[i + 1] == 0xC:
                    votes[(ws[i] & 0xFFFF, 0)][n] += 1
                    break
    # MOD 0x08 is a shared plugin slot: emulator cores and media engines each put their
    # own 3-function table there, so a stub name from one plugin is wrong for another.
    # label_listings.py names 0x0008xxxx per module instead.
    for key, c in votes.items():
        if key[0] == 0x08:
            continue
        if key not in names:
            n, k = c.most_common(1)[0]
            names[key] = (n, f"stub name, {k} vote(s)")

    for key, v in weak.items():
        names.setdefault(key, v)
    with open(out, "w") as f:
        f.write("syscall\tname\tsource\n")
        for (m, fn), (n, s) in sorted(names.items()):
            f.write(f"0x{m:04x}{fn:04x}\t{n}\t{s}\n")
    print(f"{len(names)} names -> {out}")


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
