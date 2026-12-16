#!/usr/bin/env python3
# SPDX-License-Identifier: CC0-1.0
"""Decode Actions UI layout files (*.sty) from the ATJ2279B hidden disk.

A .sty file holds "scenes" (screens). Each scene holds a list of resources:
pictures, picture regions (a picture that has several frames), strings and
resource groups (which hold more resources). Every scene and resource is
named by a 32-bit hash of its upper-case name (FNV-1 with offset basis 0,
see docs/ff_fw_resources.md). The firmware library style.so loads them.

File layout (all little-endian):

  header (16 bytes)  u32 magic (0x18), u32 scene count, u16 width, u16 height,
                     u32 flag (always 1)
  scene index        count x {u32 id, u32 file offset, u32 size}
  scene (41 bytes)   s16 x, y, w, h; u32 background; u8 visible, opaque;
                     u16 transparence; u32 child count; u32 child offset
                     (from the scene start); u8 direction; u8 keys[16]
  resource header    u8 type, u32 id, u32 next (bytes to the next sibling,
                     0 for the last one)
  type 1 picregion   +9 s16 x, y, w, h; +17 u8 visible; +18 u16 frames;
                     +20 u32 offset of a u16 picture-id list (from the record)
  type 2 string      +9 s16 x, y, w, h; +17 u32 foreground; +21 u32 background;
                     +25 u8 visible, text_align, mode, font_height;
                     +29 u16 string id; +31 u8 scroll; +32 s8 direction;
                     +33 u16 space; +35 u16 pixel                (37 bytes)
  type 3 resgroup    +9 s16 abs_x, abs_y, x, y, w, h; +21 u32 background;
                     +25 u8 visible, opaque; +27 u16 transparence;
                     +29 u32 child count; +33 u32 child offset    (37 bytes)
  type 4 picture     +9 s16 x, y, w, h; +17 u8 visible; +18 u16 picture id
                                                                  (20 bytes)

Picture and string ids count from 1 into the matching .res / <app>_<lang>.str
file. Ids above 10000 point into the common files (commonui.res, commonui_*.str)
after subtracting 10000.

Usage examples:
  actions_sty.py app.sty                       readable dump
  actions_sty.py --scan app.app app.sty        also name hashes from identifiers
                                               found in app.app
  actions_sty.py --names names.tsv --tsv out.tsv *.sty
  actions_sty.py --refs app.app --refs commonui.so --unused app.sty
                                               mark records whose hash the code
                                               uses, list unreferenced ids
"""
import argparse
import os
import re
import struct
import sys

FNV_PRIME = 16777619
TYPES = {1: "picregion", 2: "string", 3: "resgroup", 4: "picture"}
COMMON_BASE = 10000


def name_hash(name):
    """FNV-1, 32-bit, offset basis 0, over the upper-case name."""
    h = 0
    for c in name.upper().encode("latin-1"):
        h = ((h * FNV_PRIME) & 0xFFFFFFFF) ^ c
    return h


class StyError(Exception):
    pass


class Record:
    def __init__(self, **kw):
        self.__dict__.update(kw)
        self.children = []


def _u(fmt, b, off):
    try:
        return struct.unpack_from("<" + fmt, b, off)
    except struct.error:
        raise StyError("truncated record at 0x%x" % off)


def _record_size(b, p):
    typ, _rid, nxt = _u("BII", b, p)
    if nxt:
        return nxt
    if typ == 4:
        return 20
    if typ == 2:
        return 37
    if typ == 1:
        frames, po = _u("HI", b, p + 18)
        return po + 2 * frames
    if typ == 3:
        count, co = _u("II", b, p + 29)
        q = p + co
        for _ in range(count):
            q += _record_size(b, q)
        return q - p
    raise StyError("unknown resource type %d at 0x%x" % (typ, p))


