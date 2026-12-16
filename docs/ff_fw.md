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
`sm.drv`) are raw MIPS code without an ELF header. Their load addresses are still to be found.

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

Next: find the kernel's dispatch table so each `MOD` can be tied to the module that exports it.

### Notable contents

- **Emulators:** `libsfc.so` (SNES), `libp1.so` (PlayStation, needs `SCPH1001.BIN`),
  `libm1.so` (Mega Drive, `mdLoadRom`), `libgb1.so`, `libg1.so` with `g1_bios.dat`
  (16 KB ARM code, likely GBA), `libsg1-3.so`, `libf1.so`, `mv1_bios.dat` (ZIP of
  Neo Geo BIOS ROMs). There are key-map files for `ps`, `gba`, `sfc`, `cp1`, `nes`, `md` and `gb1`.
  The BIOS files are copyrighted and are never committed.
- **Media:** audio decoders `ad*.so`, players `ap*.so`, encoders `ae*.so`, video
  demuxers `avd_*.so`, video decoders `vd_*.so` (H.264, RV, WMV, VP6, XviD), and the
  Hantro hardware video decoder driver `hantro.ko`.
- **Apps** (`APM_ADD_DIR`): music, video, photo, ebook, radio, recorder, camera,
  browser, calculator, calendar, dictionary, emulator, launcher and others, installed into `\apps` on the hidden disk.

## Disassembly

```bash
tools/disasm_elf.sh out/FWIM disasm/
```

This needs `binutils-mipsel-linux-gnu`. GNU objdump gives the right `jal` targets;
`llvm-objdump` 18 drops the top 4 bits. Listings of all 136 ELFs come to about 117 MB,
so only finished or annotated modules are committed under `disasm/ff_fw/`:

| Module | Status |
|---|---|
| `init.exe` (`0x79000000`, entry `0x7900131c`) | raw listing committed |
