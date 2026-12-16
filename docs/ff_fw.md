# Firmware 1: `ff.fw`

## Source

Uploaded as three pieces, `ff.fwaa`, `ff.fwab` and `ff.fwac` (output of `split`). Join them in order:

```bash
cat ff.fwaa ff.fwab ff.fwac > ff.fw
```

| Item | Value |
|---|---|
| Size | 69,683,200 bytes (0x04274800) |
| SHA-256 | `a10be263a3bd3dc80750d91438f0e0be3ccecb0cb8d571c9e266ad34b74cd886` |
| SoC vendor | Actions Semiconductor (identified from the container format) |
| Container | Actions **FWU**, format version 3 |

## Outer header (0x00–0x29)

```
0000: 11 22 33 44 55 66 77 88 99 aa bb cc dd ee ff 75   signature
0010: 00 48 27 04                                        fw_size = 0x04274800 (matches file length)
0014: 00 02 00 00                                        block_size = 512
0018: 7e                                                 version byte
0019: e1                                                 unk
001a: 3f ad f8 b0 2e af 67 49 b9 85 5f 63 4e 5e 8e 2e   sig2 -> FWU v3
```

Parse it with `python3 tools/fwu_header.py ff.fw`.

The signature, the version byte, `unk` and `sig2` all match the v3 entry in the
`g_version[]` table of Rockbox's `atjboottool` (`utils/atj2137/atjboottool/fwu.c`).

## Decryption

Rockbox `atjboottool` (built from `utils/atj2137/atjboottool`) decrypts it:

```bash
atjboottool -c --fwu-decrypt -o ff.afi ff.fw
```

Every check passes (block A/B checks, ECIES with a 233-bit elliptic curve, public-key check).
The output `ff.afi` is 69,681,152 bytes.

## Inner container: an SQLite database

The decrypted payload is **not** the classic AFI archive. It is an `SQLite format 3`
database (page size 4096) written by Actions' newer "Noya" ADFU upgrade tool
(`NoyaAdfuUpgrade`, `NoyaUdiskUpgrade` and `SDK_TYPE = USDK130` rows).

- `FileTable(Keyword, FileName, FileLength, File blob)` holds all **224 files**.
- `FileAttribute` holds the build-machine path and timestamp of each file.
- About 100 other tables hold upgrade settings and scripts (`FuncSpec` holds the upgrade script source).

Extract it with `python3 tools/afi_sqlite_extract.py ff.afi out/`. The full list of
files, with SHA-256 and type, is in [`ff_fw_manifest.tsv`](ff_fw_manifest.tsv).

### Device facts from the database and `config.txt`

| Item | Value | Source |
|---|---|---|
| SoC | **ATJ2279B** (Actions "227c" family) | `GPIO_CONFIG` |
| SDK | `usdk227c`, case `case_tp` | `HIDE_DISK_DEAL` paths |
| OS | Actions µC/OS-based kernel (`psp_rel/include/ucos/mfp.h`) | `MFP_H` |
| Firmware version | `1.1.10.200710` | `VER`, `config.txt` |
| File timestamps | 2019-11-13 to 2020-07-10 | `FileAttribute` |
| USB VID:PID | 0x10D6:0x1101 (Actions) | `VID`/`PID` |
| Display | 480×272 LCD theme `s480272_style_1`, touch panel, TV-out 800×480, HDMI | `config.txt` |
| Storage | NAND; FAT32 hidden system disk `HideDsk.img` (33.8 MB), mounted as `/mnt/diska` | `MAKE_HIDE_DISK` |
| UI languages | 29 | `LANG_CODES_ALL` |

## CPU and binaries

**136 of the files are ELF32 little-endian MIPS32r2 executables** (`EXEC`, o32 ABI,
`noreorder`). All but `tp.ko` (118 symbols) are stripped. Every module is linked
at its own fixed address, so no relocation is needed:

