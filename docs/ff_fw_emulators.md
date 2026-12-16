# ff.fw: emulator cores

Every core is an ELF shared library linked at `0x51400000`, so only one can be loaded
at a time. `emulator.app` loads it with `dlopen` and it registers its API in syscall
slot `0x08`, which the media engines (`libmmm*.so`) also use. `libemu.so`
(`0x50800000`) is the shared front end that all cores use. Its source folder is
`mmm_emu/simcommon`. It handles input and output devices, a command FIFO at
`/tmp/emulator/.emulator_fifo` and `installEmuCore`. Both are described in
[`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md).

## Cores

How sure each line is:
- **Confirmed:** the strings or symbols match the named project's source code.
- **Likely:** most of the evidence fits.

| File | System | Based on | Evidence | Upstream licence |
|---|---|---|---|---|
| `libsfc.so` (834 KB) | Super NES / Super Famicom | **Snes9x** (1.43-era port). Confirmed | Save-state magic `#!snes9x` (from `snapshot.h` in 1.43-era ports such as snes9x2002), `SNES-SPC700 Sound File Data v0.30` | Snes9x licence: **non-commercial**; no commercial rights are given |
| `libp1.so` (596 KB) | PlayStation | **PCSX** family core (PCSX-df, about 2008: save header "STv3 PCSX v"; see [`ff_fw_emulator_cores.md`](ff_fw_emulator_cores.md)) and the **P.E.Op.S.** DSound driver V1.9. Confirmed | `psxRegs.GPR.n.sp`, P.E.Op.S. version string; needs `/mnt/sdisk/SCPH1001.BIN`, reads `/mnt/card/psxcfg.txt`, opens zip | GPL v2 (PCSX-df, P.E.Op.S.) |
| `libg1.so` (898 KB) | Game Boy Advance | **gpSP**. Confirmed | `Failed to load gamepak %s, exiting.` (gpSP `main.c`), `cpu_threaded.c`; needs the 16 KB `/mnt/sdisk/g1_bios.dat`; cache files `/mnt/disk0/{bios,ram,rom}_cache.bin` | GPL v2+ |
| `libgb1.so` (188 KB) | Game Boy / Game Boy Color | **gnuboy**. Confirmed | Shipped **with full DWARF and a symbol table**. Its source files are gnuboy's (`cpu.c hw.c lcd.c lcdc.c loader.c mem.c refresh.c sound.c keytable.c rccmds.c rckeys.c emu.c fastmem.c`), plus `hw.ilines` | GPL |
| `libf1.so` (130 KB) | NES / Famicom | **FakeNES**. Likely | `unsupported mapper?` beside `mmc_init`, `Konami VRC6 + ExSound`; the vendor wrapper is `nes_interface.c` | FakeNES: zlib/libpng-style |
| `libm1.so` (1.1 MB) | Mega Drive / Genesis | Vendor-written emulator around third-party chips: **Musashi 3.3** and **C68K** (two 68000 cores, switchable), **CZ80** Z80, **MAME `fm.c`** YM2612 (all confirmed) and MAME's old `sn76496.c` PSG (likely). The VDP and frame loop match no public project | see [below](#libm1so-mega-drive) | Musashi 3.3: **non-commercial**. MAME `fm.c`: GPL-2.0+ in current MAME. C68K/CZ80: Stéphane Dallongeville's copyright (GPL v2+ in Yabause) |
| `libsg1.so` (858 KB) | CPS1 arcade | **NJEMU** (CPS1PSP). Likely | `rominfo.cps1`, `<game>_cache/` with `cache_info`/`crom`/`srom`/`vrom`; FBA-style ROM tables; `/mnt/diska/sg_list/sg1_list.txt`. Sets include `forgottn`, `ghouls`, `strider`, `ffight`, `1941` | unclear |
| `libsg2.so` (1.07 MB) | Neo Geo MVS | **NJEMU** (MVSPSP). Likely | `rominfo.mvs`, the same cache layout; uses `mv1_bios.dat`. Sets include `kof95`–`kof98`, `samsho3` | unclear |
| `libsg3.so` (798 KB) | CPS2 arcade | **NJEMU** (CPS2PSP). Likely | `rominfo.cps2`; built-in zlib 1.2.3 deflate and unzip 0.15. Sets include `ssf2` variants, `vsav`, `vsav2` | unclear |

`libmmmfp.so` is the flash-game player. It's based on **swfdec** (it has functions such
as `swfdec_lossless_decompress` and `swfdec_rotate_screen`), which is LGPL. Its source-file
names match swfdec **0.9.x** (0.9.2 or a later snapshot); details in
[`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md). It holds the same game-encryption magic
as the cores (see below).

The arcade sets are counted [below](#arcade-sets-libsg1-3so).

### Licence note

The firmware ships with no source code and no licence text. gnuboy, gpSP, PCSX and
P.E.Op.S. are GPL, and swfdec is LGPL. Snes9x's licence forbids commercial use outright.

## `libm1.so` (Mega Drive)

The library is stripped and has only about 30 readable strings, so this is built from
fingerprints: strings, constant tables and data-structure layouts.

**68000 CPU: Musashi 3.3. Confirmed.**
- The CPU-name table reads `M68000`, `M68010`, `M68EC020Invalid CPU`, `M68020`. The
  joined string comes from a missing comma after `"M68EC020"` in Musashi's
  `m68ki_cpu_names`. The comma is missing in 3.3 and 3.4, and was fixed upstream in
  2021. Musashi 3.32 as copied into FinalBurn Alpha has the comma.
- Next to it is the list `CPU_TYPE`, `D0`–`D7`, `A0`–`A7`, `PPC`, `PC`, `USP`, `ISP`,
  `MSP`, `VBR`, `SFC`, `DFC`, `CACR`, `CAAR`, `SR`, `INT_LEVEL`, `INT_CYCLES`,
  `STOPPED`, `HALTED`, `PREF_ADDR`, `PREF_DATA`. That is exactly the order of the
  `save_value()` calls in Musashi 3.3's `m68k_save_context()` (released 2001-01-29).
  Musashi 3.4 (2002) dropped that function for MAME's state-save calls, which have no
  `CPU_TYPE` or `D0` names.
- The code is 910 KB, which fits Musashi's generated table of opcode handlers.
- Musashi 3.3's licence: "This code may be freely used for non-commercial purposes …
  All other licensing terms must be negotiated with the author". Musashi became MIT
  only in 2013, from version 3.4 on.

**YM2612 FM sound: MAME `fm.c`. Confirmed.** Four of its constant tables are in the
binary byte for byte: `eg_inc` (152 bytes, at file offset `0xDD9FC`), `eg_rate_shift`
(128 bytes), `dt_tab` (128 bytes) and `opn_fktable` (16 bytes). The save-state tag
`YM2612_STATUS_V1` is next to the Musashi names. Genesis Plus's `ym2612.c` comes from
the same MAME code, so this can't tell the two apart.

**Two 68000 cores, picked at run time.** Besides Musashi, the library has a second
68000 core: Stéphane Dallongeville's **C68K**. Confirmed:
- About 2,100 opcode functions (after the core loop at `0x51400068`, up to `0x51484598`;
  corrected: `0x51400068` itself is the loop registered in syscall slot `0x08`) work through a context
  pointer held in a global (`0x514F0B74`). The context layout is exactly C68K's
  `c68k_struc`: `D[8]` at +0, `A[8]` at +32, `flag_C` +64, `flag_V` +68,
  `flag_notZ` +72, `flag_N` +76, `flag_X` +80, `flag_I` +84, `flag_S` +88, `USP` +92,
  `PC` +96, `Status` +104, `CycleIO` +116, `Read_Byte` +128, `Read_Word` +132,
  `Interrupt_CallBack` +144.
- `0x514827B0` is `C68k_Exec(cpu, cycles)`. It stores the CPU pointer, loads `PC` from
  +96, and returns `Status | 0x80000000` when the CPU isn't runnable. The 71 KB
  function at `0x514710E0` is C68K's jump-table set-up: it fills 65,536 entries with the
  illegal-opcode handler, then fills each opcode's range in its own loop.
- It's a modified build. Stock C68K (as in Yabause) is one large function using computed
  gotos. Here every opcode is its own function, with `Opcode` and `PC` held in globals.

The frame loop (`0x51400A00`) checks a byte at `0x514F0C3F`. If it's 0 the loop calls
Musashi's `m68k_execute` (`0x514837B0`); otherwise it calls `C68k_Exec`. Both cores are
reset together (`0x51403C50`). **Likely:** the function at `0x51403AB8`, which sets that
byte, also copies the CPU state from one core to the other when the setting changes.

Musashi's own opcode-handler table is in `.data` at file offset `0xDEB04`: 1,962
entries of `{handler, mask, match, cycles[3]}`. 278 of them have no 68000 timing (they
are 68010/68020-only opcodes such as the bit-field instructions). So Musashi was built
with its 010/020 support switched on.

**Z80: CZ80 0.91/0.92. Confirmed.** This is Stéphane Dallongeville's C Z80, the same
author as C68K.
- **Register layout:** the Z80 core at `0x514C8658` (15 KB) addresses 8-bit registers
  as `r8[r ^ 1]`, with `A` at +6 and `F` at +7 (an `FA` pair). That matches CZ80
  0.91/0.92's `#define zR8(A) CPU->r8[(A) ^ 1]` and `union16 FA`. PicoDrive's later
  CZ80 uses an `AF` pair and a pointer table instead.
- **Struct offsets:** they match `cz80_struc` 0.91/0.92: `SP` +12, `IFF` +30, `IM`
  +33, `Status` +35, `BasePC` +36, `CycleToDo` +44, `CycleSup` +48. `Write_Byte` (+56)
  follows `Read_Byte` (+52), as in the build without word handlers.
- **Status bits:** they match CZ80's `CZ80_HAS_NMI` (0x08), `CZ80_RUNNING` (0x10) and
  `CZ80_HALTED` (0x20). An NMI pushes `PC` and jumps to `0x66`.
- **Dispatch:** five 256-entry `switch` jump tables (main, CB, DD/FD, ED, DDCB/FDCB) at
  file offsets `0xDC328`–`0xDD7A8`. Cycle counts are written inline (`RET(4)`,
  `RET(10)` and so on), which is why there's no cycle table to find. Opcodes `0x04`/`0x0C`
  (`INC r`) use a 256-byte `SZHV_inc` flag table, as in CZ80.

**PSG: MAME's old `sn76496.c`. Likely.** The handler for `0xC00011`/`0xA07F11` calls
`0x514D6100` with chip 0 first, like `SN76496Write(int chip, int data)`.
- It uses that file's constants: white-noise feedback `FB_WNOISE 0x12000`, periodic
  `FB_PNOISE 0x8000` and preset `NG_PRESET 0x0F35`.
- The register write keeps `(Register[r] & 0x3F0) | (data & 0x0F)` and `LastRegister`
  at +108. Noise period 3 is `UpdateStep << (5 + n)`.
- `0x12000` is the older value. It's in DGen's copy, while MAME 2003, Genesis Plus 1.x
  and PicoDrive use `0x14002`.
- The chip struct here is 164 bytes, against 184 in DGen's copy, so it has been trimmed.

**Unknown:**
- **The VDP.** Its ports are `0x514CFF98` (data) and `0x514D0328` (control). The control
  code holds the first command word until the second arrives. It then builds the access
  code as `(second & 0x30) | ((first & 0xC000) >> 12)`. That differs from Genesis Plus
  1.x, DGen and PicoDrive, and none of their constant tables are in the binary. **Likely**
  written by the vendor.
- **The rest of the emulator:** `core/md.c` (the frame loop with 224/240 lines),
  `mdinterface.c` and `common/romload.c`. **Likely** the vendor's own code tying
  third-party cores together; nothing public matched.

Musashi itself wasn't compared function by function against 3.3, so any changes the
vendor made to it are unknown.

Licences, for the new parts: C68K and CZ80 carry Stéphane Dallongeville's copyright.
The copies in Yabause are GPL v2+; CZ80 0.91 as shipped in CrabEmu carries only the
copyright line. The old MAME `sn76496.c` came under the MAME licence of the time.

## Arcade sets (`libsg1-3.so`)

Each NJEMU core carries its own copy of NJEMU's ROM database (`rominfo.cps1`,
`rominfo.mvs`, `rominfo.cps2`), stored in the binary as text with one
`FILENAME( set, parent, … )` line per set. The core builds the path
`%srominfo.<core>` but then reads the copy inside the binary line by line.
**Likely:** a `rominfo` file on the memory card isn't needed. The full list, with the
title each set has in the binary, is in [`ff_fw_arcade_sets.tsv`](ff_fw_arcade_sets.tsv).
Regenerate it with `tools/arcade_sets.py <folder with libsg1-3.so>`.

