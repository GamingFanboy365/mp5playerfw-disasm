#!/usr/bin/env python3
"""Parse the outer header of an Actions Semiconductor FWU firmware image.

Layout from Rockbox utils/atj2137/atjboottool/fwu.c (struct fwu_hdr_t):
  0x00  sig[16]      11 22 33 .. ee ff 75
  0x10  u32 fw_size  total file size in bytes (little-endian)
  0x14  u32 block_size  always 512
  0x18  u8  version
  0x19  u8  unk
  0x1a  sig2[16]     identifies the FWU format version
"""
import hashlib
import struct
import sys

SIG = bytes.fromhex("112233445566778899aabbccddeeff75")
# (format version, version byte, unk byte, sig2) from atjboottool's g_version[]
VERSIONS = [
    (1, 0x0D, 0xD0, "765c509469b0a70310f17edb8890869d"),
    (1, 0x0E, 0xD0, "92227a770867ae061606b865a642f752"),
    (3, 0x7E, 0xE1, "3fadf8b02eaf6749b9855f634e5e8e2e"),
]


def main(path):
    with open(path, "rb") as f:
        data = f.read()
    hdr = data[:0x2A]
    sig, fw_size, block_size, ver, unk = struct.unpack_from("<16sIIBB", hdr)
    sig2 = hdr[0x1A:0x2A].hex()
    print(f"file        : {path}")
    print(f"length      : {len(data)} (0x{len(data):x})")
    print(f"sha256      : {hashlib.sha256(data).hexdigest()}")
    print(f"signature   : {sig.hex()} {'OK' if sig == SIG else 'MISMATCH'}")
    print(f"fw_size     : {fw_size} (0x{fw_size:x}) "
          f"{'== file length' if fw_size == len(data) else '!= file length'}")
    print(f"block_size  : {block_size}")
    print(f"version/unk : 0x{ver:02x} / 0x{unk:02x}")
    print(f"sig2        : {sig2}")
    match = [v for v in VERSIONS if v[1] == ver and v[2] == unk and v[3] == sig2]
    print(f"FWU format  : {'v%d' % match[0][0] if match else 'unknown'}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(f"usage: {sys.argv[0]} <firmware.fw>")
    main(sys.argv[1])