| Range | What lives there |
|---|---|
| `0x40000000`–`0x55ffffff` | shared libraries (`*.so`): GUI, codecs, emulator cores |
| `0x79000000` | `init.exe`, the first user program |
| `0xC0000000`–`0xD7ffffff` | kernel modules (`*.ko`), in MIPS kseg2 |

The boot-stage files (`FWIM_N/*.bin`, `MBREC`, `HWSC`, `FWSC`, `RCSL.BIN`, `syscfg.sys`,
`sm.drv`) are raw MIPS code without an ELF header. Their load addresses are in
[`ff_fw_loadmap.tsv`](ff_fw_loadmap.tsv); see [Boot chain](#boot-chain).

### Module call ABI (syscall stubs)

Calls between modules go through 3-instruction stubs:

```
lui   v1, MOD          # module id
ori   v1, v1, FUNC     # function index
syscall
```

So the kernel dispatches on `v1 = (MOD << 16) | FUNC`. Stub counts across all 136 ELFs:

| MOD | Stubs | Distinct funcs | Files using it |
|---|---|---|---|
| 0x0001 | 780 | 99 | 126 (core kernel/libc API) |
| 0x0002 | 482 | 78 | 59 |
| 0x0006 | 471 | 42 | 74 |
| 0x0007 | 421 | 67 | 33 |
| 0x0016 | 434 | 17 | 82 |
| 0x001a | 152 | 8 | 60 |
| 0x0015 | 72 | 8 | 15 |
| 0x0003, 0x0008, 0x0009, 0x000a, 0x000c, 0x0011 | ≤27 each | | 1 each |

How the kernel dispatches these is covered under [Kernel](#kernel-syscfgsys) below. The full module-ID map is in
[`ff_fw_syscall_mods.tsv`](ff_fw_syscall_mods.tsv).

### Notable contents

- **Emulators** (details in [`ff_fw_emulators.md`](ff_fw_emulators.md); the app and engine
  around the cores in [`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md)):
  - `libsfc.so`: SNES, Snes9x
  - `libp1.so`: PlayStation, PCSX-df + P.E.Op.S.; needs `SCPH1001.BIN`
  - `libg1.so`: GBA, gpSP; needs `g1_bios.dat`
  - `libgb1.so`: GB/GBC, gnuboy
  - `libf1.so`: NES, FakeNES
  - `libm1.so`: Mega Drive. Two switchable 68000 cores (Musashi 3.3, C68K), CZ80 Z80, MAME `fm.c` YM2612, old MAME `sn76496.c` PSG; the VDP and frame loop are the vendor's own
  - `libsg1-3.so`: CPS1, Neo Geo MVS (with `mv1_bios.dat`) and CPS2, from NJEMU

  The `key_*.txt` files are **decryption key files** for encrypted games, not button
  maps. The BIOS files are copyrighted and are never committed.
- **Media:** audio decoders `ad*.so`, players `ap*.so`, encoders `ae*.so`, video
  demuxers `avd_*.so`, video decoders `vd_*.so` (H.264, RV, WMV, VP6, XviD), and the
  Hantro hardware video decoder driver `hantro.ko`. The engines that drive them
  (`libmmm*.so`) are described in [`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md)
  (music player, video player, recorder, image decoder) and
  [`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md) (camera, two unused engines,
  Flash player). The codec plugins themselves are in
  [`ff_fw_audio_plugins.md`](ff_fw_audio_plugins.md) (MP3 via mpglib, Helix AAC, 3GPP AMR
  and others) and [`ff_fw_video_plugins.md`](ff_fw_video_plugins.md) (Hantro hardware
  decoders, libavcodec 51.44 in `vd_misc.so`, libtheora 1.1).
- **System programs:** `init.exe` ([`ff_fw_init.md`](ff_fw_init.md)) starts
  `manager.app` ([`ff_fw_manager.md`](ff_fw_manager.md)), which starts `config.app` and
  then the launcher ([`ff_fw_launcher.md`](ff_fw_launcher.md)). `config.app` and the
  message server `msg_serv.app` are in [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md).
- **Kernel drivers:** USB (device, host, U-disk, webcam), SD card, pins and clocks, RTC,
  alarm and watchdog in [`ff_fw_drivers_io.md`](ff_fw_drivers_io.md); display, TV/HDMI out,
  sound, power, battery, keys, FM radio, camera sensor, touch panel, tilt sensor and the
  FreeType 2.3.5 font engine in [`ff_fw_drivers_av.md`](ff_fw_drivers_av.md).
- **System libraries:** the POSIX file layer, GUI, settings store, file selector, code
  pages, media library (SQLite 3.5.9), encoders and the hidden-disk app framework
  (`applib`, `commonui`, `style`, `fusion`) in [`ff_fw_syslibs.md`](ff_fw_syslibs.md).
- **Apps** (`APM_ADD_DIR`): music, video, photo, ebook, radio, recorder, camera,
  browser, calculator, calendar, dictionary, emulator, launcher and others, installed into `\apps` on the hidden disk.
  Media apps are in [`ff_fw_apps_media.md`](ff_fw_apps_media.md); e-book, browser,
  settings, USB, dictionary and Flash in [`ff_fw_apps_tools.md`](ff_fw_apps_tools.md);
  the small apps, boot animations and spare launchers in [`ff_fw_apps_small.md`](ff_fw_apps_small.md).

## Disassembly

```bash
python3 tools/syscall_names.py elf_list.txt out/FWIM/syscfg.sys docs/ff_fw_syscall_names.tsv
python3 tools/label_listings.py elf_list.txt out/FWIM disasm/ff_fw
```

This needs `binutils-mipsel-linux-gnu`. GNU objdump gives the right `jal` targets;
`llvm-objdump` 18 drops the top 4 bits.

**Every ELF module has a listing** in `disasm/ff_fw/`: the 136 in the firmware, plus the
38 on the hidden disk in `disasm/ff_fw/hidden_disk/` (one of those is a copy of a firmware
file). Together they're about 134 MB. `tools/label_listings.py` adds to objdump's output:
- labels from `ff_fw_symbols.tsv`, and those names on bare `jal` targets;
- a comment on every syscall with its number and name, for example
  `syscall # syscall 0x00070012 execlp`. 7,281 of the 7,283 syscalls whose number can be read get a name. A `jal` to a one-syscall
  stub is labelled with that syscall's name too.

The names come from [`ff_fw_syscall_names.tsv`](ff_fw_syscall_names.tsv) (1,086 numbers),
built by `tools/syscall_names.py` from these sources, best first:
- the exporting module's own API table, when entry *n* points at a function named by that
  module's own symbol table or by the kernel's name table (MOD 1 and 2, the hidden-disk
  libraries' MOD `0x0d`, `0x12`, `0x13`, `0x17`);
- the names of one-function stubs in modules that kept their symbol tables (votes);
- the API table again, when the function's name is one we inferred in
  `ff_fw_symbols.tsv` (marked "our name"). A real stub name beats our guess.

MOD `0x08` is shared by whichever plugin is loaded: each emulator core puts the same
3 functions there, and each media engine its own. Stub votes for it are ignored, and
`tools/label_listings.py` names it per module (`emu_core_loop`, `emu_core_enqueue_key`,
`emu_core_control` in the emulator files, `plugin_func_N` elsewhere). See
[`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md#the-core-interface-syscall-slot-0x08).

Listings with extra hand annotation:

| Module | Status |
|---|---|
| `mbrcf091.bin` (MBREC) | labelled listing, 30 symbols |
| `brecf03.bin` (BREC) | labelled listing, 26 symbols |
| `storage.bin` (boot-time NAND driver and FTL) | labelled listing, 107 labels; see [`ff_fw_storage.md`](ff_fw_storage.md) |
| `startup.bin`, `shutoff.bin`, `welcome.bin` | raw listings |
| `key.bin` (boot key driver) | labelled listing, 28 symbols |
| `syscfg.sys` (kernel) | labelled listing, 399 symbols (227 from the kernel export table at `0xC0047C58`, 56 zlib functions) |
| `libc_sys.ko` (POSIX layer, syscall module `0x07`) | labelled listing, 173 symbols; see [`ff_fw_modules.md`](ff_fw_modules.md) |
| `fs.ko` (FAT file system) | labelled listing, 31 symbols |
| `libmmmmp`, `libmmmvp`, `libmmmmr`, `libmmmid` (media engines) | labelled listings, 239 symbols; see [`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md) |
| `libmmmcr`, `libmmmdc`, `libmmmdv`, `libmmmfp` (media engines) | labelled listings, 744 symbols; see [`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md) |
| `manager.app` (hidden disk) | own symbol table and DWARF; see [`ff_fw_manager.md`](ff_fw_manager.md) |
| `init.exe` (first user program) | labelled listing, 8 symbols; notes in [`ff_fw_init.md`](ff_fw_init.md) |
| `launcher.app`, `desktop.so` (hidden disk) | own symbol tables and DWARF; notes in [`ff_fw_launcher.md`](ff_fw_launcher.md) |
| `emulator.app` (hidden disk) | its own symbol table and DWARF (413 functions); notes in [`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md) |
| `libemu.so` (emulator engine) | labelled listing, 29 symbols; notes in [`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md) |
| `sm.drv` (NAND driver and flash translation layer) | labelled listing, 62 symbols |
| `config.app`, `msg_serv.app` (hidden disk) | own symbol tables and DWARF; see [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md) |
| audio plugins `ad*`, `ap*`, `ae*`, `libalc`, `libsound` | labelled listings, 480 symbols; see [`ff_fw_audio_plugins.md`](ff_fw_audio_plugins.md) |
| video plugins `avd_*`, `vd_*`, `id_*`, `ipp` | labelled listings, 346 symbols; see [`ff_fw_video_plugins.md`](ff_fw_video_plugins.md) |
| 16 kernel drivers: USB, card, pins, clock, alarm, watchdog and others | labelled listings, 177 symbols (`rtc.ko` keeps its own); see [`ff_fw_drivers_io.md`](ff_fw_drivers_io.md) |
| 19 kernel drivers: display, sound, power, battery, keys, sensors, FreeType | labelled listings, 252 symbols (8 keep their own); see [`ff_fw_drivers_av.md`](ff_fw_drivers_av.md) |
| 16 firmware libraries and 4 hidden-disk libraries | labelled listings, 340 symbols (hidden-disk ones keep their own); see [`ff_fw_syslibs.md`](ff_fw_syslibs.md) |
| 28 hidden-disk apps (including 6 spare launchers) | own symbol tables and DWARF; see [`ff_fw_apps_media.md`](ff_fw_apps_media.md), [`ff_fw_apps_tools.md`](ff_fw_apps_tools.md), [`ff_fw_apps_small.md`](ff_fw_apps_small.md) |

Raw binaries are disassembled with `tools/disasm_raw.py`, which uses the load map and symbol file.

## Boot chain

The upgrade database's `BOOT()` script lays out the start of NAND like this:

| Part | Size | Contents |
|---|---|---|
| MBREC | 8 KB | 512-byte stage 1, then stage 2. `afinfo.bin` is patched in at `+0x1C00`. ID words at 500 and 504; checksum at 508 = 32-bit word sum of bytes 0–507 + `0x1234` |
| BDIR | 1 KB | 32 × `{char name[12]; u8 type; u8 rsv[3]; u32 load_addr; u32 sector; u32 length; u32 checksum}`; entry 0 = `storage.bin` (type 3), then the `FWIM_N` files |
| Boot files | | each aligned to 1 KB; the `brecchecksum` covers sector 16 to the end |

Every `FWIM_N`/`FWIM_S` boot file starts with a 16-byte header
`{image_end, bss_end, load_base, entry}`, which gives its load address directly.

The full trace, with error codes, boot keys and the standby-resume path, is in
[`ff_fw_boot.md`](ff_fw_boot.md). Boot keys and the button map are in [`ff_fw_keys.md`](ff_fw_keys.md).

| Stage | File | Runs at | What it does |
|---|---|---|---|
| 0 | boot ROM | `0xBFC00000` | reads NAND sector 0 into SRAM; provides a NAND read routine (`0xB4060400`) and recovery code (`0xBFC05400`) |
| 1 | `mbrcf091.bin` (first 512 B) | `0xB4062800` (SRAM) | loads stage 2 from one of up to 4 boot copies; on failure, hands the error to the boot ROM's recovery code |
| 2 | `mbrcf091.bin` (rest) | `0xB4062A00` | checks the BDIR; runs `startup.bin`; sets up DRAM and the TLB; resumes from standby if it can; loads `storage.bin` and BREC |
| 3 | `brecf03.bin` | `0xC3080000`, entry `0xC3083EDC` | starts the NAND driver; loads `welcome.bin` (which loads `lcd`, `fb` and the `TEST16.BIN` font); checks power and boot keys (`shutoff.bin`, `key.bin`); shows the logo; loads `syscfg.sys` and `sm.drv` |
| 3a | `storage.bin` | `0xC30A0000`, entry `0xC30A0288` | NAND storage driver used by MBREC and BREC |
| 4 | `syscfg.sys` | `0xC0000000`, entry `0xC0001400` | µC/OS-based kernel (see below), started with `a0 = boot2kernel_info`; then the `*.ko` modules and `init.exe` at `0x79000000` |

`ADFUS.BIN` (USB recovery, `0xC0000000`), `HWSC` (`0xC2000000`), `FWSC` (`0xC3080000`) and
`RCSL` (`0xC1000000`) are used only by the PC upgrade tool in ADFU mode, not in a normal boot.

## Kernel (`syscfg.sys`)

- **Base `0xC0000000`** (kseg2, mapped by the TLB). 2,945 of 3,405 `jal` targets land on function prologues.
- Mostly built with optimisation (GCC 3.4, delay slots filled, no frame pointer), including µC/OS-II and zlib. Only some of Actions' own files are built without it (frame pointer `s8`). An earlier version of these notes said the whole kernel was unoptimised; that was wrong.
- **1,046 functions** (an earlier count of about 950 missed leaf functions, functions reached only by `j`, and functions ending in a branch); **all are named**, most with names we chose from what the code does. How they were named is under [Naming the kernel](#naming-more-kernel-functions); the second naming pass, by subsystem, is in [`ff_fw_kernel.md`](ff_fw_kernel.md).
- The RTOS is **µC/OS-II V2.52** (`OSVersion` returns 252), with Actions' additions.
- Contains zlib 1.2.3 (`inflate`/`deflate`), an ELF module loader (`../binfmt_elf.c`: `parse_module`, `load_elf_binary`, demand paging in `handle_page_invalid`), an archive parser (`../act_tar.c`), a VFS (`../vfs/*.c`), a malloc, and a GDB stub (`../src/gdb_stub.c`).
- Debug prints use `printk("<lvl>-%s,%d,%s--- …", __FILE__, __LINE__, __func__)`.
  `tools/printk_names.py` reads these to name **59 functions** automatically.

### Naming more kernel functions

**How many functions there are.** About **950**. There are 946 well-formed function starts: 774 `addiu sp,sp,-N` prologues, plus `jal` targets, API-table entries and function pointers. Each start is checked to follow a `jr ra`, an unconditional jump or padding. A few leaf functions without a stack frame sit inside other ranges, such as zlib's `zlibVersion` … `zcfree`, so the true number is slightly higher.

**Corrections to earlier notes.**
- **Optimisation:** most of the kernel is optimised: delay slots are filled and there's no frame pointer. That includes µC/OS-II and zlib. Only some of Actions' own files are built without optimisation (`s8` frame code at `0xc00014ac`, `0xc00025e8` …).
- **Function order:** with GCC 3.4, `-O2` turns on unit-at-a-time compilation, which doesn't keep functions in source order. So address order isn't evidence here.

**Methods**
1. **zlib 1.2.3 by matching against a reference build.**
   - **Reference:** zlib 1.2.3 was compiled for mipsel at `-O2` with GCC 12. Its sizes match the kernel's closely: `inflate` is 1,629 instructions against 1,556.
   - **Scoring:** each function was compared on things that don't depend on the compiler: struct field offsets in loads and stores, constants, shift amounts and size. Pairs were assigned greedily one to one.
   - **Checks:** the result was checked against the call graph, and two weak matches (`zError`, `compressBound`) were dropped. The remaining gaps were filled by reading the code:
     - `adler32` divides by 65521 through the reciprocal `0x80078071`;
     - `inflateReset` stores `dmax = 32768`;
     - `zlibVersion` returns "1.2.3";
     - `zError` indexes `z_errmsg[2 - err]`;
     - `zcalloc`/`zcfree` call `kmalloc(…, 208)`/`kfree`.
   - **Result:** 56 zlib functions.
2. **µC/OS-II by reading the code.** This kernel's µC/OS is V2.52 (`OSVersion` returns 252; found in the second pass), with Actions' additions (an `OSEventTbl`-style wait list, `OSQPostByPrio`, `OSTaskCreateForLibC`). Matching against the current 2.93 release scored badly, and propagating along call order was unreliable. So each name below was confirmed by reading the function:
   - `OS_EventTaskWait`, `OS_EventTaskRdy`, `OS_EventTO`, `OS_EventWaitListInit`, `OS_TCBInit`;
   - `OS_FlagBlock`, `OS_FlagTaskRdy`, `OS_FlagUnlink`;
   - `OSIntExit`, `OSTimeTick`, `OSStart`, `OSStartHighRdy`, `OSInit`;
   - `OSTaskStkChk`, `OSTaskNameGet`, `OSTaskNameSet`.

   Error codes 12 (`OS_ERR_PNAME_NULL`) and 42 (`OS_ERR_PRIO_INVALID`) match µC/OS-II's `ucos_ii.h`. The same code locates 14 µC/OS globals. `OSUnMapTbl` and `OSMapTbl` were checked against their standard contents. The others are `OSRdyGrp`, `OSRdyTbl`, `OSTCBCur`, `OSTCBList`, `OSTCBFreeList`, `OSTCBHighRdy`, `OSRunning`, `OSLockNesting`, `OSIntNesting`, `OSTime`, `OSPrioCur` and `OSPrioHighRdy`.
3. **`__func__` strings.** 16 functions pass their own name to `printk` (`remote_io_mkdir`, `free_pages`, `add_partition`, `blkdev_init` …). The earlier printk pass missed them because they weren't in its function list.
4. **Syscall stubs.** User-side stub symbols name five unnamed MOD1 API entries: `sys_mem_free`, `sys_get_max_free`, `system_codecheck`, `get_ddr_prio` and `set_ddr_prio`. The stubs call MOD1 `0x3c`/`0x3d` `malloc_dma`/`free_dma`. The kernel's export table calls the same functions `kmalloc`/`kfree`, and those names are kept.

**Count:** 107 new symbols: 93 functions and 14 data. 67 are confirmed and 40 likely. Named kernel functions go from 271 to **364 of about 950 (38%)**.

Sources:
- zlib 1.2.3 source (tag `v1.2.3`): <https://github.com/madler/zlib/tree/v1.2.3>
- µC/OS-II (Apache-2.0 release, used for names and error codes): <https://github.com/weston-embedded/uC-OS2>
- GCC 3.4 changes (unit-at-a-time implied by `-O2`): <https://gcc.gnu.org/gcc-3.4/changes.html>
- Function order with unit-at-a-time in GCC 3.4: <https://gcc.gnu.org/pipermail/gcc-help/2008-March/076414.html>

No third-party source or compiled code was added to the repository. The reference builds stayed in the scratchpad.

### Exceptions

| Address | What |
|---|---|
| `0xC0000000` | TLB refill vector: two-level page-table walk from EntryHi |
| `0xC0000180` | general exception: `jr exception_handlers[Cause.ExcCode]` (table at `0xC004DE68`, filled by `set_except_vector` `0xC000452C`) |
| `0xC0020BD0` | syscall handler (ExcCode 8) |
| `0xC0020C84` | TLB load/store fault handler (ExcCode 2, 3) |

### Syscall dispatch

```
syscall_handler:                         # 0xC0020BD0
    save Status; clear EXL/IE
    table = api_tables[(v1 >> 16) - 1]   # api_tables at 0xC0000300, 32 slots
    EPC   = table[v1 & 0xFFFF]
    restore Status; eret                 # lands in the function, caller's ra intact
```

- `api_tables_init` (`0xC00070FC`) points all 32 slots at a 100-entry table of
  `default_null_syscall_handle` (`0xC0007094`). That function prints "NULL syscall… Maybe the
  module exporting the syscall not loaded!" and returns -203.
- `api_install(slot, table)` (`0xC0006F94`) is also syscall `0x00010028`, which is how
  modules publish their APIs. `api_uninstall` is at `0xC0007014`.

| MOD | Registered by |
|---|---|
| 0x01 | kernel, table `0xC0040998` |
| 0x02 | kernel, table `0xC0040450` |
| 0x03 | `gui.so` |
| 0x06 | `libc_fs.so` |
| 0x07 | `libc_sys.ko` ([notes](ff_fw_modules.md)) |
| 0x08 | shared plugin slot: whichever emulator core (`libsfc`, `libp1`, `libm1`, `libgb1`, `libg1`, `libf1`, `libsg1-3`) or media engine (`libmmm*`) is loaded |
| 0x09 | `sqlite.so` |
| 0x0a | `mnavi.so` |
| 0x0b | `playlist.so` |
| 0x0c | `mlang.so` |
| 0x0d | `style.so` (hidden disk, [notes](ff_fw_syslibs.md)) |
| 0x11 | `apconfig.so` |
| 0x12 | `applib.so` (hidden disk) |
| 0x13 | `commonui.so` (hidden disk) |
| 0x15 | `libsound.so` |
| 0x16 | `libalc.so` |
| 0x18 | `libmmmid.so` |
| 0x17 | `fusion.so` (hidden disk) |
| 0x1a | `mfp.ko` |
| 0x1b | `ipp.so` |

Who registers MOD 0x04, 0x05, 0x0e–0x10, 0x14 and 0x19 is not known yet. They may be
modules that aren't in this firmware, or that register in a different way.

## Graphics

`tools/actions_pic.py` decodes both picture formats:

- **Raw pictures** (`boot_pic.bin`, `lock_pic.bin`, `lpow_pic.bin`, `upg_pic.bin`): a 32-byte header `{checksum, width, height, bytes_per_pixel = 2, data_len}`, then RGB565.
- **Layouts (`.sty`) and strings (`.str`):** decoded by `tools/actions_sty.py` and
  `tools/actions_str.py`; formats, the FNV-0 name hash and the unused pictures and strings are in
  [`ff_fw_resources.md`](ff_fw_resources.md).
- **`.res` resource files** on the hidden disk: `"RES"` magic, `u16 count`, 16-byte entries `{u32 offset, u16 length, u8 type, char name[9]}`. A picture entry is `{u16 w, u16 h, u32 zlib_len}` + zlib data: type 7 = RGB565, type 8 = RGB565 + 8-bit alpha.

The hidden disk is plain FAT32 (`mtools`: `mcopy -s -i HideDsk.img ::/ out/`). Every file in the
package and on the hidden disk (1,017 rows) is listed with what uses it in
[`ff_fw_inventory.md`](ff_fw_inventory.md) and [`ff_fw_inventory.tsv`](ff_fw_inventory.tsv). The UI theme is named
`s480272_style_1`, but the full-screen pictures are 800×480.