| Core | System | Sets | Parents | Clones | Notes |
|---|---|---|---|---|---|
| `libsg1.so` | CPS1 | 137 | 31 | 106 | 23 sets have no title string, mostly bootleg and hack sets (`wofb`, `dinoh`, `sf2m8`, `knightsb` …) |
| `libsg2.so` | Neo Geo MVS | 255 | 171 | 84 | 10 homebrew, demo or utility sets (`syscheck`, `neo2500`, `ngem2k`, `cnbe` …) |
| `libsg3.so` | CPS2 | 220 | 39 | 181 | 20 "Phoenix Edition" sets |
| **Total** | | **612** | **241** | **371** | |

How sure each line is:
- **Confirmed:** the counts. They come from the `FILENAME` lines; every set name appears
  once per core.
- **Confirmed:** "Phoenix Edition" is in the titles of those 20 CPS2 sets. These are
  decrypted bootleg sets, made so that a CPS2 board whose battery has died can still
  run the game.
- **Confirmed:** the homebrew and demo labels. They're checked against a published Neo
  Geo set list, or the set's own title in the binary says "PD" or "prototype".
- **Unknown:** which sets actually run. A set listed in `rominfo` still needs the
  ROMs, and NJEMU's encrypted sets need converted cache files (see the cores table
  above). The emulator front end also reads a menu list from
  `/mnt/diska/sg_list/sg1_list.txt` (`sg2_list.txt`, `sg3_list.txt`), which isn't in
  the firmware, so the games the device actually offers can't be read from this file.