def _parse_children(b, start, count, limit, depth):
    out = []
    p = start
    for _ in range(count):
        if p + 9 > limit:
            raise StyError("child list runs past its parent at 0x%x" % p)
        typ, rid, nxt = _u("BII", b, p)
        r = Record(type=typ, id=rid, offset=p, next=nxt, depth=depth,
                   pics=[], str_id=None)
        if typ == 4:
            r.x, r.y, r.w, r.h, r.visible, pic = _u("hhhhBH", b, p + 9)
            r.pics = [pic]
        elif typ == 1:
            r.x, r.y, r.w, r.h, r.visible, frames, po = _u("hhhhBHI", b, p + 9)
            r.pics = list(_u("%dH" % frames, b, p + po))
        elif typ == 2:
            (r.x, r.y, r.w, r.h, r.fg, r.bg, r.visible, r.align, r.mode,
             r.font, r.str_id, r.scroll, r.dir, r.space, r.pixel) = \
                _u("hhhhIIBBBBHBbHH", b, p + 9)
        elif typ == 3:
            (r.abs_x, r.abs_y, r.x, r.y, r.w, r.h, r.bg, r.visible, r.opaque,
             r.alpha, count2, co) = _u("hhhhhhIBBHII", b, p + 9)
            size = _record_size(b, p)
            r.children = _parse_children(b, p + co, count2, p + size, depth + 1)
        else:
            raise StyError("unknown resource type %d at 0x%x" % (typ, p))
        out.append(r)
        p += _record_size(b, p)
    if p > limit:
        raise StyError("child list ends at 0x%x, past its parent (0x%x)" % (p, limit))
    return out


def parse(path):
    """Return (header dict, list of scene Records)."""
    b = open(path, "rb").read()
    if len(b) < 16:
        raise StyError("file too short")
    magic, n, width, height, flag = _u("IIHHI", b, 0)
    if magic != 0x18:
        raise StyError("bad magic 0x%x" % magic)
    scenes = []
    for i in range(n):
        sid, off, size = _u("III", b, 16 + 12 * i)
        if off + size > len(b):
            raise StyError("scene 0x%08x runs past the end of the file" % sid)
        (x, y, w, h, bg, vis, opaque, alpha, count, co, direction) = \
            _u("hhhhIBBHIIB", b, off)
        s = Record(type=0, id=sid, offset=off, size=size, x=x, y=y, w=w, h=h,
                   bg=bg, visible=vis, opaque=opaque, alpha=alpha,
                   direction=direction, keys=b[off + 25:off + 41], depth=0,
                   pics=[], str_id=None)
        s.children = _parse_children(b, off + co, count, off + size, 1)
        scenes.append(s)
    return {"magic": magic, "scenes": n, "width": width, "height": height,
            "flag": flag, "size": len(b)}, scenes


def walk(records, parents=()):
    for r in records:
        yield r, parents
        if r.children:
            yield from walk(r.children, parents + (r,))


# ---------------------------------------------------------------- names

IDENT = re.compile(rb"[A-Za-z_][A-Za-z0-9_]{2,63}")


def load_names(paths, scans):
    names = {}

    def add(h, n, src):
        lst = names.setdefault(h, [])
        if n not in [x[0] for x in lst]:
            lst.append((n, src))

    for p in paths:
        for line in open(p, encoding="utf-8"):
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            f = line.split("\t")
            if len(f) >= 2 and re.fullmatch(r"(0x)?[0-9a-fA-F]{8}", f[0]):
                src = f[2] if len(f) > 2 else "file"
                add(int(f[0], 16), f[1], src)
            else:
                add(name_hash(f[0]), f[0].upper(), "file")
    for p in scans:
        for m in set(IDENT.findall(open(p, "rb").read())):
            n = m.decode().upper()
            add(name_hash(n), n, "binary")
    return names


def show_name(names, h):
    """All known names of a hash; '?' marks a guessed name."""
    return "|".join(n + ("?" if src == "guess" else "")
                    for n, src in names.get(h, []))


# ---------------------------------------------------------------- code refs

