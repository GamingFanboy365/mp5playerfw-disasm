#!/usr/bin/env python3
"""Disassemble raw (headerless) MIPS32r2 little-endian boot and kernel binaries.

Reads the load map (docs/*_loadmap.tsv) for base addresses and an optional
symbol file (docs/*_symbols.tsv). It adds a label line before each known
address and appends <name> to jal/j/branch targets and lui/addiu constants
that hit a known symbol.

Usage: disasm_raw.py <files dir> <loadmap.tsv> <symbols.tsv> <out dir> [file ...]
<files dir> is the output of afi_sqlite_extract.py (keyword sub-folders).
A symbol labels a file only if its module column names that file, or if its
address lies outside the file (calls into other modules).
Needs binutils-mipsel-linux-gnu.
"""
import os
import re
import subprocess
import sys

OBJDUMP = os.environ.get("OBJDUMP", "mipsel-linux-gnu-objdump")


def read_tsv(path):
    with open(path) as f:
        rows = [line.rstrip("\n").split("\t") for line in f if line.strip()]
    return [dict(zip(rows[0], r)) for r in rows[1:]]


def main():
    files_dir, loadmap, symfile, out = sys.argv[1:5]
    only = set(sys.argv[5:])
    symrows = read_tsv(symfile)
    os.makedirs(out, exist_ok=True)
    addr_re = re.compile(r"\b0x([0-9a-f]{8})\b")
    for row in read_tsv(loadmap):
        name = row["file"]
        if only and name not in only:
            continue
        path = os.path.join(files_dir, row["keyword"], name)
        if not os.path.exists(path):
            continue
        base = int(row["base"], 16)
        end = base + os.path.getsize(path)
        # A file's own symbols, plus other modules' symbols that lie outside
        # this file's address range (MBREC and startup.bin share SRAM, so a
        # plain address lookup would mix them up).
        own = {int(r["address"], 16): r["name"] for r in symrows if r["module"] == name}
        syms = {int(r["address"], 16): r["name"] for r in symrows
                if r["module"] != name and not base <= int(r["address"], 16) < end}
        syms.update(own)
        listing = subprocess.run(
            [OBJDUMP, "-D", "-z", "-b", "binary", "-m", "mips:isa32r2", "-EL",
             f"--adjust-vma=0x{base:x}", path],
            check=True, capture_output=True, text=True).stdout
        with open(os.path.join(out, name + ".S"), "w") as f:
            f.write(f"# {name}  base=0x{base:08x}  entry={row['entry'] or '?'}\n")
            f.write(f"# load address source: {row['source']}\n")
            for line in listing.splitlines():
                m = re.match(r"\s*([0-9a-f]{8}):", line)
                if m:
                    a = int(m.group(1), 16)
                    if a in syms:
                        f.write(f"\n{syms[a]}:\n")
                    line = addr_re.sub(
                        lambda mm: mm.group(0) + (f" <{syms[int(mm.group(1), 16)]}>"
                                                  if int(mm.group(1), 16) in syms else ""), line)
                f.write(line + "\n")
        print("wrote", os.path.join(out, name + ".S"))


if __name__ == "__main__":
    main()