- **Unknown:** why 46 sets (23 CPS1, 23 MVS) have no title string. Their titles may be
  stored in a form the script doesn't find.

## `libemub1-3.so`: memory placeholders

Each of these is 1,028 bytes of empty code (the functions just return 0), plus a
**4 MB `.bss`** (`0x3f3818` bytes) at a fixed address:

| File | Address |
|---|---|
| `libemub1.so` | `0x51801000` |
| `libemub2.so` | `0x51C01000` |
| `libemub3.so` | `0x52001000` |

`libg1.so` (GBA) loads `libemub1.so`. `libp1.so` (PlayStation) loads all three. Loading
them is a way to claim a big, fixed block of memory for ROM and RAM buffers.

The log text still calls the library `libemubuf.so` ("To : dlopen libemubuf.so"), but
the file actually opened is `libemub1.so`. So `libemubuf.so` is an old name, not a
missing file.

## Settings (`config.txt`)

| Key | Value | Meaning |
|---|---|---|
| file extensions | `gba`; `sfc\|smc`; `cp1` = `zip\|fba`; `ps` = `img\|bin\|iso\|mdf`; `nes`; `md` = `smd\|bin\|mdx`; `gb1` = `gbc\|gb` | ROM types each core takes |
| `emu_key_path_*` | `/mnt/sdisk/key_*.txt` | **decryption key file** for each system (the comment calls them 密钥文件, "key files") |
| `emu_path_mode` | `0` | 0 = one key file for every system, 1 = one per system |
| `emu_sec_mode` | `1` | encrypted games are turned on |
| `emu_gamebox_type` | `1` | home console vs handheld (two-gamepad) layout |
| `media_dir_*_game` | `/GAME/`, `/SYSTEM/GAME/` | where games are looked for |

