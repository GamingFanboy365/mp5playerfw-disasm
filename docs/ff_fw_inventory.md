# `ff.fw`: file inventory

Every file in firmware 1 (`ff.fw`, Actions ATJ2279B, version `1.1.10.200710`), with who uses it.
The full list is [`ff_fw_inventory.tsv`](ff_fw_inventory.tsv): one row per file.
This page explains the method, gives totals, and lists every file that is not used.

Marks: **Confirmed** = shown by code, a script or a config line. **Likely** = strong indirect
evidence, but the deciding code path was not traced to the end. **Unknown** = not decided.

## What was checked

| Set | Files | Source |
|---|---|---|
| `package` | 224 | the upgrade package, one row per `FileTable` entry ([`ff_fw_manifest.tsv`](ff_fw_manifest.tsv)) |
| `hidden_disk` | 792 | every file on the hidden disk (`HideDsk.img`, mounted at `/mnt/diska`) |
| `hidden_disk_deleted` | 1 | one deleted directory entry found on the hidden-disk image |
| **Total rows** | **1,017** | |

## Method

1. **String corpus.** All 1,015 extracted files (both sets, the kernel `syscfg.sys` and the boot
   code), as ASCII strings of 3+ characters and as UTF-16 strings. Each file's base name was
   searched in it. Short names were checked by hand for false hits (for example `tp.ko` only
   appears inside `amtp.ko`).
2. **Generated names.** Many files are opened by a pattern, not by their full name. These were
   matched to the pattern and to the config value that fills it:

   | Pattern | Code | Files |
   |---|---|---|
   | `%s/%s.sty`, `%s/%s.res`, `%s/%s_%s.str` | each app, theme dir `s480272_style_1` | app layouts, pictures, strings (19 apps × 29 languages) |
   | `%s/commonui/%s` | `applib.so` | `commonui` resources |
   | `%s%s/%s%s` = `/mnt/diska/apps/<name>/<name>.desktop`, fallback `apps/launcher/<name>.desktop` | `launcher.app` | launcher menu entries named in `config.txt` app lists |
   | `%s%s/%s_in%s` | `launcher.app` | `emulator_in.desktop` |
   | `ad`+decoder, `ap`+format, `ae`+format | audio engines | audio plugins |
   | `avd_`+ext, `vd_`+codec, `id_`+type, `ave_`/`ve_`/`ie_` | media engines | video and image plugins |
   | `key_<console>.txt` / `key_all.txt` | `emulator.app` (`emu_path_mode`) | emulator key files |
   | boot file type number | BREC `brec_boot_main` | `FWIM_N` boot files |
   | `/mnt/sdisk/%s.dat` + `*_bios` | emulator cores | BIOS files |
3. **Upgrade database.** The `FuncSpec` scripts (`LFI()`, `AFINFO()`, `BOOT()`, `HideDisk()`,
   `HWCHIPID*()`, `GEN_MFP_GPIO_CFG()`, `PDCDEC`) and the keyword tables say what the PC tool copies,
   where, and with which subtype word.
4. **`config.txt`.** Every path and file-name setting was matched to a file, and the switches that
   decide whether that path is ever taken (start mode, app lists, `emu_path_mode`, visibility flags).
5. **Disassembly** for the cases the strings could not settle: `launcher.app` `.desktop` loading,
   `applib.so` `lang.desktop`, `oem.ko` path decoding, kernel `set_uview_mode`, BREC `mfp.bin`.
6. **FAT walk of `HideDsk.img`.** A small FAT32 reader listed every directory entry (live, deleted,
   hidden, volume label), followed every cluster chain, and checked file slack, free clusters,
   lost chains, both FAT copies and the reserved sectors. `mdir` refused the image because of its
   boot-sector geometry (it works only with `MTOOLS_SKIP_CHECK=1`).
7. **Existing docs** ([`ff_fw.md`](ff_fw.md), [`ff_fw_unused.md`](ff_fw_unused.md), the app, launcher,
   boot, resource, driver and plugin pages) supplied reachability results, cited per row.

### Status values

| Status | Meaning |
|---|---|
| `used` | read by device code in the shipped configuration, or by the PC tool during an upgrade |
| `unused` | nothing reads it in the shipped configuration (the only reader is unreachable, switched off, or absent) |
| `leftover` | only a build-time input or PC-tool data, or a dead directory entry; never meant for the device |
| `missing-dependency` | a reachable file that breaks because something it needs is missing (none found) |
| `unknown` | could not decide |

