# mp5playerfw-disasm

Disassembly and reverse engineering of firmware from cheap MP5 media players.

Firmware binaries and bulk decoded graphics are **not** committed (only the wiki images in `wiki/` are) (see `.gitignore`). Each image is
identified by its SHA-256 in its notes page under `docs/`.

## Progress tracker

### Firmware 1: `ff.fw` (Actions ATJ2279B, MIPS32r2, µC/OS) · [notes](docs/ff_fw.md)

**Overall: 100%** `████████████████████`

The overall figure is weighted by effort: each step has a weight for roughly how much work it is (1 for the smallest steps, 15 for the biggest open-ended jobs), and the overall is the sum of weight × % divided by the total weight (123). Unweighted, the average would be 100%.

| Step | Weight | % | Status |
|---|---|---|---|
| Join the split upload (`ff.fwaa` + `ff.fwab` + `ff.fwac`) | 1 | 100% | ✅ Done |
| Identify the container format | 1 | 100% | ✅ Done: Actions FWU, v3 |
| Parse the outer header | 1 | 100% | ✅ Done: `tools/fwu_header.py` |
| Check the payload (entropy, ECB, XOR) | 1 | 100% | ✅ Done: fully encrypted |
| Decrypt the FWU payload | 2 | 100% | ✅ Done: Rockbox `atjboottool --fwu-decrypt` |
| Unpack the inner container | 2 | 100% | ✅ Done: an SQLite DB with 224 files, `tools/afi_sqlite_extract.py` |
| Identify the SoC model and CPU architecture | 1 | 100% | ✅ Done: ATJ2279B, MIPS32r2 little-endian |
| Map module load addresses | 1 | 100% | ✅ Done: fixed-address ELFs, see notes |
| Work out the call ABI between modules | 2 | 100% | ✅ Done: `lui v1,MOD / ori v1,FUNC / syscall` stubs |
| Disassemble the ELF modules | 3 | 100% | ✅ Done: all 174 ELF files (136 firmware, 38 hidden disk) in `disasm/ff_fw/`, with labels; 7,281 of 7,283 syscalls named (1,086 syscall names) |
| Hand-annotate the ELF modules (beyond automatic labels) | 15 | 100% | ✅ First pass done for all 174: system programs, media engines, plugins, 35 kernel drivers ([I/O](docs/ff_fw_drivers_io.md), [display/power/input](docs/ff_fw_drivers_av.md)), [system libraries](docs/ff_fw_syslibs.md), [emulator cores](docs/ff_fw_emulator_cores.md) and every hidden-disk app ([media](docs/ff_fw_apps_media.md), [tools](docs/ff_fw_apps_tools.md), [small apps and launchers](docs/ff_fw_apps_small.md)). Big stripped modules (GUI, SQLite, FreeType, emulator cores) are mapped by structure and API, not function by function |
| Tie syscall module IDs to their exporting modules | 2 | 100% | ✅ Done for 20 IDs (including the hidden-disk app framework's 0x0d, 0x12, 0x13, 0x17): `tools/syscall_map.py`, `docs/ff_fw_syscall_mods.tsv`; no exporter found for 0x04, 0x05, 0x0e–0x10, 0x14 and 0x19 |
| Find load addresses of the raw boot binaries | 2 | 100% | ✅ Done: `docs/ff_fw_loadmap.tsv` |
| Work out the boot chain (ROM → MBREC → BREC → kernel) | 6 | 100% | ✅ Done: [`docs/ff_fw_boot.md`](docs/ff_fw_boot.md) |
| Decode `storage.bin` (boot-time NAND driver and FTL) | 4 | 100% | ✅ Done: [`docs/ff_fw_storage.md`](docs/ff_fw_storage.md) (24 commands, 107 labels; chip tables are in the upgrade files) |
| Disassemble the boot chain | 2 | 100% | ✅ Done: labelled listings in `disasm/ff_fw/` |
| Annotate the kernel (`syscfg.sys`) | 15 | 100% | ✅ Done: all 1,046 functions named ([`docs/ff_fw_kernel.md`](docs/ff_fw_kernel.md): µC/OS-II V2.52, VFS, zlib 1.2.3, ELF loader, USB debug link, GDB stub, timers, interrupts). Most names are ours, from behaviour; each row is marked Confirmed, Likely or Unknown purpose (7) |
| Trace the kernel boot flags (run mode, `init_param`, USB debug mode) | 3 | 100% | ✅ Done: [`docs/ff_fw_boot.md`](docs/ff_fw_boot.md#stage-4-kernel-syscfgsys) |
| Decode the boot keys and button map (`key.bin`, `key.ko`) | 3 | 100% | ✅ Done: [`docs/ff_fw_keys.md`](docs/ff_fw_keys.md) |
| Annotate `libc_sys.ko`, `fs.ko`, `sm.drv` | 5 | 100% | ✅ Done: [`docs/ff_fw_modules.md`](docs/ff_fw_modules.md) (POSIX layer, FAT file system, NAND driver/FTL; 266 symbols) |
| Decode picture formats (raw pictures and `.res`) | 3 | 100% | ✅ Done: `tools/actions_pic.py` |
| Decode the UI layouts (`.sty`) and string files (`.str`) | 4 | 100% | ✅ Done: `tools/actions_sty.py`, `tools/actions_str.py`, [`docs/ff_fw_resources.md`](docs/ff_fw_resources.md). All 23 layouts and 550 of 551 string files parse (the last is all zeros); names are an FNV-0 hash: 1,058 of 1,490 named, including an exhaustive search of every name with an unknown part of up to 7 characters (`tools/sty_hash_search.py`) |
| Map the hidden disk `HideDsk.img` (apps, UI resources) | 5 | 100% | ✅ Done: every file decoded and accounted for ([`docs/ff_fw_inventory.md`](docs/ff_fw_inventory.md): 792 files plus 1 deleted entry; FAT read directly, nothing hidden). 432 layout names aren't recorded anywhere in the firmware; they are long enough that a full search would give hundreds or more equally good matches per name |
| List unused and leftover content | 5 | 100% | ✅ Done: every one of the 1,017 files classified (727 used, 284 unused, 6 leftovers), plus pictures and strings no code looks up; [`docs/ff_fw_unused.md`](docs/ff_fw_unused.md) and wiki pages. Camera and radio results are Likely (they rest on those apps being unreachable) |
| Identify the emulator cores | 5 | 100% | ✅ Done: [`docs/ff_fw_emulators.md`](docs/ff_fw_emulators.md). All 9 cores identified; the Mega Drive core is the vendor's own emulator built on Musashi 3.3, C68K, CZ80, MAME `fm.c` and `sn76496.c` |
| Annotate the emulator front end (`emulator.app`, `libemu.so`) | 4 | 100% | ✅ Done: [`docs/ff_fw_emulator_frontend.md`](docs/ff_fw_emulator_frontend.md) (engine commands, core loading and updates, launch arguments, the slot-8 core interface; 17 built-in game shortcuts with no ROMs shipped) |
| Annotate the launcher and `init.exe` | 4 | 100% | ✅ Done: [`docs/ff_fw_launcher.md`](docs/ff_fw_launcher.md) (3-page home screen, what each of the 30 tiles starts) and [`docs/ff_fw_init.md`](docs/ff_fw_init.md) (start-up sequence up to `manager.app`, unused DRM path) |
| Annotate `manager.app` and the media engines | 6 | 100% | ✅ Done: [`docs/ff_fw_manager.md`](docs/ff_fw_manager.md) (app start/stop messages, music/radio exclusion, watchdogs), [`docs/ff_fw_media_engines_a.md`](docs/ff_fw_media_engines_a.md) and [`docs/ff_fw_media_engines_b.md`](docs/ff_fw_media_engines_b.md) (8 engines, 983 symbols; Flash player is swfdec 0.9.x; two engines never loaded) |
| Annotate `config.app`, `msg_serv.app` and the codec plugins | 8 | 100% | ✅ Done: [`docs/ff_fw_config_msgserv.md`](docs/ff_fw_config_msgserv.md) (drivers, boot/power-off stages, message server), [`docs/ff_fw_audio_plugins.md`](docs/ff_fw_audio_plugins.md) and [`docs/ff_fw_video_plugins.md`](docs/ff_fw_video_plugins.md) (62 plugins + `libalc`, `libsound`, `ipp`; 826 symbols) |
| Decode the encrypted-game scheme and key files | 3 | 100% | ✅ Done: RC4 over at most the first 8 KB, with a checksummed 128-byte trailer at the end of the file. `tools/emu_keyfile.py` matches the firmware's own code run in an emulator (`tools/emu_verify_gnuboy.py`: 2,756 checks across all 10 copies, on games the tool builds; no real encrypted game exists to try) |
| Count the arcade sets | 2 | 100% | ✅ Done: 612 sets (CPS1 137, Neo Geo 255, CPS2 220) in [`docs/ff_fw_arcade_sets.tsv`](docs/ff_fw_arcade_sets.tsv) |
| Decode the boot font (`TEST16.BIN`) | 2 | 100% | ✅ Done: 16-pixel proportional ASCII, [`docs/ff_fw_boot.md`](docs/ff_fw_boot.md#the-boot-font-test16bin-type-14) |

Legend: ✅ done · ⏳ in progress · ⬜ to do. A percentage with `~` is an estimate; the others are counted (functions named, modules listed, files decoded).

## Wiki articles

MediaWiki-format articles, ready to paste into a wiki, are in [`wiki/`](wiki/):

| File | Suggested page title |
|---|---|
| [`ATJ2279B_MP5_Player_ff.fw.wiki`](wiki/ATJ2279B_MP5_Player_ff.fw.wiki) | ATJ2279B MP5 Player (ff.fw) |
| [`ATJ2279B_MP5_Player_ff.fw_Unused_Content.wiki`](wiki/ATJ2279B_MP5_Player_ff.fw_Unused_Content.wiki) | ATJ2279B MP5 Player (ff.fw)/Unused Content |

They use plain MediaWiki markup only. The 15 images they link are in `wiki/` next to the pages, named as the `[[File:]]` links expect. Links between the pages use the `.wiki` file names so they work on GitHub; change them to page titles on a real MediaWiki.

## Tools

| Tool | Purpose |
|---|---|
| `tools/fwu_header.py` | Parse and check the outer header of an Actions FWU image |
| `tools/afi_sqlite_extract.py` | Extract every file and a manifest from a decrypted "Noya" SQLite AFI |
| `tools/disasm_elf.sh` | Disassemble every MIPS ELF in a folder with GNU objdump | (plain; superseded by `label_listings.py`)
| `tools/label_listings.py` | Labelled listings of every ELF module: symbols and named syscalls |
| `tools/syscall_names.py` | Build `docs/ff_fw_syscall_names.tsv`: a name for each syscall number |
| `tools/disasm_raw.py` | Disassemble raw boot/kernel binaries with load map and symbol labels |
| `tools/printk_names.py` | Name functions from `printk(file, line, __func__)` calls |
| `tools/syscall_map.py` | Map syscall module IDs to the module that registers them |
| `tools/actions_pic.py` | Decode raw pictures and `.res` resource files to PNG |
| `tools/actions_sty.py` | Decode `.sty` UI layouts (scene tree, name hashes, unused-resource check) |
| `tools/actions_str.py` | Decode `.str` string files |
| `tools/sty_hash_search.py` | Exhaustive meet-in-the-middle search for short `.sty` names |
| `tools/emu_keyfile.py` | Decode emulator key files (`key_*.txt`); check, build (`make`) and decrypt encrypted games |
| `tools/emu_verify_gnuboy.py` | Run the firmware's own game-decryption code in an emulator (unicorn) to check `emu_keyfile.py` |
| `tools/arcade_sets.py` | List the arcade sets in `libsg1-3.so` from their built-in ROM database |
| `tools/boot_font.py` | Dump and render the `TEST16.BIN` boot font (glyph sheet, sample text) |

## Pipeline

```bash
cat ff.fwaa ff.fwab ff.fwac > ff.fw
python3 tools/fwu_header.py ff.fw
atjboottool -c --fwu-decrypt -o ff.afi ff.fw     # Rockbox utils/atj2137/atjboottool
python3 tools/afi_sqlite_extract.py ff.afi out/
python3 tools/label_listings.py elf_list.txt out/FWIM disasm/ff_fw   # needs binutils-mipsel-linux-gnu
```

## References

- Rockbox `atjboottool` (FWU/AFI/FW decryption and unpacking):
  https://github.com/Rockbox/rockbox/tree/master/utils/atj2137/atjboottool

## Licence

The repository is released under **CC0 1.0** (see [`LICENSE`](LICENSE)). That covers
our own work: the notes in `docs/`, the scripts in `tools/`, and the text of the wiki
articles.

CC0 can't cover what we don't own:
- **Vendor material:** the images in `wiki/` are decoded from the firmware, and the
  listings in `disasm/` are disassembled from the vendor's code. Both remain the
  property of their copyright holders and are here for research and documentation.
- **Third-party projects** named in the notes (Musashi, MAME, Snes9x, gpSP, gnuboy,
  PCSX, P.E.Op.S., NJEMU, FakeNES, swfdec, Rockbox and others) keep their own licences.
  No source code from them is copied into this repository; the notes cite them as
  evidence only.
- The firmware files themselves, and the console BIOS files inside them, are never
  committed (see `.gitignore`).