`emulator.app` loads a core from `/mnt/disk0/libX.so`, `/mnt/sdisk/libX.so` or
`/mnt/sdisk/libX+.so`. No `+` versions ship. It can also update a core from
`/mnt/disk0/` when its version string (`*_SO_VERSION`) is newer. How the app picks,
loads and drives a core is in [`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md).

## Encrypted games

Every core (`libsfc`, `libp1`, `libg1`, `libgb1`, `libf1`, `libm1`, `libsg1-3`) and
`libmmmfp.so` contain the same check, with the same 16-byte magic as the firmware file.
The log strings differ (corrected: an earlier version of this page said all of them had
both):
- **Most cores:** `GameCheckAndDecryptInit` and "HeaderLen is too large".
- **`libp1.so`:** "HeaderLen is wrong HeaderLen=%d" instead.
- **`libmmmfp.so`:** neither string. `libgb1.so` still has its symbols, which name the source
files: `GameDecrypt.c`, `GetCRCNumber.c`, `ABC_05.c`, `ABC_08.c` and `ABC_23.c`. The
functions inside them were given scrambled names (`XYZ_0nn`). The struct layouts below
come from its DWARF. All of this is reimplemented in `tools/emu_keyfile.py`.

### Game file trailer (`struct _GameFileFormat`, 128 bytes)

The struct is named and laid out like a header, but the cores read it from the **last 128
bytes** of the file (`fseek` to length − 128; Confirmed in `libgb1`'s `rom_load`, see
[`ff_fw_emulator_cores.md`](ff_fw_emulator_cores.md#game-decryption)). An earlier version
of this page called it a header at the start of the file.

| Off | Field | Notes |
|---|---|---|
| 0x00 | `File_ID[16]` | magic `11 22 33 44 55 66 77 88 99 aa bb cc dd ee ff 75`. That's the **same 16 bytes as the FWU firmware signature**. No magic means a plain, unencrypted ROM. |
| 0x10 | `File_Length` | |
| 0x14 | `File_Header_Length` | must be 128 |
| 0x18 | `Encrypt_Length` | must equal the length of the data passed in |
| 0x1C | `File_Version_No` | `0xA1`, `0xD6` and `0xD7` need a key file (see below) |
| 0x1D | `Content_Format` | must be 3 |
| 0x1E | `Game_Format` | |
| 0x1F | `Device_Type` | must be 3 |
| 0x20 | `CRC_Number_EncryptData` | checksum of the encrypted data |
| 0x24 | `CRC_Number_File` | |
| 0x28 | `Content_ID[10]` | the first 16 bytes from here are the key for the next 50 bytes |
| 0x32 | `Encrypt_File_Format`, `Miniature_Number` | |
| 0x34 | `Miniature_Length` | |
| 0x38 | `DiskSN` | encrypted |
| 0x3C | `Reserved[6]` | encrypted |
| 0x42 | `CreateDate[8]` | encrypted |
| 0x4A | `Key[32]` | encrypted |
| 0x6A | `Cipher_AL_ID` | must be 2 × `Device_Type` |
| 0x6B | `Content_Header_Signature_AL_ID` | must be 1 |
| 0x6C | `Content_Header_Signature[20]` | fold checksum of bytes 0x00–0x6B |

### Algorithms

- **Cipher:** plain **RC4**. `XYZ_062` is the key schedule, with its 256-byte state
  and the `i`/`j` counters kept at +256/+257. `XYZ_063` generates the keystream. My
  reimplementation gives RC4's published test vector (key `Key`, text `Plaintext` →
  `BBF316E8D940AF0AD3`).
- **Game cipher** (`XYZ_067`, `GameDecrypt`): RC4 with a 32-byte key, after swapping
  key bytes 3 and 16 (`XYZ_023` with the constant 3).
- **"CRC"** (`GetCRCNumber`, `XYZ_070`): not a CRC. The data is XOR-folded into 20
  bytes and inverted. `GetCRCNumber` then XORs the five 32-bit words together, while
  the header signature uses all 20 bytes.

### What `GameCheckAndDecryptInit` does

1. Copies the 128-byte trailer and checks the magic. If it's missing, the ROM is used
   as it is.
2. Checks the lengths, `Content_Format`, `Device_Type` and the signature algorithm.
3. RC4-decrypts header bytes 0x38–0x69 (`DiskSN` to `Key`), using header bytes
   0x28–0x37 as the key.
4. Checks the header signature.
5. Game key = `Key` XOR header bytes 0x28–0x47.
6. Checks `Cipher_AL_ID` and `CRC_Number_EncryptData` (over the still-encrypted data).
7. If a 64-byte key file was passed in, decodes it and checks its checksum. Then:
   - version `0xA1`: the game key is also XORed with the key file's key;
   - versions `0xD6`/`0xD7`: the data is first decrypted in place with the key file's key.
8. Returns the game key. `GameDecrypt` then decrypts the ROM with it.

`DiskSN` is decrypted but never compared in this function. So if a game is tied to one
device's serial number, that check happens somewhere else, or nowhere.

### Key files (`struct _KeyFileFormat`, 64 bytes)

| Off | Field |
|---|---|
| 0x00 | `CRC_Number_File`: checksum of bytes 4–63 after decoding |
| 0x04 | `File_ID` (u16) |
| 0x06 | `File_Length` (u8) |
| 0x07 | `File_Version_No` (u8) |
| 0x08 | `DiskSN` |
| 0x0C | `Reserved[12]` |
| 0x18 | `CreateDate[8]`: looks like u16 year, then month, day, hour, minute, second |
| 0x20 | `Key[32]` |

Bytes 8–63 are stored XORed, as 32-bit words, with `CRC_Number_File ^ 0x10030424`.

The firmware ships 9 key files. Decoding them confirms the format: every one passes
its checksum.

| File | DiskSN | Date | Key (ASCII) |
|---|---|---|---|
| `key_all`, `key_cp1`, `key_gb1`, `key_gba`, `key_md`, `key_nes`, `key_ps`, `key_sfc` (all identical) | 0 | 2012-07-11 03:07:11 | `6161…61` (the text "61" 16 times) |
| `1234.txt` | `0xDA3F6E08` | 2010-11-03 02:37:50 | `31323334353637383930313233343536`, which is the hex for the ASCII text "1234567890123456" |

`1234.txt` is an older (2010) key file tied to one device serial. No code refers to it
(see `ff_fw_unused.md`).

### Tested against the firmware

No real encrypted game ships, so `tools/emu_keyfile.py` was checked by running the
firmware's own code on games that the tool builds itself.

**Method.** `tools/emu_verify_gnuboy.py` loads `libgb1.so`'s two `PT_LOAD` segments into
the [Unicorn](https://www.unicorn-engine.org/) CPU emulator (Python package 2.1.4,
MIPS32 little-endian, 74Kf CPU model with the DSP enable bit set, because the code uses
`lbux`). It calls functions by their symbol names with the o32 calling convention.
`memcpy`, `memset` and `memcmp` are the core's own code. The syscall stubs that
`rom_load` uses (`fopen`, `fseek`, `ftell`, `fread`, `malloc`, `printf`) are answered in
Python from an in-memory file. The test games come from the new
`emu_keyfile.py make` mode. It builds a valid trailer and RC4-encrypts the first
`Encrypt_Length` bytes. Then each firmware result is compared with the Python result.

```
python3 tools/emu_verify_gnuboy.py FWIM/libgb1.so --core FWIM/libg1.so FWIM/libf1.so \
    FWIM/libm1.so FWIM/libp1.so FWIM/libsfc.so FWIM/libsg1.so FWIM/libsg2.so \
    FWIM/libsg3.so FWIM/libmmmfp.so
...
2756 passed, 0 failed
```

**What was tested** (all **Confirmed**, 0 failures):

| Test | Firmware code run | Result |
|---|---|---|
| Primitives, random data, lengths 0–8192, RC4 key lengths 1–32 | `XYZ_070`/`XYZ_071`, `GetCRCNumber`, `XYZ_064`, `XYZ_067`, `XYZ_023` (5 index values) | Same as `fold20`, `fold_check`, `rc4`, `game_cipher`, `swap_key`. RC4 test vector matches. One limit in `XYZ_070` (below). |
| Key files: all 9 | `GameCheckAndDecryptInit` (it decodes the key file in place) | All accepted. The decoded 64 bytes equal `decode_keyfile`. With one bit flipped, both refuse with result 2. |
| Games, versions `0xA1`, `0xD6`, `0xD7` × the 2 distinct keys; versions `0x10`, `0x01` (key file given, ignored) and `0x78` (16-byte buffer, as `libg1` passes it); ROM sizes 1–20000 bytes, `Encrypt_Length` 1–8192 | `GameCheckAndDecryptInit`, then `GameDecrypt` | Result 0, `Encryption` 1, the same game key as Python. The output equals the original ROM. |
| The same games as whole files | `rom_load` (gnuboy's loader), stopped after `GameDecrypt` | Reads the trailer from the last 128 bytes. Decrypts exactly the first `Encrypt_Length` bytes. Prints `result=0,Encryption=1`. A plain ROM skips the check. |
| 15 damaged trailers × 2 versions | `GameCheckAndDecryptInit` | The same result code from both: wrong magic, header length, `Encrypt_Length`, short data, `Content_Format`, `Device_Type`, signature algorithm, `Cipher_AL_ID`, signature, unsigned edit, data checksum, damaged data. |
| Other cores | `GameCheckAndDecryptInit`/`GameDecrypt` of `libg1`, `libf1`, `libm1`, `libp1`, `libsfc`, `libsg1`–`3` | The instructions match `libgb1` exactly once call targets and address constants are masked. All key-file, game and damage tests give the same results. |
| `libmmmfp.so` | Its copy, found by the key-file constant | Same results for all of the above, plus its extra `0x78` path (below). |

**Return values** of `GameCheckAndDecryptInit` (**Confirmed**, from the code and the
emulation). `emu_keyfile.py game` now prints them.

| Value | Meaning |
|---|---|
| 0 | OK |
| non-zero `memcmp` result | no magic; `Encryption` stays 0, so the ROM is used as it is |
| 1 | the trailer buffer length passed in is not 128 (`rom_load` always passes 128) |
| 2 | `CRC_Number_EncryptData` mismatch, or bad key-file checksum |
| 3 | trailer signature mismatch |
| 4 | `Encrypt_Length` ≠ data length, or `File_Header_Length` ≠ 128 |
| 5 | `Device_Type` ≠ `Content_Format` |
| 6 | signature algorithm ≠ 1, or `Cipher_AL_ID` ≠ 2 × `Device_Type` |
| 8 | `Content_Format` ≠ 3 |
| 15, 16, 17 | only `libmmmfp`'s `0x78` path (below) |

`Encryption` is set to 1 as soon as the magic matches, even if a later check fails.

**Corrections and new points** (all **Confirmed** by the emulation unless marked):
- **Key versions with no key file are not refused.** If the key length is not 64,
  version `0xA1` still XORs the game key with a 32-byte stack buffer that was never
  filled. `0xD6`/`0xD7` decrypt the data with that buffer. The result is 0 and the game
  decrypts to garbage. (Step 7 above reads as if nothing happens without a key file.)
  `emu_keyfile.py` warns, and its `decrypt` mode refuses.
- **A key file is decoded only for `0xA1`, `0xD6` and `0xD7`.** For other versions it
  is ignored, and its checksum isn't checked.
- **A wrong but valid key file is not detected.** `CRC_Number_EncryptData` covers the
  encrypted bytes, and nothing checks the plain ROM. The game just decrypts to garbage.
  `DiskSN` is still never compared: a game with `DiskSN` 0 loads with `1234.txt`
  (`DiskSN` `0xDA3F6E08`).
- **`Encrypt_Length` must be 1–8192.** `rom_load` keeps the low 16 bits and turns 0 or
  anything over 8192 into 8192. It reads that many bytes, but the check compares them with
  the trailer's full value. A trailer with 10000 is refused with result 4.
- **Key mode 2** (one key file per system) refuses other versions in `rom_load`, before
  the check, with "key file confing not support this file". `0xD7` passes.
- The key file is decoded in place. `rom_load` passes a stack copy of `P1_key_code`, so
  the global stays encoded.
- **`XYZ_070` limit:** it counts 20-byte blocks and the leftover bytes in 8-bit
  variables, so for more than 5119 bytes it folds only part of the data. It is only used
  on the 108-byte trailer, so this doesn't matter. `fold20(..., xyz070=True)` copies it.
  `GetCRCNumber` has no such limit.
- **Version `0x78` in `libg1` does not lock games to a device.** `libg1`'s loader does
  fetch 16 bytes from `oem.ko` and passes them with key length 16. Its
  `GameCheckAndDecryptInit` is the same code as `libgb1`'s, though. That code uses the
  buffer only when it is 64 bytes and the version is `0xA1`/`0xD6`/`0xD7`. In the
  emulation, a `0x78` game was accepted with any 16 bytes and decrypted with the trailer's
  key alone. (Not tested: `libg1`'s loader itself and `oem.ko`.) This contradicts
  `ff_fw_emulator_cores.md`, which says `0x78` games are locked to one device.
- **`libmmmfp.so`'s copy is different code.** The compiler output differs, and the copy has
  an extra path for version `0x78` with a 16-byte buffer:
  - The 16-byte key for the 50 hidden trailer bytes has bytes 1 and 3 swapped.
  - After the signature check, `Key[0]` (as a signed byte) must be 1–31 (else 15).
    Byte 6 of the 16-byte buffer, with its low 2 bits cleared, must be `0x20`, `0x34`,
    `0x3C` or `0xC4` (else 16). It must also appear in `Key[1..Key[0]]` (else 17). So it
    is a list of allowed device codes. What the codes mean is **Unknown**.
  - The game key is then derived as usual (the list bytes are part of it).

  `make --devices` and `game`/`decrypt --device` model this path, and the emulation
  agrees on 45 device/list pairs and the length checks. **Likely never reached:**
  `libmmmfp`'s two callers pass only six arguments. In the second one, the 7th and 8th
  argument slots hold trailer bytes 0–7, so the key length is `0x88776655`
  (**Confirmed** from the code). In the first one, those slots are uninitialised stack.

**Not tested:**
- A real encrypted game. The fields the firmware never reads are filled with guesses:
  `File_Length` (set to the file size), `CRC_Number_File` (`fold_check` of the stored
  ROM), `Game_Format`, `Encrypt_File_Format` and the `Miniature_*` fields. Their real
  meaning is **Unknown**.
- The loaders of the other cores (`libg1`'s `oem.ko` path, `libemu`'s `check_m1_rom`,
  `libp1`, the arcade cores). Only their `GameCheckAndDecryptInit`/`GameDecrypt` were
  run. `rom_load` was run only for `libgb1`.
- `libmmmfp`'s callers (`fp_swf_*`), and how the front end fills `P1_key_code`,
  `P1_key_file_len` and the key mode.

## Sources

- gpSP: <https://github.com/notaz/gpsp>
- gnuboy `hw.c`: <https://sources.debian.org/src/gnuboy/1.0.3-6.1/hw.c/>
- PCSX-df 1.816 (`libpcsxcore/misc.c`, save header "STv3 PCSX v"): <https://sources.debian.org/src/pcsx-df/1:1.816-1/libpcsxcore/misc.c/>
- PCSX-ReARMed (save header "STv4 PCSX", so not the source of `libp1`): <https://github.com/notaz/pcsx_rearmed/blob/master/libpcsxcore/misc.c>
- P.E.Op.S.: <https://sourceforge.net/projects/peops>
- Snes9x licence: <https://raw.githubusercontent.com/snes9xgit/snes9x/master/LICENSE>
- FakeNES: <https://launchpad.net/fakenes>
- NJEMU: <https://github.com/phoe-nix/NJEMU>, <https://fjtrujy.github.io/NJEMU/doc_mvs.html>, <https://gamebrew.org/wiki/NJEMU_PSP>
- swfdec: <https://en.wikipedia.org/wiki/Swfdec>, <https://wiki.freedesktop.org/swfdec/Developers>
- RC4 and its test vectors: <https://en.wikipedia.org/wiki/RC4>
- Musashi: <https://github.com/kstenerud/Musashi> (3.4 import and the 2021 cpu-name fix, commit `0d5b364`); Musashi 3.3 source: <https://github.com/vinriviere/68kemu/tree/master/musashi>; Musashi 3.32 in FinalBurn Alpha: <https://github.com/libretro/fbalpha/blob/master/src/cpu/m68k/m68kcpu.c>
- MAME `fm.cpp` (YM2612 tables, licence header): <https://github.com/mamedev/mame/blob/mame0200/src/devices/sound/fm.cpp>
- Genesis Plus GX `ym2612.c`: <https://github.com/ekeeke/Genesis-Plus-GX/blob/master/core/sound/ym2612.c>
- DGen/SDL: <https://github.com/jckarter/dgen-sdl>
- NJEMU CPS2 converter docs (`rominfo.cps2` is the set database): <https://fjtrujy.github.io/NJEMU/doc_cps2.html>
- NJEMU PSP: <https://www.gamebrew.org/wiki/NJEMU_PSP>
- Phoenix sets (decrypted CPS2 ROMs): <https://misterfpga.org/viewtopic.php?p=36928>
- MAME CPS2 encryption credits (`cps2crypt.cpp`): <https://git.redump.net/hbmame/plain/src/mame/machine/cps2crypt.cpp>
- Neo Geo homebrew set names: <https://retropie.org.uk/forum/post/137433>
- C68K (Yabause copy): <https://github.com/Yabause/yabause/tree/master/yabause/src/c68k>
- CZ80 0.92 (RACE): <https://github.com/libretro/RACE/blob/master/cz80.h>, <https://github.com/libretro/RACE/blob/master/cz80.inc>
- CZ80 0.91 (CrabEmu): <https://github.com/OpenEmu/CrabEmu-Core/blob/master/cpu/cz80/cz80.h>
- PicoDrive CZ80 and FAME/C (for comparison): <https://github.com/notaz/picodrive/tree/master/cpu>
- Old MAME `sn76496.c` as shipped with DGen: <https://github.com/jckarter/dgen-sdl/blob/master/sn76496.c>, <https://sources.debian.org/src/dgen/1.23-9/sn76496.c>
- Genesis Plus 1.x sources (early Genesis Plus GX history, for comparison): <https://github.com/ekeeke/Genesis-Plus-GX>
