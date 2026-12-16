# mp5playerfw-disasm

Disassembly and reverse engineering of firmware from cheap MP5 media players.

Firmware binaries are **not** committed (see `.gitignore`). Each image is
identified by its SHA-256 in its notes page under `docs/`.

## Progress tracker

### Firmware 1: `ff.fw` (Actions ATJ2279B, MIPS32r2, µC/OS) · [notes](docs/ff_fw.md)

| Step | Status |
|---|---|
| Join the split upload (`ff.fwaa` + `ff.fwab` + `ff.fwac`) | ✅ Done |
| Identify the container format | ✅ Done: Actions FWU, v3 |
| Parse the outer header | ✅ Done: `tools/fwu_header.py` |
| Check the payload (entropy, ECB, XOR) | ✅ Done: fully encrypted |
| Decrypt the FWU payload | ✅ Done: Rockbox `atjboottool --fwu-decrypt` |
| Unpack the inner container | ✅ Done: an SQLite DB with 224 files, `tools/afi_sqlite_extract.py` |
| Identify the SoC model and CPU architecture | ✅ Done: ATJ2279B, MIPS32r2 little-endian |
| Map module load addresses | ✅ Done: fixed-address ELFs, see notes |
| Work out the call ABI between modules | ✅ Done: `lui v1,MOD / ori v1,FUNC / syscall` stubs |
| Disassemble the ELF modules | ⏳ In progress: `tools/disasm_elf.sh`, `init.exe` committed |
| Tie syscall module IDs to their exporting modules | ⬜ To do |
| Find load addresses of the raw boot binaries (`FWIM_N`, `MBREC`, `syscfg.sys`) | ⬜ To do |
| Disassemble the boot chain | ⬜ To do |
| Annotate the kernel (`syscfg.sys`, `libc_sys.ko`, `fs.ko`) | ⬜ To do |
| Map the hidden disk `HideDsk.img` (apps, UI resources) | ⬜ To do |
| Look at the emulator cores (SNES, PS1, MD, GB/GBA, Neo Geo) | ⬜ To do |

Legend: ✅ done · ⏳ in progress · ⬜ to do

## Tools

| Tool | Purpose |
|---|---|
| `tools/fwu_header.py` | Parse and check the outer header of an Actions FWU image |
| `tools/afi_sqlite_extract.py` | Extract every file and a manifest from a decrypted "Noya" SQLite AFI |
| `tools/disasm_elf.sh` | Disassemble every MIPS ELF in a folder with GNU objdump |

## Pipeline

```bash
cat ff.fwaa ff.fwab ff.fwac > ff.fw
python3 tools/fwu_header.py ff.fw
atjboottool -c --fwu-decrypt -o ff.afi ff.fw     # Rockbox utils/atj2137/atjboottool
python3 tools/afi_sqlite_extract.py ff.afi out/
tools/disasm_elf.sh out/FWIM disasm/             # needs binutils-mipsel-linux-gnu
```

## References

- Rockbox `atjboottool` (FWU/AFI/FW decryption and unpacking):
  https://github.com/Rockbox/rockbox/tree/master/utils/atj2137/atjboottool
