# ff.fw: emulator cores, hand annotation

This page goes one level below [`ff_fw_emulators.md`](ff_fw_emulators.md) (which
names the upstream emulator in each core and the encrypted-game format) and
[`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md) (which covers
`emulator.app`, `libemu.so` and the MOD 0x08 slot). It covers the nine cores in
`FWIM`: `libf1.so`, `libg1.so`, `libgb1.so`, `libm1.so`, `libp1.so`, `libsfc.so`,
`libsg1.so`, `libsg2.so` and `libsg3.so`. For each one it gives the vendor wrapper,
the MOD 0x08 table, the control commands, ROM and BIOS loading, video, sound,
input, save states, settings, memory use, and anything odd.

How sure each statement is:
- **Confirmed:** read from code, strings, symbols or DWARF.
- **Likely:** most of the evidence fits.
- **Unknown:** written as such.

Labels: 166 symbol rows for the eight stripped cores are in
`sym_emucores.tsv` (to be merged into [`ff_fw_symbols.tsv`](ff_fw_symbols.tsv)).
`libgb1.so` has its own symbol table and DWARF, so it has no rows.

## How the cores are built

`libgb1.so` keeps its symbols and DWARF. Its wrapper layer is the template for
reading the other eight. **Confirmed** from its DWARF: it was built with GCC 3.4.4
(mipssde) in a folder named `alsp30/codec/game/gb1`. Besides gnuboy's own files it
has these vendor files: `gbcinterface.c`, `frame_ctrl.c`, `soundintf.c`,
`video_uc.c`, `check.c`, `gb1_link.c`, `link_general.c`, `oss.c`, `log.c`,
`memory.c`, `memcpy_cus.S`, `memset_cus.S`, and the game-decryption files.

Every core has the same parts. **Confirmed** for all nine, unless a row says
otherwise:

| Part | What it is |
|---|---|
| `.ctors` entry 1 | `*CoreInit`: `api_install(7, table)`. The core registers its API as soon as `dlopen` runs its constructors. Kernel index 7 is MOD 0x08. |
| `.ctors` entry 2 | `so_init`: returns 0 |
| `.dtors` | `*CoreExit` (`api_uninstall(7)`) and `so_exit` |
| `.dlsym` | two exports: `<X>_SO_VERSION` (a pointer to a version string) and `get_plugin_info` (returns a pointer to a `general_plugin_info` block) |
| API table | three function pointers (loop, enqueue key, control), then core data |
| Wrapper file | `gbcinterface.c`, `nes_interface.c`, `gbainterface.c`, `mdinterface.c`, `psxinterface.c`, `sfcinterface.c`, `sg1interface.c` (all three arcade cores use this name) |
| Sound | `dlopen("libsound.so")`, then `mmm_ao_open`/`mmm_ao_cmd`/`mmm_ao_data`/`mmm_ao_close` (MOD 0x15). The same `soundintf.c` code is in every core, with the same log text. |
| Decryption | a private copy of `GameCheckAndDecryptInit`/`GameDecrypt` (see [`ff_fw_emulators.md`](ff_fw_emulators.md#encrypted-games)) |

### MOD 0x08 table

| Core | Table | Slot 0 (loop) | Slot 1 (key) | Slot 2 (control) | Control jump table | Commands |
|---|---|---|---|---|---|---|
| `libf1.so` | `0x5141D178` | `0x514135F0` | `0x51413660` | `0x514136A8` | `0x5141BA48` | 23 |
| `libg1.so` | `0x514D7B40` | `0x5143B460` | `0x5143B4B0` | `0x5143B4F8` | `0x514D1AD0` | 23 |
| `libgb1.so` | `gbcapitbl` `0x5141559C` | `gbcCoreLoop` | `gbcEnqueueKey` | `gbc_control` | `0x51413250` | 23 |
| `libm1.so` | `0x514DF020` | `0x51400068` | `0x514002D0` | `0x51400338` | `0x514DC050` | 23 |
| `libp1.so` | `0x51485120` | `0x514349D0` | `0x51434ED0` | `0x51434FA8` | `0x51475010` | **24** |
| `libsfc.so` | `0x514B8FEC` | `0x51466348` | `0x51466378` | `0x514664F0` | `0x514B303C` | 23 |
| `libsg1.so` | `0x514A4020` | `0x514008B8` | `0x514008D8` | `0x51400940` | `0x5146DD24` | 23 |
| `libsg2.so` | `0x514B7024` | `0x51400968` | `0x514009B0` | `0x51400A18` | `0x51474250` | 23 |
| `libsg3.so` | `0x514AF020` | `0x514008B8` | `0x514008D8` | `0x51400940` | `0x51461960` | 23 |

**Confirmed:** in gnuboy, the 11 words after `gbcapitbl` are a separate array,
`support_key` (`0x514155A8`). They hold gnuboy key codes (`'d'`, `'s'`, `0x131`, Enter,
Space, `0x10D`…), not control-command numbers. This answers an open item in
[`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md#not-done-yet).

**Slot 0, the loop.** `libemu.so` calls it once per frame. It returns 0 normally.
**Confirmed** in gnuboy: it returns 7 after an invalid opcode (`bIsInvalidOpcode`).
**Unknown** how `libemu` reacts. It has a "break out" message in its game loop,
but the path from the return value to it wasn't traced.

**Slot 1, keys.** The argument is a button array: 22 bytes for player 1, then 22
for player 2. **Confirmed** in every core except `libg1`, which copies 11 bytes.
`libp1` also copies two 4-byte analog blocks at +44 and +48 when command 19 turns
them on. `libg1`, `libp1`, `libsfc` and the arcade cores have a "raw" mode (command
18), in which the first word is taken as a ready-made key mask.

### Control commands (slot 2)

The command numbers are the ones `libemu.so` sends; the "engine" column is where it
sends them. Engine call sites are **Confirmed** from the constants loaded before
each call. Core meanings are **Confirmed** from gnuboy's symbols and the wrapper
log strings, and **Likely** where marked.

| Cmd | Argument | Engine (`libemu.so`) | Meaning in the cores |
|---|---|---|---|
| 0 | none | `emu_open_rom`, after installing the core | init: `Emu_Init`. Arcade cores do the `oem.ko` ID check here. `libm1`: no-op. |
| 1 | none | before `emuOnReset` | reset |
| 2 | ROM path | `emu_open_rom` (all cores but arcade) | load ROM (`gbcLoadRom`, `nesLoadRom`, `gbaLoadRom`, `mdLoadRom`, `psxLoadRom`, `sfcLoadRom`, `sg1LoadRom`) |
| 3 | none | before uninstalling the core | exit: free ROM, close sound, `dlclose` the `libemub*` buffers |
| 4 | ROM path | after 2; for arcade cores instead of 2 | arcade: find and load the set. `libg1`: `GetRomStatus`, returns 0. Others: no-op. |
| 5 | `{slot}` | save command | save state to slot |
| 6 | `{slot}` | `emuOnPlay` | load state from slot |
| 7 | `{on}` | `emu_set_sound`; a mute hotkey in the game loop | sound on/off. `libm1`: no-op. |
| 8 | `{out}` | **never sent** | read the sound on/off flag. `libsfc` and `libp1` print "psxGetAudioEnable" here. |
| 9 | none | game loop, entering the menu | `libsfc`: clears its paused flag (`0x514C03C0`). Others: no-op. |
| 10 | none | game loop, after the `/dev/fb` ioctls on leaving | pause sound |
| 11 | none | before reset and exit | stop sound (`gbaSoundStop`, `psxSoundStop`; most only print). `libsfc` sets its paused flag. |
| 12 | none | continue | resume sound (`g1SoundPlay`, `psxSoundPlay`). `libsfc` also reads `game.txt` again. |
| 13 | `{w,h,fmt}` out | `output_commit_buf` | frame size and pixel format |
| 14 | `{buffer}` | before each frame | where to draw the next frame (`bFrameBuffer` in gnuboy) |
| 15 | `{w,h}` | after load | the screen size from `libemu`. Stored by `libg1`, `libp1`, `libsfc` and the arcade cores; no-op in gnuboy, `libf1`, `libm1`. |
| 16 | `{mode}` | `emu_set_disp_mode` | display mode (`screen_mode` in gnuboy) |
| 17 | none, returns flag | game loop | "a new frame was drawn" (`redraw_flag` in gnuboy). Arcade cores also set a flag in their video code. |
| 18 | `{on}` | **never sent** | raw key mode (`libg1`, `libp1`, `libsfc`, arcade) |
| 19 | `{byte, word}` | **never sent** | `libp1` only: analog sticks on for pad 1 and pad 2 (**Likely**) |
| 20 | none, returns flag | game loop, then `input_shock` | rumble request. Only `libp1` returns something (its pad-shock flag); the others return 0. |
| 21 | `{out}` | game loop, only for `libp1` | `libp1` writes the pointer `0x51495114`. **Unknown** what it points to and what `libemu` does with it. |
| 22 | `{mode, key[64], len}` | before load (`0x508001F8`) | key file: mode (1 or 2) into `P1_key_code_mode`, 64 bytes into `P1_key_code`, length into `P1_key_file_len` (gnuboy names) |
| 23 | disc path | `emu_changecd` | `libp1` only: change disc. The others have 23-entry tables, so they ignore it. |

**Confirmed:** commands 8, 18 and 19 are never sent by `libemu.so`. So the
raw-key and analog paths in the cores are dead.

### How a game starts (engine side)

Read from `emu_open_rom` (`0x50801958`). **Confirmed.**
1. The extension picks a core number: `nes` 0, `gb`/`gbc` 1, `sfc`/`smc` 3,
   `smd`/`mdx`/`bin2` 4, `img`/`iso`/`mdf` 5, `gba` 6, `zip`/`fba` 7. For `.bin`,
   `check_m1_rom` decides between 4 and 5. Number 2 is unused.
2. Cores 5 (PlayStation) and 7 (arcade) need `get_oem_feature` from `oem.ko` to say
   yes: feature `0x1000` for PlayStation, `0x1002` for arcade. If it says no, the
   engine prints "chip id error." and stops.
3. Core 5 also needs more than 32 MB of SDRAM (`get_sdram_cap`); otherwise it
   prints "no support p1".
4. The engine sends 0, then 22 (key file), then 2 (path), 4, and 15 (screen
   size). For arcade it sends 22 and 4 only.
5. If an arcade load (command 4) fails, the engine finds `"sg"` in the core's
   library name, adds 1 to the byte two places after it (the digit), and installs
   that core. It tries up to 4 more times, and stops early if a core won't
   install. So a set that `libsg1` refuses goes to `libsg2`, then `libsg3`.
   **Confirmed** (`0x50801AB8`–`0x50801B0C`).

**Confirmed:** `check_m1_rom` also reads encrypted files. If the file ends in the
game-encryption trailer, it uses the trailer's `Game_Format` byte: 5 means Mega
Drive, anything else means PlayStation. Otherwise it looks for `SEGA` at 0x100.

### Video

**Confirmed:** no core draws to the 800x480 screen itself. Each core draws one
frame at its own size into the buffer from command 14. It reports the size and a
format code through command 13. `libemu.so` keeps 5 such buffers in rotation and
passes the current one to `/dev/fb` with ioctls `0x5012` (size and format) and
`0x4667` (show). **Likely:** the display hardware scales it to the panel.

| Core | Frame size (command 13) | Format code |
|---|---|---|
| gnuboy | 160x144 | 1 |
| `libf1` | 256x240 | 1 |
| `libg1` | from variables (**Likely** 240x160) | 1 |
| `libm1` | from variables (224 or 240 lines, see [`ff_fw_emulators.md`](ff_fw_emulators.md#libm1so-mega-drive)) | 1 |
| `libsfc` | 256x224, set in `Emu_Init` | 1 |
| `libp1` | from the GPU code | 1, or **8** when a flag at `0x514B6A20` is set |
| `libsg1` (CPS1) | 384x224 | 1 |
| `libsg2` (MVS) | 320x224 (visible area x 16–335, y 16–239) | 1 |
| `libsg3` (CPS2) | 384x224 | 1 |

**Likely:** 1 is 16-bit colour, and 8 is the 24-bit mode that PlayStation videos
use. The meaning of the codes is in the `/dev/fb` driver, which isn't checked here.

### Sound

**Confirmed** from the `mmm_ao_cmd` set-up after `mmm_ao_open`. The command
`0x4D414F01` sets rate and channels, and `0x4F32`/`0x4F33` set buffer size and count.

| Core | Rate | Notes |
|---|---|---|
| gnuboy, `libf1`, `libg1`, `libm1`, `libsfc` | 44100 Hz stereo | |
| `libp1` | 44100 or 22050 Hz | 22050 for a list of game IDs ("SPU fix to 22050Hz") |
| `libsg1` | 24000 or 44100 Hz | `punisher` (QSound) gets a special case through a name check on `"punish"` |
| `libsg2` | 22050 Hz stereo | |
| `libsg3` | 24000 Hz stereo | |

### Frame pacing and frame skip

| Core | How it paces | Mark |
|---|---|---|
| gnuboy | vendor `frame_ctrl.c` (`frame_ctrl`), called from `gbcCoreLoop` | **Confirmed** |
| `libg1` | `get_ab_timer`; skips a frame when `1000·n < 57·elapsed`, at most 6 in a row | **Confirmed** code. **Likely** 57 frames per second, if the timer counts milliseconds. |
| `libsfc` | the same code with 50 instead of 57; at most 6 in a row | **Confirmed** code. **Likely** 50 frames per second. |
| `libsfc` settings | `/mnt/diska/game.txt`: `str_speedlmt`, `str_autoskip`, `str_skiplevel`, `str_framerate`. Read in `Emu_Init` and again on every resume (command 12). | **Confirmed** |
| `libf1` | if a frame returns 0 in under 10 ms, `usleep(5000)` | **Confirmed** |
| `libm1` | a call at the start of each loop that returns the frame-drawn flag | **Likely** |
| `libp1` | `/mnt/card/psxcfg.txt` with `cdRomId`, `CYCLEMULT` and `PLAYSKIPFRAMES`; built-in lists of game IDs that need GPU or timing fixes | **Confirmed** |
| arcade | NJEMU `.ini` keys: `AutoFrameSkip`, `FrameSkipLevel`, `60FPSLimit`, `VideoSync`, `ShowFPS` | **Confirmed** strings |

`/mnt/diska/game.txt` and `/mnt/card/psxcfg.txt` aren't in the firmware. Without
them the defaults apply. **Likely**.

### Game decryption

The format is in [`ff_fw_emulators.md`](ff_fw_emulators.md#encrypted-games). New
points:
- **Confirmed:** the 128-byte header is a **trailer**. The cores `fseek` to
  `length − 128` and read it there (`libgb1` `rom_load`, `libg1`, and `libemu`'s
  `check_m1_rom`). **Likely** the same in the other cores, which share the code.
- **Confirmed** in `libg1`: only the first `Encrypt_Length` bytes of the game are
  encrypted, and that length is capped at 8192 ("HeaderLen is too large" sets it
  to 8192). The rest of the file is plain.
- **Confirmed:** the cores accept `File_Version_No` `0xA1`, `0xD6` and `0xD7` with a
  key file. With key mode 2 ("one file per system") any other version is refused
  ("key file confing not support this file").
- **Confirmed, `libg1` only:** for version **`0x78`** the core loads
  `/mnt/sdisk/oem.ko` and calls `get_oem_feature(0x301)`, which returns 16 bytes.
  **But the check code ignores them:** running `libg1`'s own function in an emulator
  shows a `0x78` game loads with the trailer's key alone. So games are **not** locked
  to one device. (An earlier version of this page said they were.) Only `libmmmfp.so`'s
  copy has a real `0x78` check, against a list of allowed device codes, and its callers
  Likely never reach it. See [`ff_fw_emulators.md`](ff_fw_emulators.md#tested-against-the-firmware).
- **Confirmed:** `libp1` and the arcade cores have exactly the same decryption code as
  `libgb1` (call targets and address constants masked), and give the same results in the
  emulator test.

### Save states

**Confirmed:** each core writes its own state file next to the ROM. The app's
`<n>.prg` file (see [`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md#save-slots))
is separate.

| Core | File | Header |
|---|---|---|
| gnuboy | `<rom base><n>.gsv`. Battery RAM is written at the same time to a second file whose name also has the slot digit patched in (**Likely**). | gnuboy's own |
| `libf1` | `<rom base><n>.fsv` | FakeNES `FNSS`, then the ROM's trainer, PRG and CHR CRC32s |
| `libg1` | `<rom base><n>.svg` | "ACTIONS GSVHeader!" and "ACTIONS CHECKSAVENAME" |
| `libm1` | `<rom base><n>.msv` (**Likely**, from the `0.msv` name the loader builds) | |
| `libp1` | `<rom base><n>.psv` | "STv3 PCSX v", then "ACTIONS CHECKSAVENAME" (32 bytes), then the disc ID |
| `libsfc` | `<rom base><n>.sfv` | Snes9x `#!snes9x` (already noted) |
| arcade | `%s%s.sv%d` (NJEMU `common/state.c`) | `CP1STATE` in `libsg1` |

`libg1` and `libp1` both have a "remove save file error" message. **Likely** they delete a state file that failed to write.

**Cheats:** **Confirmed:** no core has a cheat engine. The only "cheat" string is a
DIP-switch name, "Infinite Lives (Cheat)", in `libsg1`'s set data.

### Memory

**Confirmed** from the addresses the code uses:
- `libg1` opens `libemub1.so` and uses its 4 MB `.bss` (`0x51801018`–`0x51BF4818`)
  for gpSP's big arrays. Most of its references (over 600) point into
  `0x51BA0000`–`0x51BBFFFF`. **Likely** these are gpSP's translation caches and
  game-pak pages.
- `libp1` opens `libemub1`, `2` and `3`. It uses `libemub2` from `0x51C01020`
  (exactly 2 MB to `0x51E01020`, **Likely** PlayStation RAM) plus three blocks at
  `0x51E01020`, `0x51E11020` and `0x51E21020`. It uses `libemub3` from
  `0x52001020` (2 MB) and `0x52201020`. **No direct reference to `libemub1`'s range
  was found**. It may be reached through a pointer, or it may be unused (**Unknown**).
- The other cores use only their own `.bss`: 0.35 MB (`libf1`) to 1.4 MB
  (`libm1`). `libm1` allocates the whole ROM with `sys_mem_allocate`.

### BIOS and other files

| File | Core | Status |
|---|---|---|
| `/mnt/sdisk/g1_bios.dat` (16 KB) | `libg1` | **ships** in `FWIM`. Its MD5 `a860e8c0…e4f6` is the official GBA BIOS. The core checks its length ("bios length is error"). |
| `/mnt/sdisk/SCPH1001.BIN` (512 KB) | `libp1` | **ships**. MD5 `924e392e…dccf` is a known SCPH-1001 (v2.2) PlayStation BIOS. |
| `/mnt/sdisk/%s.dat` with `mv1_bios` | `libsg2` | **ships** as `mv1_bios.dat`, a zip of 23 Neo Geo BIOS files: system ROMs (`sp-s2.sp1`, `sp-s.sp1`, `sp-e.sp1`, `sp-j1.rom`, `sp-j2.rom`, `asia-s3.rom`, `vs-bios.rom`, `usa_2slt.bin`, `aes-bios.bin`, `neo-po.bin`, `neodebug.rom`), nine Universe BIOS versions (`uni-bios.10` to `.23`), and `sfix.sfx`, `000-lo.lo`, `sm1.sm1` |
| `/mnt/card/psxcfg.txt`, `/mnt/card/memcards/Mcd001.mcr`, `Mcd002.mcr` | `libp1` | not shipped |
| `/mnt/diska/sg_list/sg1_list.txt` (`sg2`, `sg3`) | arcade | not shipped (already noted) |
| `%sconfig/%s.ini` (`cps1psp.ini`, `mvspsp.ini`, `cps2psp.ini`) | arcade | NJEMU settings |
| `/mnt/disk0/{bios,ram,rom}_cache.bin` | `libg1` | already noted |
| `/mnt/diska/game.txt` | `libsfc` | not shipped |

**Confirmed:** the firmware itself ships copyrighted console BIOS images
(GBA, PlayStation and Neo Geo).

## Core by core

### `libgb1.so`: Game Boy / Color (gnuboy)

Symbols and DWARF exist, so this is short. **Confirmed.**
- `gbcLoadRom` → `loader_init` → `rom_load`. That reads the trailer, reads the
  ROM-size byte at `0x148`, decrypts, then `emu_reset`.
- `Emu_Init` runs the `defaultconfig` key bindings through gnuboy's `rc_command`
  ("bind up +up", "bind d +a", "bind s +b", "bind enter +start", "bind space
  +select"…), then `vid_init` and `pcm_init`.
- `main` (`0x51407A68`) is a debug leftover. It loads `/mnt/disk0/SuperMario.gbc`
  as a test. Nothing calls it.
- `check_mem_state` (`check.c`) prints the free memory ("sdram cap: %d MB, max
  available space"). It's a debug helper.
- Version string `R1.00`.

### `libf1.so`: NES (FakeNES, vendor `nes_interface.c`)

**Confirmed now, not just Likely:** the core is FakeNES. Its strings match FakeNES
source: `machine_init`'s "mmc_init() failed (unsupported mapper?)", "Failed to
initialize the CPU/PPU/APU core", the `FN2A03` CPU-core name in "[FN2A03]
Unrecognized instruction", "Using memory mapper #%u (%s) (%d PRG, %d CHR).",
"***Possible code fault***", "Runtime assertion error", the `FNSS` save-state tag,
the 'DiskDude!' header check and `trainer_crc32` in the ROM struct.

**Version clue (Likely):** it's an older, C-only FakeNES. The messages start with
"PANIC:", and there's no rewinder. Current FakeNES source prints the same text
through `WARN()`, adds "Failed to initialize the rewinder", and has the VRC6
mapper in C++.

Wrapper (`nes_interface.c`). Its log lines are `"%s--%s--%d"` with `__func__`,
the same style as `libm1` and the arcade cores. **Confirmed**:

| Cmd | Handler |
|---|---|
| 0 | `Emu_Init` → `0x5140AE60` (input and video init, "PANIC: Failed to initialize input interface!") |
| 1 | `0x5140AE28` reset |
| 2 | `nesLoadRom` → `load_rom` (`0x51416EC0`, file `rom.c`) into `global_rom`, then `machine_init` (`0x5140AD08`) |
| 3 | `Emu_Exit`: frees buffers, `0x5140AEE0` |
| 5, 6 | `nesSaveState` / `nesLoadState` (`0x51417618` / `0x51417A50`) |
| 7, 8, 10, 12 | sound mute, query, pause, resume |
| 13 | 256x240, format 1 |
| 14, 16, 17, 22 | frame buffer, display mode, frame flag, key file |

The mapper table names `MMC1`–`MMC5` (`MMC5 + ExSound`), `Konami VRC6 + ExSound`,
`Konami VRC6V + ExSound`, `Sunsoft mapper #4`, `NINA-001`, `Color Dreams`,
`FFE F3xxx`, `BANDAI`, `GNROM`, `AOROM`, `CNROM` and `UNROM`, plus "No mapper".
**Confirmed** strings. No Famicom Disk System strings were found (**Likely** no FDS
support).

### `libg1.so`: Game Boy Advance (gpSP, vendor `gbainterface.c`)

The wrapper's log lines give the function name, then the file and line
(`"gbaLoadRom %s %d"`). **Confirmed:**

| Cmd | Function | What it does |
|---|---|---|
| 0 | `Emu_Init` `0x5143ABA0` | `dlopen("libemub1.so")` ("To : dlopen libemubuf.so") |
| 1 | reset `0x5143AB10` | calls `0x5143C498` |
| 2 | `gbaLoadRom` `0x5143AE70` | `gba_emulater_init`, starts a worker thread (`0x51470540`), `load_gamepak` (`0x5143FEA0`, gpSP's "Failed to load gamepak %s, exiting."), `init_cpu`, `init_memory` |
| 3 | exit `0x5143AF90` | `gbaFreeRom` (waits 60 ms), then `dlclose` of `libemub1.so` |
| 4 | `GetRomStatus` | prints, returns 0 |
| 5, 6 | `SaveState` / `LoadState` | `<rom base><n>.svg` |
| 7, 8 | sound on/off, query | |
| 10, 11, 12 | `g1SoundPause`, `gbaSoundStop` (print only), `g1SoundPlay` | |
| 13–18, 22 | variables | frame size, frame buffer, screen size, display mode, frame flag, raw keys, key file |

Input (`0x5143B310`). **Confirmed:** button bytes 0, 1, 4, 3, 6, 5, 7, 8, 10, 9
become GBA A, B, Select, Start, Right, Left, Up, Down, R, L (`KEYINPUT` bits 0–9).
If both Left and Right are pressed, Right is dropped; if both Up and Down, Down is
dropped. The inverted mask goes to the emulated `KEYINPUT` register at
`0x51511EC8`. Byte 2 is ignored. When the mask changes it calls `0x5143CFB8`
(**Likely** gpSP's keypad-interrupt check).

**Likely:** gpSP is used with its MIPS dynamic recompiler (`cpu_threaded.c` is in the
strings; the hot code writes into `libemub1`). The run loop at `0x514BCFE4` has no
`.pdr` entry, which fits an assembly stub.

Unused: `g1SetVideoMode` and `g1GetVideoMode` exist but nothing calls them. The
Windows-style debug paths `c:\5002ram_cache.bin`, `c:\5002rom_cache.bin` and
`c:\5002bios_cache.bin` sit beside the real `/mnt/disk0/*_cache.bin` names.
**Confirmed.**

### `libm1.so`: Mega Drive (vendor emulator, `mdinterface.c`)

Wrapper. **Confirmed** from its `__func__` strings:

| Cmd | Handler |
|---|---|
| 0, 4 | no-op |
| 1 | `mdReset` → `0x51403C50` |
| 2 | `mdLoadRom`: `SysInit` (sound; "fail to init sound"), `md_mem_init` (allocates the whole ROM with `sys_mem_allocate`, "Rom_data malloc failed"), load and decrypt (`0x514D9660`), reset, `md_sound_enable` |
| 3 | `Emu_Exit` → `mdFreeRom` |
| 5, 6 | `mdSaveState` / `mdLoadState`: patch the slot digit into `gen_leafname` (`0x5156C950`) |
| 7, 8 | **no-op**: Mega Drive sound can't be turned off from the menu |
| 10, 12 | pause / resume sound |
| 13 | `{w, h, 1}` from `0x514F0B68`/`0x514F0B64` |
| 14, 16, 17, 22 | frame buffer, display mode, frame flag, key file |

Input (`0x51400068`). **Confirmed:** the loop turns button bytes 0, 1, 2, 3, 5, 6, 7,
8, 11, 12, 13 into an active-low pad word at `0x514F0BD8`. A pressed button
clears its bit: `0x1000`, `0x10`, `0x20`, `0x2000`, `0x4`, `0x8`, `0x1`, `0x2`,
`0x40000`, `0x20000`, `0x10000`. **Likely** these are the 6-button pad's
buttons and directions. Player 2 bytes are copied by slot 1 but not read here
(**Unknown** whether the second pad works).

### `libp1.so`: PlayStation (PCSX-df era core, vendor `psxinterface.c`)

**Version clue, Confirmed:** the save-state header is `"STv3 PCSX v"`. That's the
header in PCSX-df (`pcsx-df` 1.816 in Debian, `libpcsxcore/misc.c`).
PCSX-Reloaded and PCSX-ReARMed write `"STv4 …"`. The `libpcsxcore/` file names
match PCSX-df too. So this core comes from PCSX-df (about 2008), not ReARMed. The
sound is P.E.Op.S. DSound V1.9 (already noted).

Changes the vendor made to PCSX. **Confirmed:**
- `SaveState` writes to a plain file, not gzip. In place of PCSX-df's 128x96
  screenshot it writes a 32-byte "ACTIONS CHECKSAVENAME" field, then the 10-byte
  disc ID.
- The default config (`0x51400020`) still names Windows plugins:
  `gpuPeopsSoft.dll`, `spuPeopsSound.dll`, `cdrPeops.dll`, `padSeguDIKey.dll`.
  Plugins are linked in. `OpenPlugins` (`0x51400980`) and `SysReset`
  (`0x51434620`) are 8-byte stubs that return 0, so their error messages can't
  appear (**Likely**).
- There's a MIPS recompiler ("recHLE", "recUNK", "no tmp regs can be allocted",
  "noRecognizedPcProcess"). **Unknown** where it comes from.
- Built-in per-game fixes, keyed by disc ID: GPU frame-skip fixes, CPU-cycle fixes
  and SPU-at-22050-Hz lists. There are 291 disc-ID strings, such as `SLPS00566`
  and `SCUS94194`; some IDs appear in more than one list.
- Compressed disc images, `zipfs.c` (`zipfs_init` `0x5146C770`). A file can end
  with a 76-byte trailer whose magic is `0x414C4747` ("GGLA" in file byte order)
  and whose `al_id` and `al_version` must be 0. Then come an offset table and
  compressed blocks. Each block is unpacked by the kernel function
  `act_uncompress1`, found with `kernel_sym`. The CRC check prints "zip header or
  offset talbe has been modify!!!". So PlayStation games can ship in a vendor
  block-compressed format.
- `cdriso.c` still parses CUE sheets (`FILE`, `MODE2/2352`, `INDEX 1=`), but the
  app never passes `.cue` files (**Likely** unreachable).

Wrapper. **Confirmed:**

| Cmd | Handler |
|---|---|
| 0 | `Emu_Init` `0x514347E8`: `get_oem_feature(0x1000)` must say yes (`0x514346E8`); `get_ic_type` (`0x51434780`): IC type 19 clears the flag at `0x51485114`, any other sets it, and the flag picks one of two GPU update paths; `dlopen` of `libemub1`–`3`; defaults; plugin load |
| 1 | `0x514382F0` reset ("psxMemReset error") |
| 2 | `psxLoadRom`: path to the CD plugin, `OpenPlugins`, `SysReset`, `CheckCdrom` (`0x51428638`), `LoadCdrom` (`0x51427B98`) |
| 3 | exit: frees buffers, `dlclose` of all three `libemub` |
| 5, 6 | `.psv` state through `SaveState` (`0x51429B28`) / `LoadState` (`0x51429E38`) |
| 7, 8, 10, 11, 12 | sound, as in the table above |
| 13 | frame size from the GPU, format 1 or 8 |
| 17 | frame flag (a halfword at `0x5148DB32`) |
| 19 | analog on/off (never sent) |
| 20 | rumble flag for `input_shock` |
| 21 | returns the pointer `0x51495114` |
| 23 | change disc (`0x51438018`: "flash cache reset", "CDRomFix Failed!") |

`psxSetVideoMode` / `psxGetVideoMode` exist but aren't in the table (dead).
`SNAP/PEOPSSOFT%03d.bmp` (GPU screenshots), "Error initializing NetPlay plugin" and
`sstates/%.32s-%.9s.%3.3d` are upstream strings with no use on this device
(**Likely**).

### `libsfc.so`: Super NES (Snes9x via Snes9xTYL, vendor `sfcinterface.c`)

**Version clue, Likely:** the wrapper comes from the PSP port **Snes9xTYL**. Its
helper file is named `psp.c` in the log strings. The function names
`init_snes_rom` ("init_snes_rom() failed") and `InitSoundThread` match functions in
Snes9xTYL's `psp/psp.cpp`. Snes9xTYL also has the `#!snes9x` snapshot magic.
The exact Snes9x base version is still **Unknown**.

Wrapper. **Confirmed:**

| Cmd | Handler |
|---|---|
| 0 | `Emu_Init` `0x51465C60`: reads `game.txt`, inits, sets 256x224 ("Let's finish initializing the SFC emulator!!!") |
| 1 | `sfcReset` → `S9xReset` (`0x51402718`, "s9xReset()") |
| 2 | `sfcLoadRom`: sound open (`0x51467D68`), then `init_snes_rom` |
| 3 | `sfcCoreExit`: waits 60 ms, frees, closes sound |
| 4 | no-op (an 8-byte stub) |
| 5, 6 | `.sfv` states |
| 7 | sound mute flag |
| 8 | prints "psxGetAudioEnable": the wrapper was copied from `psxinterface.c` |
| 9 / 11 | clear / set the paused flag at `0x514C03C0` |
| 10 | pause sound and set the paused flag |
| 12 | read `game.txt` again, then resume sound |
| 15 | stores the screen size |

Dead: `0x5142E908` reads `/mnt/disk0/game.cfg` (`[SF1Config]`, `SpeedLimit`,
`AutoFrameSkip`, `FrameSkipLevel`), but nothing calls it. **Confirmed** (no call and
no pointer to it). Only `/mnt/diska/game.txt` is read.

### `libsg1.so`, `libsg2.so`, `libsg3.so`: arcade (NJEMU, vendor `sg1interface.c`)

All three use one wrapper file. Its strings name `sg1interface.c`, `Emu_Init` and
`sg1LoadRom` even in `libsg2` and `libsg3`. **Confirmed.**

| Cmd | Handler |
|---|---|
| 0 | `Emu_Init`: `get_oem_feature(0x1002)` must return 1 ("check ID failed.") |
| 1 | reset (`cps1_reset` and its equivalents) |
| 2 | `sg1LoadRom`: sets the frame size, splits the path (`0x51400760`), loads settings, then `memory_init`, `sound_init`, `input_init`, `cps1_init` (names for `libsg1`) |
| 3 | exit: sound off, video exit, `cps1_exit`, free memory |
| 4 | load: splits the path, reads `sg_list/sgN_list.txt` (`0x51456320`) and finds the set (`0x51456510`) |
| 5, 6 | `state_save` / `state_load` (`common/state.c`, `%s%s.sv%d`) |
| 7, 8, 10, 12 | sound |
| 13–18, 22 | variables, as in the table above |

**Confirmed:** the arcade cores read a vendor `.fba` container (`common/loadfba.c`:
"open fba %s failed!", "fba_read failed.") as well as `%sroms/%s.zip`. `libsg2` also uses NJEMU's `<set>_cache/` folders
(`crom`, `cache_info`). The `.fba` layout isn't decoded here.

Debug leftovers. **Confirmed** strings in all three: `/mnt/disk0/fp_log_m68k.dat`,
`fp_log_z80.dat`, `sound.dat`, `video.dat`, `gpu.dat`, `data.dat` and
`log_printf.dat`. **Unknown** whether any code path still writes them.

## Unused or odd

| Item | What | Mark |
|---|---|---|
| Commands 8, 18, 19 | Every core handles them (sound query, raw keys, PlayStation analog), but `libemu.so` never sends them | **Confirmed** |
| `libsg2`/`libsg3` version export | Both export `SG1_SO_VERSION` and log as `sg1interface.c`/`sg1LoadRom`. A lookup of `SG2_SO_VERSION` or `SG3_SO_VERSION` would fail. That fits the app doing no version check for these two (see the frontend page). | **Confirmed** export, effect **Likely** |
| Version strings | `R1.00` (`libf1`, `libgb1`), `R1.01` (`libg1`, `libm1`), `R1.02` (`libsfc`), `R1.03` (arcade), `R1.06` (`libp1`). The app compares them with `strrchr` and `atoi`, so **Likely** only the part after the last dot counts. | **Confirmed** strings |
| GBA `0x78` device check | `libg1` fetches 16 bytes from `oem.ko` feature `0x301` for file version `0x78`, then ignores them, so nothing is device-locked | **Confirmed** by emulation |
| PlayStation and arcade gating | They only run if `oem.ko` says yes (features `0x1000`, `0x1002`). The check is in both `libemu` and the core. | **Confirmed** |
| `libp1` IC check | `get_ic_type` other than 19 switches the GPU path | **Confirmed** code; reason **Unknown** |
| `libp1` "GGLA" images | vendor compressed disc format, unpacked by the kernel's `act_uncompress1` | **Confirmed** |
| `libp1` Windows plugin names | `*.dll` names left in the default config | **Confirmed** |
| `libp1` `libemub1` | loaded, but no direct use found | **Unknown** |
| `libsfc` `game.cfg` reader | never called | **Confirmed** |
| `libsfc` "psxGetAudioEnable" | copy-paste from the PlayStation wrapper | **Confirmed** |
| `libg1` video-mode functions | `g1SetVideoMode`/`g1GetVideoMode`, no caller | **Confirmed** |
| `libg1` `c:\5002*_cache.bin` | Windows debug paths | **Confirmed** |
| gnuboy `main` | hard-coded `/mnt/disk0/SuperMario.gbc` test entry point | **Confirmed** |
| `libm1` sound on/off | commands 7 and 8 are no-ops | **Confirmed** |
| Arcade `fp_log_*.dat` paths | debug dump files on `/mnt/disk0` | **Confirmed** strings |
| BIOS images | the GBA, PlayStation and Neo Geo BIOSes ship in the firmware | **Confirmed** by hash and file list |
| No cheats | no core has a cheat engine | **Confirmed** (no cheat code or strings) |

## Not done yet

- Exact meaning of the frame format codes 1 and 8 (needs the `/dev/fb` driver).
- `libm1`'s pad bit layout against the real 3- and 6-button pad, and whether
  player 2 works.
- Key handling in `libp1` and the arcade cores (no version string), and the
  `Encrypt_Length` cap outside `libg1`.
- The `.fba` container and the "GGLA" block format in detail (block size, CRC).
- Where `libp1`'s recompiler comes from.
- Function-by-function matching of the large upstream parts (gpSP, Snes9x,
  PCSX-df, NJEMU, FakeNES). Only anchor functions are named here.
- What `libemu` does with `libp1`'s command-21 pointer.
- Whether `libp1` uses `libemub1.so` at all.

## Sources

- FakeNES source (`Machine.c`, `Mapper.c`, `ROM.c`, `Save.h`, `Debug.h`): <https://github.com/d4ddi0/fakenes>
- FakeNES release history: <https://www.zophar.net/news-archive/fakenes-v0.3.0-5811.html>
- Snes9xTYL source (`psp/psp.cpp` with `init_snes_rom` and `InitSoundThread`; `snapshot.h`): <https://github.com/173210/snes9xTYL>
- PCSX-df 1.816 `libpcsxcore/misc.c` ("STv3 PCSX v", `SaveState` layout): <https://sources.debian.org/src/pcsx-df/1:1.816-1/libpcsxcore/misc.c/>
- PCSX-Reloaded `misc.c` ("STv4 PCSXR"): <https://sources.debian.org/src/pcsxr/1.9.94-2/libpcsxcore/misc.c/>
- PCSX-ReARMed `misc.c` ("STv4 PCSXra"): <https://github.com/notaz/pcsx_rearmed/blob/master/libpcsxcore/misc.c>
- BIOS hashes (GBA `a860e8c0…`, SCPH-1001 `924e392e…`): <https://github-wiki-see.page/m/superjamie/lazyweb/wiki/RetroPie-BIOS-Files>, <https://github.com/Gericom/gba_bios>
- gpSP: <https://github.com/notaz/gpsp>
- NJEMU: <https://github.com/phoe-nix/NJEMU>