## Totals

### By set and status

| Set | used | unused | leftover | unknown | Total |
|---|---|---|---|---|---|
| package | 192 | 27 | 5 | 0 | 224 |
| hidden_disk | 535 | 257 | 0 | 0 | 792 |
| hidden_disk_deleted | 0 | 0 | 1 | 0 | 1 |
| **Total** | **727** | **284** | **6** | **0** | **1,017** |

### By type

| Type | used | unused | leftover | unknown |
|---|---|---|---|---|
| string table (`.str`) | 464 | 87 | | |
| launcher `.desktop` entry | 2 | 140 | | |
| ELF library / plugin (`.so`) | 93 | 10 | | |
| ELF kernel module (`.ko`) | 32 | 5 | | |
| ELF app (`.app`, `.exe`) | 23 | 11 | | |
| raw MIPS code (boot files) | 21 | | | |
| code-page table (`.$$$`) | 26 | 1 | | |
| UI layout (`.sty`) | 19 | 4 | | |
| picture resource (`.res`) | 19 | 4 | | |
| data (`.bin`, `.hds`, other) | 10 | 2 | | |
| emulator key file (64 B `.txt`) | 1 | 8 | | |
| WAV audio | 4 | 3 | | |
| raw RGB565 picture (`.bin`) | 3 | 1 | | |
| GIF animation | | 4 | | |
| PNG picture | | 3 | | |
| TTS resource (`Resource.irf`) | | 1 | | |
| BIOS image | 3 | | | |
| input-method table | 2 | | | |
| TrueType font / bitmap font | 2 | | | |
| XML config (`mullang.xml`) / GBK text config (`config.txt`) | 2 | | | |
| FAT32 disk image (`HideDsk.img`) | 1 | | | |
| PC tool text config (`config.spc`, `FMTool.cfg`) | | | 2 | |
| Excel sheet (`.xls`) | | | 2 | |
| C header (`mfp.h`) | | | 1 | |
| deleted FAT entry | | | 1 | |

## Hidden-disk image: what the extraction could have missed

All **Confirmed** by the FAT walk.

| Check | Result |
|---|---|
| Live entries | 792 files, 55 folders, 1 volume label ("NO NAME"). Matches the extracted tree exactly |
| Hidden or system files | none (all attributes 0x00, one file 0x20) |
| Deleted entries | **one**: an older `apps/anim_on/s480272_style_1/anim_on.res`, 3,182,985 bytes |
| Lost cluster chains | none (7,242 allocated clusters, all reachable) |
| Data in free clusters | none (all zero) |
| File slack | all zero |
| Data after a folder's end marker | none |
| FAT copies | identical |
| Reserved sectors 1–31 | all zero: no FSInfo and no backup boot sector, though the boot sector points to sectors 1 and 6 |
| Size | the boot sector claims 4,194,304 sectors (2 GiB); the image is 33,865,728 bytes |
| Long names | the folder shown as `camera___` is really named `camera_备份` ("camera backup") |

The deleted `anim_on.res` was written at 07:12:30 on 2020-07-10, like every other file. The live
`ANIM_ON.RES` (8,646,502 bytes) reuses its first cluster (821) and was written at 15:39:10, the only
late file on the disk. The upgrade database shows `boot_pic.bin` built at 15:40, `config.txt` at
15:44 and `HideDsk.img` at 15:44. So the vendor **replaced the power-on animation and the boot logo
just before the final build** (Confirmed by timestamps). The old file's data is overwritten;
nothing is recoverable.

## Every file not marked `used`

### Package (32 files)