def elf_constants(path):
    """32-bit constants a MIPS32 little-endian ELF can load: lui+ori/addiu
    pairs in code, and every aligned word of its loaded sections (tables of
    hashes). Over-approximates, which is the safe side for "unused"."""
    b = open(path, "rb").read()
    if b[:4] != b"\x7fELF" or b[4] != 1 or b[5] != 1:
        raise StyError("%s: not a 32-bit little-endian ELF" % path)
    shoff, = struct.unpack_from("<I", b, 0x20)
    shentsize, shnum = struct.unpack_from("<HH", b, 0x2E)
    consts = set()
    for i in range(shnum):
        (_name, stype, flags, _addr, off, size) = struct.unpack_from(
            "<IIIIII", b, shoff + i * shentsize)
        if stype != 1 or not flags & 2:  # PROGBITS and ALLOC only
            continue
        data = b[off:off + size]
        words = struct.unpack_from("<%dI" % (len(data) // 4), data)
        # every aligned word: read-only data (hash tables) sits in .text here
        consts.update(words)
        if flags & 4:  # code
            for k, w in enumerate(words):
                if w >> 26 != 0x0F:  # lui
                    continue
                rt, hi = (w >> 16) & 31, w & 0xFFFF
                for w2 in words[k + 1:k + 257]:
                    op, rs, imm = w2 >> 26, (w2 >> 21) & 31, w2 & 0xFFFF
                    if rs != rt:
                        continue
                    if op == 0x0D:  # ori
                        consts.add((hi << 16) | imm)
                    elif op == 0x09:  # addiu
                        consts.add(((hi << 16) + (imm - (imm >> 15 << 16))) & 0xFFFFFFFF)
    return consts


def mark_lookups(scenes, consts):
    """r.lookup: 'yes' if the code uses the hash and every parent is
    reachable, 'parent' if the code uses the hash but a parent is not
    reachable, 'no' if the hash is not in the code."""
    for r, parents in walk(scenes):
        if r.id not in consts:
            r.lookup = "no"
        elif all(p.lookup == "yes" for p in parents):
            r.lookup = "yes"
        else:
            r.lookup = "parent"


# ---------------------------------------------------------------- output

def fmt_record(r, name):
    t = TYPES.get(r.type, "scene")
    head = "%-9s 0x%08x %-28s" % (t, r.id, name)
    if r.type == 0:
        keys = " ".join("%02x" % k for k in r.keys)
        return ("%s @0x%x size %d  (%d,%d) %dx%d bg 0x%06x visible %d opaque %d "
                "transparence %d direction %d keys [%s] children %d" %
                (head, r.offset, r.size, r.x, r.y, r.w, r.h, r.bg, r.visible,
                 r.opaque, r.alpha, r.direction, keys, len(r.children)))
    if r.type == 4:
        return "%s (%d,%d) %dx%d vis %d pic %d" % (
            head, r.x, r.y, r.w, r.h, r.visible, r.pics[0])
    if r.type == 1:
        return "%s (%d,%d) %dx%d vis %d frames %d pics %s" % (
            head, r.x, r.y, r.w, r.h, r.visible, len(r.pics),
            ",".join(map(str, r.pics)))
    if r.type == 2:
        return ("%s (%d,%d) %dx%d vis %d str %d fg 0x%06x bg 0x%06x align 0x%02x "
                "mode %d font %d scroll %d dir %d space %d pixel %d" %
                (head, r.x, r.y, r.w, r.h, r.visible, r.str_id, r.fg, r.bg,
                 r.align, r.mode, r.font, r.scroll, r.dir, r.space, r.pixel))
    return ("%s abs (%d,%d) rel (%d,%d) %dx%d bg 0x%06x vis %d opaque %d "
            "transparence %d children %d" %
            (head, r.abs_x, r.abs_y, r.x, r.y, r.w, r.h, r.bg, r.visible,
             r.opaque, r.alpha, len(r.children)))


TSV_HEAD = ["file", "scene", "path", "depth", "offset", "type", "id", "name",
            "x", "y", "w", "h", "visible", "pics", "str_id", "lookup"]


def tsv_rows(path, scenes, names, has_refs):
    for r, parents in walk(scenes):
        scene = parents[0] if parents else r
        yield [os.path.basename(path), "0x%08x" % scene.id,
               "/".join("0x%08x" % p.id for p in parents),
               str(r.depth), "0x%x" % r.offset, TYPES.get(r.type, "scene"),
               "0x%08x" % r.id, show_name(names, r.id),
               str(r.x), str(r.y), str(r.w), str(r.h), str(r.visible),
               ",".join(map(str, r.pics)),
               "" if r.str_id is None else str(r.str_id),
               r.lookup if has_refs else ""]


def res_count(path):
    """Entry count of a RES-format file (.res or .str); None if unusable."""
    try:
        with open(path, "rb") as f:
            h = f.read(6)
    except OSError:
        return None
    if len(h) < 6 or h[:3] != b"RES":
        return None
    return struct.unpack_from("<H", h, 4)[0]


def unused_report(path, scenes, has_refs, res_path, str_path):
    """Picture / string ids that no record (or no reachable record) uses."""
    base = os.path.splitext(path)[0]
    res_path = res_path or base + ".res"
    if str_path is None:
        d = os.path.dirname(path)
        stem = os.path.basename(base)
        cands = [os.path.join(d, f) for f in sorted(os.listdir(d))
                 if f.lower().startswith(stem.lower() + "_") and f.endswith(".str")]
        cands.sort(key=lambda c: not c.endswith("_en_GB.str"))
        str_path = next((c for c in cands if res_count(c)), None)
    out = []
    for kind, fpath, attr in (("picture", res_path, "pics"), ("string", str_path, "str")):
        n = res_count(fpath) if fpath else None
        if not n:
            out.append("  %s ids: no usable file (%s)" % (kind, fpath))
            continue
        any_ref, live_ref = set(), set()
        for r, _p in walk(scenes):
            ids = r.pics if attr == "pics" else ([r.str_id] if r.str_id is not None else [])
            ids = [i - COMMON_BASE if i > COMMON_BASE else i for i in ids]
            any_ref.update(ids)
            if has_refs and r.lookup == "yes":
                live_ref.update(ids)
        never = [i for i in range(1, n + 1) if i not in any_ref]
        out.append("  %ss in %s: %d; not in any record: %s" % (
            kind, os.path.basename(fpath), n, never or "none"))
        if has_refs:
            dead = [i for i in range(1, n + 1) if i in any_ref and i not in live_ref]
            out.append("  %ss only in records the code never looks up: %s" % (
                kind, dead or "none"))
    return out


def main():
    ap = argparse.ArgumentParser(
        description="Decode Actions .sty UI layout files (scenes, pictures, "
                    "strings, resource groups).",
        formatter_class=argparse.RawDescriptionHelpFormatter, epilog=__doc__)
    ap.add_argument("sty", nargs="*", help=".sty files")
    ap.add_argument("--names", action="append", default=[], metavar="FILE",
                    help="names to resolve hashes: lines 'NAME' or "
                         "'hash<TAB>name[<TAB>source]' (repeatable)")
    ap.add_argument("--scan", action="append", default=[], metavar="BIN",
                    help="harvest identifiers from a binary and use those whose "
                         "hash matches (repeatable)")
    ap.add_argument("--refs", action="append", default=[], metavar="ELF",
                    help="ELF whose code/data constants count as hash look-ups "
                         "(repeatable); adds a lookup column")
    ap.add_argument("--unused", action="store_true",
                    help="list picture/string ids not used by any record "
                         "(and, with --refs, by any looked-up record)")
    ap.add_argument("--res", help="picture file for --unused (default: <sty>.res)")
    ap.add_argument("--str", dest="strf",
                    help="string file for --unused (default: first valid <sty>_*.str)")
    ap.add_argument("--tsv", metavar="OUT", help="also write a TSV of all records")
    ap.add_argument("--check", action="store_true",
                    help="only parse and print one summary line per file")
    ap.add_argument("--hash", action="append", default=[], metavar="NAME",
                    help="print the hash of NAME and exit")
    a = ap.parse_args()

    if a.hash:
        for n in a.hash:
            print("0x%08x  %s" % (name_hash(n), n.upper()))
        return 0
    if not a.sty:
        ap.error("no .sty file given")

    names = load_names(a.names, a.scan)
    consts = set()
    for p in a.refs:
        consts |= elf_constants(p)
    tsv = open(a.tsv, "w", encoding="utf-8") if a.tsv else None
    if tsv:
        tsv.write("\t".join(TSV_HEAD) + "\n")
    bad = 0
    for path in a.sty:
        try:
            hdr, scenes = parse(path)
        except (StyError, OSError) as e:
            print("%s: FAILED: %s" % (path, e))
            bad += 1
            continue
        nrec = sum(1 for _ in walk(scenes))
        if a.refs:
            mark_lookups(scenes, consts)
        if a.check:
            print("%s: ok, %d scenes, %d records, %dx%d" % (
                path, len(scenes), nrec - len(scenes), hdr["width"], hdr["height"]))
            continue
        print("%s: magic 0x%x, %d scenes, screen %dx%d, flag %d, %d bytes" % (
            path, hdr["magic"], hdr["scenes"], hdr["width"], hdr["height"],
            hdr["flag"], hdr["size"]))
        for r, _parents in walk(scenes):
            mark = ""
            if a.refs:
                mark = {"yes": "[L] ", "no": "[-] ", "parent": "[p] "}[r.lookup]
            print("  " * (r.depth + 1) + mark + fmt_record(r, show_name(names, r.id)))
        if a.unused:
            for line in unused_report(path, scenes, bool(a.refs), a.res, a.strf):
                print(line)
        if tsv:
            for row in tsv_rows(path, scenes, names, bool(a.refs)):
                tsv.write("\t".join(row) + "\n")
        print()
    if a.refs and not a.check:
        print("lookup marks: [L] hash used by the code and all parents reachable, "
              "[-] hash not in the code, [p] hash in the code but a parent is not")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
