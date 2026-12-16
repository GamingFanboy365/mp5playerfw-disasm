# mp5playerfw-disasm

Disassembly and reverse engineering of firmware from cheap MP5 media players.

Firmware binaries are **not** committed (see `.gitignore`). Each image is
identified by its SHA-256 in its notes page under `docs/`.

## Progress tracker

### Firmware 1: `ff.fw` (Actions Semiconductor FWU v3) · [notes](docs/ff_fw.md)

| Step | Status |
|---|---|
| Join the split upload (`ff.fwaa` + `ff.fwab` + `ff.fwac`) | ✅ Done |
| Identify the container format | ✅ Done: Actions FWU, v3 |
| Parse the outer header | ✅ Done: `tools/fwu_header.py` |
| Check the payload (entropy, ECB, XOR) | ✅ Done: fully encrypted |
| Decrypt the FWU payload | ⏳ Next: Rockbox `atjboottool --fwu` |
| Unpack the inner AFI/FW archive | ⬜ To do |
| Identify the SoC model and CPU architecture | ⬜ To do |
| Find the load address and entry point | ⬜ To do |
| Disassemble the bootloader | ⬜ To do |
| Disassemble the main system code | ⬜ To do |
| Map resources (UI, fonts, games) | ⬜ To do |

Legend: ✅ done · ⏳ in progress · ⬜ to do

## Tools

| Tool | Purpose |
|---|---|
| `tools/fwu_header.py` | Parse and check the outer header of an Actions FWU image |

## References

- Rockbox `atjboottool` (FWU/AFI/FW decryption and unpacking):
  https://github.com/Rockbox/rockbox/tree/master/utils/atj2137/atjboottool