| File | Status | Reason |
|---|---|---|
| `FWIM/oemo.bin` | unused | **New.** No binary, script or config names "oemo". `oem.ko` decodes its path to `oem.bin` (Confirmed) |
| `FWIM/oem.so` | unused | no binary names it (Confirmed); it only loads `oem.ko`, which the libraries load directly |
| `FWIM/gsensor.ko`, `gpu.ko`, `shutoff.ko` | unused | nothing loads them (Confirmed) |
| `FWIM/tp.ko` | unused | only `amtp.ko` contains the text; nothing creates `/dev/tp` (Confirmed) |
| `FWIM/uvc.ko` | unused | named only in `camera.app`, which is Likely unreachable (Likely) |
| `FWIM/libmmmcr.so` | unused | named only in `camera.app` (Likely) |
| `FWIM/ave_avi.so`, `ve_xvid.so`, `ie_jpg.so` | unused | encoder plugins; only reachable loader is `libmmmcr.so` (camera) (Likely) |
| `FWIM/libmmmdc.so`, `libmmmdv.so` | unused | no file names them (Confirmed) |
| `FWIM/apWMALSL.so`, `apWMAPRO.so` | unused | the format detector only reports "WMA" (Likely) |
| `FWIM/font2.so` | unused | used only for a bitmap `DEFAULT_FONT`; the default is TrueType and no `%d.BIN` font ships (Likely) |
| `FWIM/key_ps.txt`, `key_gba.txt`, `key_sfc.txt`, `key_cp1.txt`, `key_nes.txt`, `key_md.txt`, `key_gb1.txt` | unused | read only when `emu_path_mode = 1`; it is 0, so only `key_all.txt` is read (Likely) |
| `FWIM/1234.txt` | unused | test key file; nothing names it (Confirmed) |
| `FWIM/lock_pic.bin` | unused | BREC's lock path needs `KEY_LOCK`, which no boot input produces (Confirmed, see [`ff_fw_keys.md`](ff_fw_keys.md)) |
| `FWIM/FTBL_874.$$$` | unused | **New.** `mullang.xml` asks for `FTBL874.$$$` (no underscore), so this file is never opened (Confirmed) |
| `FWIM/HDSFrame.hds` | unused (Likely) | 4 KB of zeros. Named by `init.exe` (DRM branch) and `setting.app` (hidden clear-DRM item). The Settings item is hidden, and the `init.exe` branch needs `libmdrm.so`, which isn't shipped |
| `FW_SPEC/config.spc` | leftover | PC configuration-editor data; `FW_SPEC` is only declared, never used by a script (Confirmed) |
| `FW_SPEC/FMTool.cfg` | leftover | PC file-replacement tool list; several paths it lists don't exist (Confirmed) |
| `GPIO_CONFIG/gpio_2279.xls`, `MFP_CONFIG/mfp_config_S227C_TV600.xls`, `MFP_H/.../mfp.h` | leftover | inputs to the tool's `GEN_MFP_GPIO_CFG()` step; its outputs (`KEY_*` bins) are already in the package (Confirmed) |

### Hidden disk: apps and their resources (32 files, plus 87 `.str`)

| Files | Status | Reason |
|---|---|---|
| `apps/camera/camera.app`, `camera.res`, `camera.sty`, `camera_<29 languages>.str` | unused | only started by the camera shortcut message, which is never sent (Likely, [`ff_fw_apps_media.md`](ff_fw_apps_media.md)) |
| `apps/camera/shutter_wavs/shutter1.wav`–`shutter3.wav` | unused | paths in `config.txt` read only by `camera.app` (Likely). 32-bit PCM, unlike the 16-bit key tones |
| `apps/camera/stickers/C_STIK1.png`–`C_STIK3.png` | unused | Sticker Photo menu hidden (`dsc_visible_stickerphoto = 0`) and camera unreachable (Confirmed) |
| `apps/radio/radio.app`, `radio.res`, `radio.sty`, `radio_<29 languages>.str` | unused | no tile or list starts it (Likely) |
| `apps/fmengine.app` | unused | started only by `radio.app` (Likely) |
| `apps/dict/dict.app`, `dict.res`, `dict.sty`, `dict_<29 languages>.str` | unused | only `Type=Dict` entries in the unused `launcher.ui1` start it (Confirmed) |
| `apps/calibrat/calibrat.app`, `calibrat.res`, `calibrat.sty` | unused | started only when calibration flags are set; they are not (Confirmed) |
| `apps/launcher/launcher_F15.app`, `launcher_flashgame.app`, `launcher_nor.app`, `launcher_RK.app`, `launcher_s480272.app`, `launcher_style_59.app` | unused | the launcher path is fixed to `launcher.app` (Confirmed). `launcher_flashgame.app` is a byte copy of it |
| `apps/anim_on/.../poweron_sidelong.gif`, `poweron_upright.gif`, `apps/anim_off/.../poweroff_sidelong.gif`, `poweroff_upright.gif` | unused | opened only in start mode 1; the shipped mode plays `.res` frames (Likely) |
| `apps/ebook/Resource.irf` | unused | text-to-speech data; the TTS menu is never made visible (Confirmed) |

### Hidden disk: `.desktop` menu entries (140 of 142 files)

