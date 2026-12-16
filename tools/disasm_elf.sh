#!/usr/bin/env bash
# Disassemble every MIPS ELF in a directory with GNU objdump.
# Needs: binutils-mipsel-linux-gnu (apt install binutils-mipsel-linux-gnu)
# Usage: tools/disasm_elf.sh <input dir> <output dir>
set -euo pipefail
in=$1; out=$2
OBJDUMP=${OBJDUMP:-mipsel-linux-gnu-objdump}
mkdir -p "$out"
for f in "$in"/*; do
    [ -f "$f" ] || continue
    [ "$(head -c4 "$f" | od -An -tx1 | tr -d ' \n')" = "7f454c46" ] || continue
    base=$(basename "$f")
    {
        echo "# $base"
        echo "# sha256 $(sha256sum "$f" | cut -d' ' -f1)"
        "$OBJDUMP" -x "$f" | sed 's/^/# /'
        "$OBJDUMP" -d -z "$f" -j .init -j .text -j .fini 2>/dev/null || "$OBJDUMP" -d -z "$f"
    } > "$out/$base.S"
done
