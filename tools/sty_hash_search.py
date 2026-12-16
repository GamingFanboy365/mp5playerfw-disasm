#!/usr/bin/env python3
"""Exhaustive search for short layout names that match unnamed .sty hashes.

Layout (.sty) records are named by FNV-0 (FNV-1, offset basis 0) of the upper-case
name: h = 0; for each byte c: h = (h * 16777619) mod 2^32 XOR c. Each step can be
undone (16777619 is odd, so it has an inverse mod 2^32), which allows a
meet-in-the-middle search: for a name PREFIX + MIDDLE + SUFFIX with a MIDDLE of n
characters, hash PREFIX + the first f characters forwards, unwind SUFFIX + the last
n - f characters backwards from the target, and look for equal states. That finds
every MIDDLE of up to --max characters (default 7; 8 takes a few minutes) over A-Z, 0-9 and "_" without
trying the 37^n strings one by one.

A 32-bit hash has 2^32 values, so from about 6 characters on, random strings match
too: about 37^n / 2^32 per target and pattern (0.6 at n = 6, 22 at n = 7). The
script therefore rates each hit: "unique" when it is the only hit of up to 5 characters for
that target across all patterns (chance hits that short are rare: about 0.017 per target and
pattern), and "words" when every "_"-separated part of
MIDDLE is a word from the vocabulary (optionally followed by digits) (tokens of known names, English .str text and
identifiers in the hidden-disk binaries). Hits outside those two groups are almost
certainly chance matches.

Usage: sty_hash_search.py ALL.tsv NAMES.tsv VOCAB.txt OUT.tsv [--max N]
  ALL.tsv    actions_sty.py --tsv output for all .sty files (columns type, id)
  NAMES.tsv  known names: hash<TAB>name<TAB>source (hashes listed here are skipped)
  VOCAB.txt  one word per line (upper case); build it from tokens of known names (any
             length) plus words of 3+ letters from English .str text and binary identifiers
"""
import argparse
import collections
import csv
import re

import numpy as np

P = 16777619
PINV = pow(P, -1, 1 << 32)
ALPHA = b"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"
A = np.frombuffer(ALPHA, dtype=np.uint8).astype(np.uint64)
M = np.uint64(0xFFFFFFFF)

# name patterns per record type, from the names confirmed in the binaries
PATTERNS = {
    "picture": [("PIC_", "")],
    "string": [("STR_", "")],
    "picregion": [("PICREGION_", ""), ("PICREG_", ""), ("REG_", ""), ("PIC_", "")],
    "resgroup": [("REG_", ""), ("", "_RESGROUP")],
    "scene": [("", "_SCENE")],
}


def fnv0(s, h=0):
    for c in s.encode():
        h = ((h * P) & 0xFFFFFFFF) ^ c
    return h


def unwind(h, s):
    for c in reversed(s.encode()):
        h = ((h ^ c) * PINV) & 0xFFFFFFFF
    return h


def forward(start, f):
    """States after every string of length f (index = base-37 digits, first char most significant)."""
    st = np.array([start], dtype=np.uint64)
    for _ in range(f):
        st = (((st[:, None] * np.uint64(P)) & M) ^ A[None, :]).ravel()
    return st


def backward(targets, b):
    """States before every string of length b, for each target (index as in forward())."""
    st = np.asarray(targets, dtype=np.uint64)[:, None]
    # unwind the last character first; build the index so that the first character
    # of the b-string is the most significant digit
    for k in range(b):
        nxt = (((st[:, None, :] ^ A[None, :, None]) * np.uint64(PINV)) & M)
        # nxt[t, c, j]: char c placed before the already-unwound tail j
        st = nxt.reshape(st.shape[0], -1)
    return st


def decode(i, n):
    out = []
    for _ in range(n):
        out.append(ALPHA[i % 37])
        i //= 37
    return bytes(reversed(out)).decode()


def search(prefix, suffix, targets, max_len):
    """Yield (target, middle) for every middle of 1..max_len characters."""
    tarr = np.array([unwind(t, suffix) for t in targets], dtype=np.uint64)
    tmap = {}
    for t, u in zip(targets, tarr.tolist()):
        tmap.setdefault(u, []).append(t)
    start = fnv0(prefix)
    fwd_cache = {}
    for n in range(1, max_len + 1):
        f = min(n, 4)
        b = n - f
        if f not in fwd_cache:
            fs = forward(start, f)
            order = np.argsort(fs, kind="stable")
            fwd_cache[f] = (fs[order], order)
        fs, order = fwd_cache[f]
        # unwind the targets in chunks, so that n = 8 (37^4 states per target) fits in memory
        chunk = max(1, (1 << 22) // 37 ** b)
        for c0 in range(0, len(tarr), chunk):
            bs = backward(tarr[c0:c0 + chunk], b) if b else tarr[c0:c0 + chunk, None]
            flat = bs.ravel()
            lo = np.searchsorted(fs, flat, "left")
            hi = np.searchsorted(fs, flat, "right")
            for k in np.nonzero(hi > lo)[0]:
                bi = int(k) % bs.shape[1]
                for j in range(lo[k], hi[k]):
                    mid = decode(int(order[j]), f) + (decode(bi, b) if b else "")
                    h = fnv0(prefix + mid + suffix)
                    if h in targets:
                        yield h, mid


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("all_tsv")
    ap.add_argument("names_tsv")
    ap.add_argument("vocab")
    ap.add_argument("out")
    ap.add_argument("--max", type=int, default=7)
    a = ap.parse_args()

    types = collections.defaultdict(set)
    for r in csv.DictReader(open(a.all_tsv), delimiter="\t"):
        types[int(r["id"], 16)].add(r["type"])
    known = set()
    for line in open(a.names_tsv):
        if line.strip() and not line.startswith("#"):
            known.add(int(line.split("\t")[0], 16))
    vocab = {w.strip().upper() for w in open(a.vocab) if w.strip()}

    hits = collections.defaultdict(list)  # target -> [(name, middle)]
    for t, pats in PATTERNS.items():
        targets = {i for i, ts in types.items() if t in ts and i not in known}
        for prefix, suffix in pats:
            for h, mid in search(prefix, suffix, targets, a.max):
                hits[h].append((prefix + mid + suffix, mid))

    with open(a.out, "w") as f:
        f.write("hash\ttype\tname\tmiddle_len\trating\n")
        for h in sorted(hits):
            short = [x for x in hits[h] if len(x[1]) <= 5]
            for name, mid in sorted(hits[h], key=lambda x: (len(x[1]), x[0])):
                parts = [p for p in mid.split("_") if p]
                words = bool(parts) and all(re.sub(r"\d+$", "", p) in vocab for p in parts) \
                    and all(re.sub(r"\d+$", "", p) for p in parts) and "__" not in mid \
                    and not mid.startswith("_") and not mid.endswith("_")
                if len(short) == 1 and len(mid) <= 5:
                    rating = "unique"
                elif words:
                    rating = "words"
                else:
                    rating = "chance"
                f.write(f"0x{h:08x}\t{'/'.join(sorted(types[h]))}\t{name}\t{len(mid)}\t{rating}\n")
    n = collections.Counter()
    for line in open(a.out).read().splitlines()[1:]:
        n[line.split("\t")[4]] += 1
    print(f"targets with hits: {len(hits)}; rows by rating: {dict(n)}")


if __name__ == "__main__":
    main()