`config.txt` sets `LCD_Applications` and `TV_Applications` to `"setting;"` and `GameApplications` to
`""`. So `launcher.app` opens only `apps/setting/setting.desktop`. `applib.so` separately opens
`apps/launcher/lang.desktop` for the language list. Every other `.desktop` file is unused (Confirmed).

| Folder | Files | Extra reason |
|---|---|---|
| `apps/<app>/` | `browser`, `calculat`, `calendar`, `ebook`, `flash`, `music`, `photo`, `recorder`, `tvoffset`, `video`, `watch` (11) | not in any app list |
| `apps/emulator/` | `emulator`, `emulator_in`, `game_ext`, `game_in`, `GBC`, `MD`, `NES`, `SFC` (8) | `emulator_in` is read only if `emulator` is listed **and** `/mnt/diska/res_diska/game` exists (neither) |
| `apps/camera/` | `camera`, `dv`, `pccam` (3) | not listed; app unreachable |
| `apps/camera___/` | `camera`, `dv`, `pccam` (3) | backup folder; byte copies; nothing names the folder |
| `apps/radio/`, `apps/dict/` | `radio`, `dict` (2) | not listed; apps unreachable |
| `apps/tvin/`, `apps/g-game/` | `tvin`, `g-game` (2) | not listed, and their programs are not in the firmware |
| `apps/launcher/` | `game1`–`game40` (40) | `GameApplications = ""`; target ROMs in `/mnt/diska/res_diska/launcher` are missing |
| `apps/launcher/` | `dict1`–`dict12`, `flash1`–`flash6` (18) | not listed; targets in `/mnt/diska/res` are missing |
| `apps/launcher/` | `3d_arcade`, `bg_change`, `dv`, `gba`, `pccam`, `tools`, `tools_norm`, `tools_record`, `tools_thema` (9) | not listed. The home-screen layout (`desktop.so`) has an app map with names like `gba` and `3d_arcade`, but only its hash fields are read |
| `apps/launcher/` | `lang_s400240`, `lang_s480272` (2) | byte copies of `lang.desktop`; only `lang.desktop` is opened |
| `apps/launcher.ui1/` | 42 entries | nothing names the folder |

### Deleted entry (1)

| Entry | Status | Reason |
|---|---|---|
| `apps/anim_on/s480272_style_1/anim_on.res` (deleted) | leftover | earlier power-on animation; overwritten by the live file (Confirmed) |

## Files the firmware asks for but does not have

