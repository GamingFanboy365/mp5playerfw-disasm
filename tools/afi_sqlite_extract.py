#!/usr/bin/env python3
"""Extract files from a decrypted Actions "Noya" AFI image.

Newer Actions upgrade packages (FWU v3) decrypt to an SQLite 3 database instead
of the classic AFI archive. Every firmware file is a row of

    FileTable(Keyword text, FileName text, FileLength int, File blob)

and FileAttribute(Keyword, FileName, FilePath, FileTime) holds the path and the
time on the vendor's build machine. Keyword is the role of the file (FWIM =
firmware image file, FWIM_N = NAND boot-stage binaries, MBREC = boot records,
ADFUS = USB recovery stub, and so on).

Usage: afi_sqlite_extract.py <decrypted.afi> <output dir>
Writes <output dir>/<Keyword>/<FileName> and <output dir>/manifest.tsv.
"""
import hashlib
import os
import sqlite3
import struct
import sys

ELF_MACHINE = {3: "x86", 8: "MIPS", 40: "ARM"}


def describe(blob):
    if blob[:4] == b"\x7fELF":
        end = "<" if blob[5] == 1 else ">"
        e_type, e_machine = struct.unpack_from(end + "HH", blob, 16)
        entry = struct.unpack_from(end + "I", blob, 24)[0]
        kind = {1: "REL", 2: "EXEC", 3: "DYN"}.get(e_type, str(e_type))
        return f"ELF32-{'LE' if end == '<' else 'BE'} {ELF_MACHINE.get(e_machine, e_machine)} {kind} entry=0x{entry:08x}"
    for magic, name in ((b"SQLite format 3", "SQLite"), (b"PK\x03\x04", "ZIP"),
                        (b"\xd0\xcf\x11\xe0", "OLE2 (xls)"), (b"<?xml", "XML"),
                        (b"\xeb\x3c\x90", "FAT boot sector"), (b"\x00\x01\x00\x00\x00", "TrueType")):
        if blob.startswith(magic):
            return name
    return "data"


def safe(name):
    return name.strip().replace("\\", "_").replace("/", "_")


def main(db_path, out):
    con = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True)
    con.text_factory = lambda b: b.decode("latin-1")
    attrs = {(k.strip(), n.strip()): (p, t) for k, n, p, t in
             con.execute("SELECT Keyword, FileName, FilePath, FileTime FROM FileAttribute")}
    os.makedirs(out, exist_ok=True)
    rows = con.execute("SELECT Keyword, FileName, FileLength, File FROM FileTable").fetchall()
    with open(os.path.join(out, "manifest.tsv"), "w") as man:
        man.write("keyword\tname\tsize\tsha256\ttype\tbuild_time\tbuild_path\n")
        for kw, name, length, blob in rows:
            kw, name = kw.strip(), name.strip()
            blob = blob or b""
            if len(blob) != length:
                print(f"warning: {kw}/{name} length {length} != blob {len(blob)}", file=sys.stderr)
            d = os.path.join(out, kw)
            os.makedirs(d, exist_ok=True)
            with open(os.path.join(d, safe(name)), "wb") as f:
                f.write(blob)
            path, ftime = attrs.get((kw, name), ("", ""))
            man.write(f"{kw}\t{name}\t{len(blob)}\t{hashlib.sha256(blob).hexdigest()}\t"
                      f"{describe(blob)}\t{ftime}\t{path}\n")
    print(f"extracted {len(rows)} files to {out}")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
