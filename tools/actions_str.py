#!/usr/bin/env python3
# SPDX-License-Identifier: CC0-1.0
"""Decode Actions string files (<app>_<lang>.str) from the ATJ2279B hidden disk.

A .str file uses the same "RES" container as the .res picture files:

  header (16 bytes)  char magic[3] "RES", u8 version (0x19), u16 count,
                     u16 flags (0xC000 in every file), u8 0, u8 encoding
                     (2 in every file; the text is UTF-8), 6 zero bytes
  entries            count x 16 bytes: u32 offset, u16 length, u8 type
                     (3 = string), char name[9] ("STR1", "STR2", ...)
  text               each string is NUL-terminated; length includes the NUL

String id N (as stored in the .sty layout records and passed to
sty_get_string) is entry N, so entry i (0-based) is id i + 1. gui.so seeks to
id * 16 to read an entry, the header taking the place of id 0. Ids above
10000 refer to the common file (commonui_<lang>.str) after subtracting 10000.

Usage examples:
  actions_str.py music_en_GB.str                 dump all strings
  actions_str.py --check */*.str                 parse only, one line per file
  actions_str.py --tsv out.tsv music_*.str       TSV: file, lang, id, name, text
  actions_str.py --id 75 --id 76 music_*.str     the same ids in every language
"""
import argparse
import os
import re
import struct
import sys

LANG_RE = re.compile(r"_([a-z]{2}(?:_[A-Z]{2})?)\.str$")


class StrError(Exception):
    pass


def parse(path):
    """Return (header dict, list of (id, name, type, text))."""
    b = open(path, "rb").read()
    if len(b) < 16:
        raise StrError("file too short (%d bytes)" % len(b))
    if b[:3] != b"RES":
        if not any(b):
            raise StrError("all %d bytes are zero (no header)" % len(b))
        raise StrError("bad magic %r" % b[:4])
    version, count, flags, _z, enc = struct.unpack_from("<BHHBB", b, 3)
    if 16 + 16 * count > len(b):
        raise StrError("entry table runs past the end of the file")
    out = []
    for i in range(count):
        off, length, typ = struct.unpack_from("<IHB", b, 16 + 16 * i)
        name = b[16 + 16 * i + 7:16 + 16 * i + 16].split(b"\0")[0].decode("latin-1")
        if off + length > len(b):
            raise StrError("entry %d runs past the end of the file" % (i + 1))
        raw = b[off:off + length]
        if raw.endswith(b"\0"):
            raw = raw[:-1]
        try:
            text = raw.decode("utf-8")
        except UnicodeDecodeError:
            text = raw.decode("latin-1")
        out.append((i + 1, name, typ, text))
    return {"version": version, "count": count, "flags": flags,
            "encoding": enc, "size": len(b)}, out


def language(path):
    m = LANG_RE.search(os.path.basename(path))
    return m.group(1) if m else ""


def show(text):
    return text.replace("\\", "\\\\").replace("\t", "\\t").replace("\n", "\\n") \
               .replace("\r", "\\r")


def main():
    ap = argparse.ArgumentParser(
        description="Decode Actions .str string files.",
        formatter_class=argparse.RawDescriptionHelpFormatter, epilog=__doc__)
    ap.add_argument("str", nargs="+", help=".str files")
    ap.add_argument("--check", action="store_true",
                    help="only parse and print one summary line per file")
    ap.add_argument("--id", type=int, action="append", default=[],
                    help="only show this string id (repeatable)")
    ap.add_argument("--tsv", metavar="OUT", help="also write a TSV of all strings")
    a = ap.parse_args()

    tsv = open(a.tsv, "w", encoding="utf-8") if a.tsv else None
    if tsv:
        tsv.write("file\tlang\tid\tname\ttype\ttext\n")
    bad = 0
    for path in a.str:
        try:
            hdr, rows = parse(path)
        except (StrError, OSError) as e:
            print("%s: FAILED: %s" % (path, e))
            bad += 1
            continue
        if a.check:
            print("%s: ok, %d strings, version 0x%02x, flags 0x%04x, encoding %d" % (
                path, hdr["count"], hdr["version"], hdr["flags"], hdr["encoding"]))
            continue
        if not a.id:
            print("%s: %d strings, version 0x%02x, flags 0x%04x, encoding %d, %d bytes" % (
                path, hdr["count"], hdr["version"], hdr["flags"], hdr["encoding"],
                hdr["size"]))
        for sid, name, typ, text in rows:
            if a.id and sid not in a.id:
                continue
            prefix = "%s " % os.path.basename(path) if a.id else "  "
            tflag = "" if typ == 3 else " (type %d)" % typ
            print("%s%4d %-6s%s %s" % (prefix, sid, name, tflag, show(text)))
            if tsv:
                tsv.write("%s\t%s\t%d\t%s\t%d\t%s\n" % (
                    os.path.basename(path), language(path), sid, name, typ, show(text)))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