Not rows in the TSV (they don't exist), listed for completeness.

| Missing file | Asked for by | Effect |
|---|---|---|
| `amtp.ko`, `libmdrm.so`, `decrypt.so`, `tunnel.ko`, `udc4uvc.ko` | see [`ff_fw_unused.md`](ff_fw_unused.md) | already documented |
| `aeAAC.so`, `id_ipp.so` | media engines | already documented |
| `adAWB.so` | `apAMR.so` names decoder `"AWB"` for `#!AMR-WB` files | AMR-WB files fail at decoder load (Confirmed, [`ff_fw_audio_plugins.md`](ff_fw_audio_plugins.md)) |
| `attfvc.ttf` | `fft.ko` (`/mnt/sdisk/attfvc.ttf`) | only `attfv1.ttf` ships; effect Unknown ([`ff_fw_syslibs.md`](ff_fw_syslibs.md)) |
| `FTBL874.$$$`, `FTBL_56.$$$` | `mullang.xml` | Thai code page missing under the asked name; `FTBL_56` absent |
| `Cert.bin` (FWIM) | upgrade script `PDCDEC` | `PDCDEC` is never called (Confirmed) |
| `games.desktop`, `tools.desktop` in `/apps` | `APM_ADD_DIR` table (`config.apm` list) | not on the hidden disk (Confirmed) |
| `res/flash`, `res/game`, `res/dict`, `res/music`, `res/ebook`, `res/pictures`, `res/video`, `res/launcher` | `HIDE_DISK_DEAL` table | source folders absent from the image (Confirmed) |
| `/mnt/diska/res_diska/*` (game folders, launcher ROMs) | `launcher.app`, `emulator.app`, tiles | already documented |
| `/mnt/diska/misc/keytone*.wav` | `TP_TONE` settings | `TP_TONE_ON = 0`, so never opened (Confirmed config) |
| `/mnt/diska/bgpic` | `config.txt` `LCD_APP_BG_ROOT`, `TV_APP_BG_ROOT` | folder absent from the hidden disk (Confirmed); reader not traced |
| `/mnt/sdisk/<n>.BIN` bitmap fonts | `font2.so` | none ship |
| `tvin.app`, `g-game.app` | their `.desktop` files, `commonui.so` (`tvin`) | already documented |

## Contradictions with other docs

| Item | Other doc says | This inventory found |
|---|---|---|
| `mfp.bin` (boot type 22) | [`ff_fw_boot.md`](ff_fw_boot.md): loader "not found yet" | **Used.** BREC `brec_boot_main` (0xC3082EF8) calls a helper at 0xC3081F34 that calls `brec_load_boot_file(22)` (0xC3081F50), runs it, then applies the `mfp_cfg.bin`/`gpio_cfg.bin` buffers (Confirmed) |
| `uview.ko` | [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md): nothing on the hidden disk loads it | True for the hidden disk, but the **kernel** `set_uview_mode` (0xC0001C18) loads it when the run mode is 1 or 2 (debug). So it is used in debug boots only (Confirmed) |
| `tvoffset.desktop` | [`ff_fw_unused.md`](ff_fw_unused.md) lists its "Stopwatch" label under "Oddities (used, but wrong or wasteful)" | The file is **never loaded** (not in any app list). The wrong label is real but never shown (Confirmed) |
| `tvin.desktop`, `g-game.desktop` | `ff_fw_unused.md`: menu entries for apps that aren't there | Also never loaded, so the broken entries never appear (Confirmed). Not a conflict, but the doc implies they show |
| App `.desktop` files in general | launcher docs describe them as menu entries | Only `setting.desktop` is read from the app lists, and it is an **empty template** (all keys blank) (Confirmed) |
| `camera___` | `ff_fw_unused.md`: "Backup folder" | Confirmed by the long name `camera_备份` ("camera backup") |

No file that `ff_fw_unused.md` calls unused was found to be used.

## New unused items for `ff_fw_unused.md`

| Item | Mark | Evidence |
|---|---|---|
| `oemo.bin` (1 KB) | Confirmed unused | no file, script or config names "oemo"; `oem.ko` builds the path `/mnt/sdisk/oem.bin` from 0x60 plus per-byte deltas (0xC9C003A0–0xC9C00494) |
| `FTBL_874.$$$` | Confirmed unused | the Thai entry in `mullang.xml` asks for `FTBL874.$$$`; nothing else names the file |
| Camera-only files: `uvc.ko`, `libmmmcr.so`, `ave_avi.so`, `ve_xvid.so`, `ie_jpg.so`, `shutter1-3.wav` | Likely unused | each is named only by `camera.app` or `libmmmcr.so`, and `camera.app` is Likely unreachable |
| `fmengine.app` (as its own line) | Likely unused | started only by `radio.app` |
| Deleted older `anim_on.res` on the hidden disk | Confirmed | FAT deleted entry; replaced at 15:39 on build day (see above) |
| `setting.desktop` | Confirmed odd | the only app-list menu entry is an empty template |
| All 140 other `.desktop` files | Confirmed unused | app lists are `"setting;"`; `GameApplications = ""` |
| `config.spc`, `FMTool.cfg` | Confirmed leftover | PC tool data, not read by the device or the upgrade script |
| `games.desktop`, `tools.desktop`, `res/*` | Confirmed missing | named in the `APM_ADD_DIR` and `HIDE_DISK_DEAL` tables, absent from the image |
| Hidden-disk boot sector | Confirmed odd | claims 2 GiB and an FSInfo/backup sector that are not there |

## Unused or odd

- 284 of 1,017 files (28%) are never used. Most are menu entries (140) and strings for unreachable apps (87).
- The hidden disk's app lists were cut down to `"setting;"`: the home screen comes from the layout, not from `.desktop` files.
- Six spare launcher builds and a 42-entry second menu ship unused.
- The boot animation was replaced hours after everything else.
- The PC tool package carries build inputs (Excel sheets, a C header) and an unused `Cert.bin` step.

## Not done yet

- What makes `vram.ko` report −1 and send `init.exe` down its DRM branch (that branch would touch `HDSFrame.hds`, but fails without `libmdrm.so`).
- `attfvc.ttf`, `/mnt/diska/bgpic`: the code paths that would open them were not traced.
- "Likely" camera/radio results depend on those apps being unreachable; a full search for other start paths (for example a key or message that starts `radio.app`) was not repeated here.
- The `desktop.so` app-map tile path was taken from earlier analysis, not re-traced.

## Sources

All findings come from the firmware files themselves and the repository docs linked above. No outside sources were used.
