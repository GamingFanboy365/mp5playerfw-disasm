#!/usr/bin/env python3
"""List the arcade sets built into the NJEMU-based cores (libsg1/2/3.so).

Each core embeds a copy of NJEMU's rominfo text with one
`FILENAME( set, parent, ... )` line per set, and it parses that copy line by
line. Titles come from the (set name, title) string pairs that sit elsewhere
in the binary. Writes a TSV to stdout.

usage: arcade_sets.py <dir with libsg1.so libsg2.so libsg3.so>
"""
import os
import re
import sys

CORES = [("libsg1.so", "CPS1", "cps1"), ("libsg2.so", "Neo Geo MVS", "neogeo"),
         ("libsg3.so", "CPS2", "cps2")]
FN = re.compile(rb"FILENAME\(\s*([0-9a-z_]+),\s*([0-9a-z_]+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+)\s*\)")
NAME = re.compile(r"[0-9a-z_]{2,12}")


# Neo Geo homebrew/demo sets, checked against a published Neo Geo set list
# (RetroPie forum) or labelled so by their own title in the binary.
HOMEBREW = {
    "cnbe": "homebrew (Codename: Blut Engel)",
    "ltorb1": "homebrew (Jonas Indiana and the Lost Temple of RA)",
    "neo2500": "demo (Neo 2500)",
    "neodemo": "demo",
    "ngem2k": "homebrew beta (NGEM2K)",
    "syscheck": "utility (Neo System Check)",
    "beast": "demo (Shadow of the Beast)",
    "neopong": "homebrew (title in binary says PD)",
    "neonopon": "homebrew beta (title in binary says PD)",
    "diggerma": "prototype (title in binary)",
}


def is_title(s):
    return (len(s) > 3 and ("(" in s or " " in s or s[:1].isupper() or s[:1].isdigit())
            and "%" not in s and "_" not in s and not s.startswith(("FILENAME", "REGION", "ROM")))


def core_sets(path, root):
    b = open(path, "rb").read()
    sets = [(m.group(1).decode(), m.group(2).decode()) for m in FN.finditer(b)]
    names = {s for s, _ in sets}
    strs = [m.group(1).decode("latin1") for m in re.finditer(rb"([\x20-\x7e]{1,})\x00", b)]
    titles = {}
    for a, t in zip(strs, strs[1:]):
        if a in names and a not in titles and is_title(t) and not NAME.fullmatch(t):
            titles[a] = t
    rows = []
    for s, p in sets:
        rows.append((s, "" if p == root else p, titles.get(s, "")))
    return rows


def main(d):
    print("core\tset\tparent\ttitle_in_binary\tnotes")
    for f, core, root in CORES:
        for s, p, t in core_sets(os.path.join(d, f), root):
            note = []
            if root == "neogeo" and s in HOMEBREW:
                note.append(HOMEBREW[s])
            if "Phoenix Edition" in t:
                note.append("Phoenix Edition: a decrypted bootleg set")
            if not t:
                note.append("no title string in the binary")
            print(f"{f}\t{s}\t{p}\t{t}\t{'; '.join(note)}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
