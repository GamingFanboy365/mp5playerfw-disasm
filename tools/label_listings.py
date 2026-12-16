#!/usr/bin/env python3
"""Disassemble MIPS ELF modules into labelled listings.

On top of GNU objdump's output this adds:
  - labels from docs/ff_fw_symbols.tsv (matched on the module's file name), and
    those names on `jal` targets that objdump left bare;
  - a comment on every `syscall` that follows `lui v1,MOD / ori v1,v1,FUNC`, giving
    the syscall number and its name from docs/ff_fw_syscall_names.tsv.

Usage: label_listings.py <elf list file> <strip prefix> <out dir>
Each line of the list is a path; the path with <strip prefix> removed, and "/"
replaced by "_", becomes the listing name (plus ".S").
Needs binutils-mipsel-linux-gnu.
"""
import collections
import hashlib
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DOCS = os.path.join(HERE, "..", "docs")
OBJDUMP = os.environ.get("OBJDUMP", "mipsel-linux-gnu-objdump")

INSN = re.compile(r"^\s*([0-9a-f]+):\t([0-9a-f]{8}) \t(\S+)\s*(.*)$")
LABEL = re.compile(r"^([0-9a-f]+) <")
JAL = re.compile(r"^(jal|j|bal)\s+0x([0-9a-f]+)$")


def load_tables():
    syms = collections.defaultdict(dict)
    with open(os.path.join(DOCS, "ff_fw_symbols.tsv")) as f:
        next(f)
        for l in f:
            p = l.rstrip("\n").split("\t")
            if len(p) == 5:
                syms[p[3]][int(p[0], 16)] = p[1]
    calls = {}
    with open(os.path.join(DOCS, "ff_fw_syscall_names.tsv")) as f:
        next(f)
        for l in f:
            num, name, _src = l.rstrip("\n").split("\t")
            calls[int(num, 16)] = name
    return syms, calls


def label(path, name, syms, calls):
    module = os.path.basename(path)
    mine = syms.get(module, {})
    raw = subprocess.run([OBJDUMP, "-d", "-z", "-j", ".init", "-j", ".text", "-j", ".fini", path],
                         capture_output=True, text=True).stdout
    if "Disassembly of section" not in raw:
        raw = subprocess.run([OBJDUMP, "-d", "-z", path], capture_output=True, text=True).stdout
    hdr = subprocess.run([OBJDUMP, "-f", "-h", path], capture_output=True, text=True).stdout
    sha = hashlib.sha256(open(path, "rb").read()).hexdigest()
    out = [f"# {name}", f"# sha256 {sha}"]
    out += ["# " + l for l in hdr.splitlines() if l.strip() and "file format" not in l]
    have = set()
    v1_hi = v1 = None
    added = annotated = 0
    for l in raw.splitlines():
        if "file format" in l:
            continue
        m = LABEL.match(l)
        if m:
            have.add(int(m.group(1), 16))
            out.append(l)
            continue
        m = INSN.match(l)
        if not m:
            out.append(l)
            continue
        addr = int(m.group(1), 16)
        if addr in mine and addr not in have:
            out += ["", f"{addr:08x} <{mine[addr]}>:"]
            have.add(addr)
            added += 1
        op, args = m.group(3), m.group(4)
        j = JAL.match(f"{op} {args}".strip())
        if j and "<" not in l:
            t = int(j.group(2), 16)
            if t in mine:
                l += f" <{mine[t]}>"
        # track lui v1 / ori v1 for syscall numbers
        if op == "lui" and args.startswith("v1,"):
            v1_hi = int(args.split(",")[1], 0)
            v1 = v1_hi << 16
        elif op == "ori" and args.startswith("v1,v1,") and v1_hi is not None:
            v1 = (v1_hi << 16) | int(args.split(",")[2], 0)
        elif op == "syscall":
            if v1 is not None:
                n = calls.get(v1)
                l += f"\t# syscall 0x{v1:08x}" + (f" {n}" if n else "")
                annotated += 1
            v1_hi = v1 = None
        elif args.startswith("v1,") and op not in ("sw", "sh", "sb", "beq", "bne"):
            v1_hi = v1 = None
        out.append(l)
    return "\n".join(out) + "\n", added, annotated


def main(listfile, prefix, outdir):
    syms, calls = load_tables()
    os.makedirs(outdir, exist_ok=True)
    total = collections.Counter()
    for path in open(listfile).read().splitlines():
        if not path:
            continue
        rel = path[len(prefix):].lstrip("/") if path.startswith(prefix) else os.path.basename(path)
        name = rel.replace("/", "_")
        text, added, annotated = label(path, name, syms, calls)
        with open(os.path.join(outdir, name + ".S"), "w") as f:
            f.write(text)
        total["files"] += 1
        total["labels"] += added
        total["syscalls"] += annotated
    print(dict(total))


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
