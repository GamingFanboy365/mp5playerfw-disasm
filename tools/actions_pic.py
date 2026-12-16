#!/usr/bin/env python3
"""Decode Actions picture formats to PNG.

Two formats are handled:

* Raw picture files (boot_pic.bin, lock_pic.bin, lpow_pic.bin, upg_pic.bin):
  32-byte header {u32 checksum, u32 width, u32 height, u32 bytes_per_pixel (2),
  u32 data_len, ...} then RGB565 pixels.
* RES resource files (*.res on the hidden disk): "RES" magic, u16 count at
  offset 4, then 16-byte entries {u32 offset, u16 length, u8 type, char name[9]}.
  A picture entry is {u16 w, u16 h, u32 zlib_len} + zlib data that inflates to
  type 7: RGB565 (2 bytes/pixel) or type 8: RGB565 + 8-bit alpha (3 bytes/pixel).

Usage: actions_pic.py <out dir> <file> [file ...]
Needs Pillow.
"""
import os
import struct
import sys
import zlib

from PIL import Image


def rgb565a(raw, w, h):
    px = bytearray()
    for k in range(w * h):
        v = raw[3 * k] | raw[3 * k + 1] << 8
        r, g, b = v >> 11, (v >> 5) & 63, v & 31
        px += bytes(((r << 3) | (r >> 2), (g << 2) | (g >> 4), (b << 3) | (b >> 2), raw[3 * k + 2]))
    return Image.frombytes("RGBA", (w, h), bytes(px))


def decode_res(path, out):
    b = open(path, "rb").read()
    count = struct.unpack_from("<H", b, 4)[0]
    ents = []
    for i in range(count):
        off, _ln, typ = struct.unpack_from("<IHB", b, 16 + 16 * i)
        name = b[16 + 16 * i + 7:16 + 16 * i + 16].split(b"\0")[0].decode("latin-1")
        ents.append((off, typ, name))
    folder = os.path.join(out, os.path.splitext(os.path.basename(path))[0])
    os.makedirs(folder, exist_ok=True)
    done = 0
    for k, (off, typ, name) in enumerate(ents):
        end = ents[k + 1][0] if k + 1 < len(ents) else len(b)
        d = b[off:end]
        try:
            w, h, zlen = struct.unpack_from("<HHI", d, 0)
            raw = zlib.decompress(d[8:8 + zlen])
        except (struct.error, zlib.error):
            continue  # not a picture entry
        if len(raw) == w * h * 2:
            im = Image.frombytes("RGB", (w, h), raw, "raw", "BGR;16")
        elif len(raw) == w * h * 3:
            im = rgb565a(raw, w, h)
        else:
            continue
        im.save(os.path.join(folder, f"{name}.png"))
        done += 1
    print(f"{path}: {done}/{count} pictures")


def decode_raw(path, out):
    b = open(path, "rb").read()
    w, h, bpp, _ln = struct.unpack_from("<4I", b, 4)
    im = Image.frombytes("RGB", (w, h), b[32:32 + w * h * bpp], "raw", "BGR;16")
    dst = os.path.join(out, os.path.basename(path).rsplit(".", 1)[0] + ".png")
    im.save(dst)
    print(f"{path}: {w}x{h}")


def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    for path in sys.argv[2:]:
        with open(path, "rb") as f:
            magic = f.read(3)
        (decode_res if magic == b"RES" else decode_raw)(path, out)


if __name__ == "__main__":
    main()
