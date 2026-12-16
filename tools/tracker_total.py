#!/usr/bin/env python3
"""Recompute the README's effort-weighted overall progress from the tracker table."""
import re, sys
p = sys.argv[1] if len(sys.argv) > 1 else "README.md"
r = open(p).read()
rows = [l for l in r.splitlines() if re.match(r"^\| .+ \| \d+ \| ~?\d+% \|", l)]
w = [int(l.split("|")[2]) for l in rows]
v = [int(re.sub(r"[~% ]", "", l.split("|")[3])) for l in rows]
overall = round(sum(a * b for a, b in zip(w, v)) / sum(w))
plain = round(sum(v) / len(v))
bar = "█" * round(overall / 5) + "░" * (20 - round(overall / 5))
r = re.sub(r"\*\*Overall: \d+%\*\* `[█░]+`", f"**Overall: {overall}%** `{bar}`", r)
r = re.sub(r"divided by the total weight \(\d+\)\. Unweighted, the average would be \d+%",
           f"divided by the total weight ({sum(w)}). Unweighted, the average would be {plain}%", r)
open(p, "w").write(r)
print(f"overall {overall}% (unweighted {plain}%, {len(rows)} steps, weight {sum(w)})")
