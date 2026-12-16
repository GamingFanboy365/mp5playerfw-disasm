#!/usr/bin/env python3
"""Decode and render the boot font TEST16.BIN (boot file type 14).

Format, from the text-drawing code in upg_lcd.bin (0xc05002c4..) and
welcome.bin (0xc0220090..):

  * 128 records of 33 bytes, indexed by the character code (ASCII 0-127).
  * record[0:32]  bitmap, record[32]  glyph width w in pixels (also the advance).
  * The bitmap is a stream of rows; each row is ceil(w/8) bytes, most
    significant bit = leftmost pixel. Only w bits of each row are used.
  * The unpacked pixel stream is drawn w pixels per line for `height` lines.
    upg_lcd.bin sets {record size 33, height 16}. welcome.bin sets
    {record size 129, height 32}, a 32-pixel layout that doesn't match this file.
  * Set bits are written as 0xFFFF (white) into an RGB565 frame buffer that was
    cleared to 0 (black). There is no extra spacing between characters.

Usage:
  boot_font.py TEST16.BIN sheet OUT.png [--scale N]
  boot_font.py TEST16.BIN text  OUT.png "string" [more strings...] [--scale N]
  boot_font.py TEST16.BIN dump
"""
import sys

REC = 33
HEIGHT = 16


def load(path):
    data = open(path, "rb").read()
    if len(data) != 128 * REC:
        raise SystemExit(f"{path}: expected {128 * REC} bytes, got {len(data)}")
    return data


def glyph(data, code):
    """Return (width, rows) where rows is a list of HEIGHT lists of 0/1."""
    rec = data[code * REC:(code + 1) * REC]
    w = rec[32]
    if w == 0:
        return 0, [[] for _ in range(HEIGHT)]
    stride = (w + 7) // 8
    pixels = []
    for off in range(0, 32, stride):
        row = rec[off:off + stride]
        if len(row) < stride:
            break
        for bit in range(w):
            pixels.append((row[bit // 8] << (bit % 8)) & 0x80 and 1 or 0)
    rows = [pixels[r * w:(r + 1) * w] for r in range(HEIGHT)]
    return w, rows


def unused_rows_blank(data, code):
    """True if the rows past HEIGHT (only present when w <= 8) are all zero."""
    rec = data[code * REC:(code + 1) * REC]
    w = rec[32]
    stride = (w + 7) // 8 if w else 1
    return not any(rec[HEIGHT * stride:32])


def render_text(data, lines, scale):
    from PIL import Image
    widths = [sum(glyph(data, ord(c) & 0x7F)[0] for c in s) for s in lines]
    W = max(widths + [1]) + 8
    H = HEIGHT * len(lines) + 8
    im = Image.new("L", (W, H), 0)
    px = im.load()
    for li, s in enumerate(lines):
        x = (W - widths[li]) // 2          # upg_lcd.bin centres each line
        y0 = 4 + li * HEIGHT
        for c in s:
            w, rows = glyph(data, ord(c) & 0x7F)
            for y, row in enumerate(rows):
                for dx, v in enumerate(row):
                    if v:
                        px[x + dx, y0 + y] = 255
            x += w
    return im.resize((W * scale, H * scale), Image.NEAREST)


def render_sheet(data, scale):
    from PIL import Image, ImageDraw
    cell_w, cell_h, label_h = 18, HEIGHT + 2, 10
    cols, rows_n = 16, 6                       # 0x20..0x7F
    im = Image.new("RGB", (cols * cell_w * scale, rows_n * (cell_h * scale + label_h)), (40, 40, 40))
    d = ImageDraw.Draw(im)
    for i in range(cols * rows_n):
        code = 0x20 + i
        w, g = glyph(data, code)
        cx, cy = (i % cols) * cell_w * scale, (i // cols) * (cell_h * scale + label_h)
        d.rectangle([cx, cy + label_h, cx + 16 * scale - 1, cy + label_h + HEIGHT * scale - 1], fill=(0, 0, 0))
        d.text((cx + 1, cy), f"{code:02X} w{w}", fill=(160, 200, 255))
        for y, row in enumerate(g):
            for x, v in enumerate(row):
                if v:
                    d.rectangle([cx + x * scale, cy + label_h + y * scale,
                                 cx + (x + 1) * scale - 1, cy + label_h + (y + 1) * scale - 1],
                                fill=(255, 255, 255))
    return im


def main(argv):
    scale = 1
    if "--scale" in argv:
        i = argv.index("--scale")
        scale = int(argv[i + 1])
        del argv[i:i + 2]
    if len(argv) < 3:
        raise SystemExit(__doc__)
    data, cmd = load(argv[1]), argv[2]
    if cmd == "dump":
        for code in range(128):
            w, g = glyph(data, code)
            if w == 0 and not any(data[code * REC:code * REC + 32]):
                continue
            ch = chr(code) if 32 <= code < 127 else "."
            print(f"0x{code:02X} '{ch}' width {w}" + ("" if unused_rows_blank(data, code) else "  (data past row 16)"))
            for row in g:
                print("    " + "".join("#" if v else "." for v in row))
    elif cmd == "sheet":
        render_sheet(data, scale or 1).save(argv[3])
    elif cmd == "text":
        render_text(data, argv[4:], scale).save(argv[3])
    else:
        raise SystemExit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
