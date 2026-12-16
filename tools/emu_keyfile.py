#!/usr/bin/env python3
"""Decode the emulator key files (key_*.txt) and encrypted-game headers of ff.fw.

Reimplemented from libgb1.so (the one core that ships with symbols and DWARF):
  GetCRCNumber   -> fold_check()   XOR-fold into 20 bytes, invert, XOR the 5 words
  XYZ_070/071    -> fold20()       same fold, 20-byte result (header signature)
  XYZ_062/063    -> rc4()          plain RC4 (state[256], i/j kept at +256/+257)
  XYZ_023/067    -> game_cipher()  RC4 with key[3] and key[16] swapped first
  GameCheckAndDecryptInit -> parse_game_header()

The key-file part is checked against the 9 key files in the firmware (all pass
their checksum). The game-header part has NOT been tested on a real encrypted
game file, because the firmware ships none.

usage: emu_keyfile.py key FILE...        decode 64-byte key files
       emu_keyfile.py game FILE [KEYFILE]  check a game file's 128-byte trailer (its last 128 bytes)
"""
import struct
import sys

MAGIC = bytes.fromhex("112233445566778899aabbccddeeff75")
KEYFILE_XOR = 0x10030424


def fold20(data):
    acc = bytearray(20)
    for i, b in enumerate(data):
        acc[i % 20] ^= b
    return bytes(x ^ 0xFF for x in acc)


def fold_check(data):
    v = 0
    for w in struct.unpack("<5I", fold20(data)):
        v ^= w
    return v


def rc4(key, data):
    s = list(range(256))
    j = 0
    for i in range(256):
        j = (j + s[i] + key[i % len(key)]) & 0xFF
        s[i], s[j] = s[j], s[i]
    out = bytearray(data)
    i = j = 0
    for n in range(len(out)):
        i = (i + 1) & 0xFF
        j = (j + s[i]) & 0xFF
        s[i], s[j] = s[j], s[i]
        out[n] ^= s[(s[i] + s[j]) & 0xFF]
    return bytes(out)


def game_cipher(key32, data):
    k = bytearray(key32)
    k[3], k[16] = k[16], k[3]
    return rc4(bytes(k), data)


def decode_keyfile(raw):
    if len(raw) != 64:
        raise ValueError("key file must be 64 bytes")
    w = list(struct.unpack("<16I", raw))
    x = w[0] ^ KEYFILE_XOR
    for i in range(2, 16):
        w[i] ^= x
    d = struct.pack("<16I", *w)
    fid, flen, ver = struct.unpack_from("<HBB", d, 4)
    return {
        "crc": w[0],
        "crc_ok": fold_check(d[4:]) == w[0],
        "file_id": fid,
        "file_length": flen,
        "version": ver,
        "disk_sn": struct.unpack_from("<I", d, 8)[0],
        "create_date": d[0x18:0x20],
        "key": d[0x20:0x40],
    }


def parse_game_header(hdr, keyfile=None):
    """Mirror GameCheckAndDecryptInit's checks; returns (fields, problems, key)."""
    h = bytearray(hdr[:128])
    probs = []
    if h[:16] != MAGIC:
        return None, ["no magic: not an encrypted game"], None
    flen, hlen, elen = struct.unpack_from("<3i", h, 0x10)
    # 50 bytes DiskSN..Key are RC4-encrypted with the 16 bytes at 0x28
    h[0x38:0x6A] = rc4(bytes(h[0x28:0x38]), bytes(h[0x38:0x6A]))
    f = {
        "file_length": flen, "header_length": hlen, "encrypt_length": elen,
        "version": h[0x1C], "content_format": h[0x1D], "game_format": h[0x1E],
        "device_type": h[0x1F],
        "crc_encrypt_data": struct.unpack_from("<I", h, 0x20)[0],
        "crc_file": struct.unpack_from("<I", h, 0x24)[0],
        "content_id": bytes(h[0x28:0x32]),
        "disk_sn": struct.unpack_from("<I", h, 0x38)[0],
        "create_date": bytes(h[0x42:0x4A]),
        "cipher_al_id": h[0x6A], "sig_al_id": h[0x6B],
    }
    if hlen != 128:
        probs.append("header length is not 128")
    if h[0x1D] != 3:
        probs.append("content format is not 3")
    if h[0x1F] != 3:
        probs.append("device type is not 3")
    if h[0x6B] != 1:
        probs.append("signature algorithm is not 1")
    if fold20(bytes(h[:0x6C])) != bytes(h[0x6C:0x80]):
        probs.append("header signature mismatch")
    if h[0x6A] != 2 * h[0x1F]:
        probs.append("cipher algorithm is not 2 x device type")
    key = bytes(a ^ b for a, b in zip(h[0x4A:0x6A], h[0x28:0x48]))
    if h[0x1C] in (0xA1, 0xD6, 0xD7):
        if keyfile is None:
            probs.append(f"version {h[0x1C]:#x} needs a key file")
        elif h[0x1C] == 0xA1:
            key = bytes(a ^ b for a, b in zip(key, keyfile["key"]))
    return f, probs, key


def main(argv):
    if len(argv) < 3 or argv[1] not in ("key", "game"):
        sys.exit(__doc__)
    if argv[1] == "key":
        for p in argv[2:]:
            k = decode_keyfile(open(p, "rb").read())
            print(f"{p}: checksum {'ok' if k['crc_ok'] else 'BAD'}, "
                  f"file_id={k['file_id']:#06x} len={k['file_length']} "
                  f"ver={k['version']:#04x} disk_sn={k['disk_sn']:#010x} "
                  f"date={k['create_date'].hex()} key={k['key'].hex()}")
        return
    data = open(argv[2], "rb").read()
    kf = decode_keyfile(open(argv[3], "rb").read()) if len(argv) > 3 else None
    # The cores fseek to length - 128 and read the block there: it is a trailer.
    f, probs, key = parse_game_header(data[-128:], kf)
    if f is None:
        print(probs[0])
        return
    for k, v in f.items():
        print(f"{k:18} {v.hex() if isinstance(v, bytes) else hex(v)}")
    print("game key          ", key.hex())
    print("problems:", "; ".join(probs) or "none")


if __name__ == "__main__":
    main(sys.argv)
