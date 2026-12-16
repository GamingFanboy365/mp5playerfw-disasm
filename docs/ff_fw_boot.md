# ff.fw: boot chain

This is traced from the disassembly. The labelled listings are in `disasm/ff_fw/`, and
the symbol names come from `ff_fw_symbols.tsv`.

How sure each statement is:
- **No mark:** read directly from the code.
- **Likely:** a reasonable reading of what the code does.
- **Unknown:** written as such.

## NAND layout

The upgrade database's `BOOT()` script lays out the boot area like this. All sector
numbers count from the start of one copy.

| Sectors | Contents |
|---|---|
| 0 | MBREC stage 1 (512 bytes). Bytes 500/504 are ID words; 508 is a checksum (32-bit word sum of bytes 0–507, plus `0x1234`) |
| 1–15 | MBREC stage 2. `afinfo.bin` is copied in at `+0x1C00`, which is `0xB4064400` once loaded. The last 2 bytes hold a 16-bit sum |
| 16–17 | BDIR: 32 entries of `{name[12], type, rsv[3], load_addr, sector, length, checksum}`. Then `dirschecksum` at byte 1012, `BrecFileLength` at 1016, `brecchecksum` at 1020 |
| 18… | boot files, each padded to 1 KB |

The boot area is stored **up to 4 times**. MBREC stage 1 and stage 2 both fall back to
the next copy if a checksum fails.

### Boot file types

These are the BDIR `type` values. They come from the `FWIM_N`/`FWIM_S` tables in the
upgrade database.

| Type | File | Loaded by |
|---|---|---|
| 0 | `brecf03.bin` | MBREC |
| 1 | `welcome.bin` | BREC |
| 2 | `card.bin` | `upg.bin` (card upgrader) |
| 3 | `storage.bin` | MBREC |
| 5 | `upg.bin` | BREC, when booting fails |
| 6 | `upg_lcd.bin` | BREC, when booting fails |
| 8 | `lcd.bin` | `welcome.bin`, `upg_lcd.bin` |
| 9 | `startup.bin` | MBREC |
| 10 | `fb.bin` | `welcome.bin` |
| 12 | `shutoff.bin` | MBREC and BREC |
| 13 | `key.bin` | BREC |
| 14 | `TEST16.BIN` (16-pixel ASCII font, [decoded below](#the-boot-font-test16bin-type-14)) | `welcome.bin`, `upg_lcd.bin` |
| 22 | `mfp.bin` | BREC: `brec_boot_main` calls a helper (`0xC3081F34`) that loads and runs it, then applies `mfp_cfg.bin`/`gpio_cfg.bin` (see [`ff_fw_inventory.md`](ff_fw_inventory.md)) |
| 28 | `rr_nfin.bin` (NAND read-retry table, only added when the NAND needs it) | BREC (`load NAND_RR_INDEX`) |

The boot drivers call each other through a small API table in BREC
(`brec_api_dispatch`, `0xC3080E00`). Each stub sets `v1 = group << 4 | func`.
- **Group 0** belongs to BREC itself:
  - function 1 is `brec_load_boot_file`
  - function 13 is `welcome_cmd`
  - function 14 shows `upg_pic.bin`
  - function 15 is `sysparam_read`
- **Group 3** is `storage.bin`.
- **Group 13** is `key.bin`.

## Stage 0: boot ROM (`0xBFC00000`)

The ROM itself isn't in the firmware. Here is what the next stages expect from it:
- a NAND read routine at `0xB4060400`;
- NAND details at `0xB406000C`–`0xB4060025`;
- a chip ID byte at `0xBFC00012`, with a revision byte at `0xBFC00008`;
- recovery code at `0xBFC05400`.

It loads sector 0 to `0xB4062800` (on-chip SRAM) and jumps to it.

## Stage 1: `mbrec_stage1` (`0xB4062800`)

1. Writes 1 to `0xB001801C`. BREC later writes `0x35` there to force a reset, so this
   is probably the watchdog.
2. Sets the stack to `0xB4067F00`. Copies the NAND details into the NAND controller
   (`0xB0280008`) and into SRAM.
3. Reads the rest of the first MBREC block (7 or 14 more pages, depending on page
   size) with the ROM routine.
4. Reads the 7,680 bytes of stage 2 to `0xB4062A00`. It tries up to 4 copies.
5. Calls `mbrec_stage2` with the number of copies left.
6. If that returns, which only happens on failure, it saves the error code at
   `0xB4067FFC`, then copies 8,188 bytes of boot-ROM code from `0xBFC05400` to
   `0xB4066000` and jumps there. Error codes `0x2000000x` come from MBREC and
   `0x30000001` from BREC. **Likely:** that ROM code is the USB recovery mode (ADFU),
   since BREC prints "NOW ENTER ADFU" just before taking this path.

## Stage 2: `mbrec_main` (`0xB40635E0`)

1. Copies 128 bytes of boot parameters and sets bits in `0xB000001C`. Reads the NAND
   geometry (`read_nand_geometry`). On chip ID 9 with revision below 67, it changes
   one bit in `0xB0000020`.
2. **BDIR:** reads sectors 16–17 of the current copy and checks `dirschecksum`. On a
   mismatch it moves to the next copy, up to copy 3; error `0x20000008` if none work.
3. **`startup.bin` (type 9):** loads it to `0xB4064E00` and calls it with
   `afinfo + 0x290` (`0xB4064690`), which is the GPIO pin table. Error
   `0x20000006`. The file names pins `SPEAKER_ON` and `LED_POW`. **Likely:** it sets
   the speaker and power LED.
4. **Shutdown check:** if bit 16 of `0xB0000020` is already set, it loads `shutoff.bin`
   (type 12) and calls it with mode 1. If that returns non-zero, it calls it again
   with mode 2. Error `0x20000004`. Otherwise it sets bit 16 and adjusts
   `0xB0000014`.
5. **`dram_init`:**
   - empties the TLB and sets up the caches (16 KB, kseg0 cacheable);
   - sets up the clocks;
   - programs the DRAM controller at `0xB0230000` with values from `afinfo`.
   Error `0x20000002`.
6. **Standby resume** (when bit 23 of `0xB000001C` is set; **likely**, this means DRAM
   was kept powered):
   - `map_kernel_tlb` is passed `afinfo + 0x60`, a memory-layout block, and pins TLB
     entries 0–2 from it:

     | Entry | Virtual address | Physical address |
     |---|---|---|
     | 0 | `0xC0000000` | `afinfo + 0x100` |
     | 1 | `0xC1800000` | `afinfo + 0x108` |
     | 2 | `0x10000000` | `0`, as two 64 MB pages |

     It then sets Wired = 3.
   - If the word at `0xA0000290` points to a block that starts with `0xAA5555AA`, it
     restores the CPU registers (Status, Config, Cause, EBase, IntCtl, EPC, Count,
     Compare) from that block and jumps back into the sleeping kernel. Nothing is
     reloaded.
7. **`storage.bin` (type 3):** loads it to `0xC30A0000`. Error `0x20000007`.
8. **BREC (type 0):** loads it to `0xC3080000`. Error `0x20000003`. Then it calls
   `clock_setup` and jumps to `0xC3083EDC` with a parameter block:

   | Offset | Value |
   |---|---|
   | +0 | next free TLB index |
   | +4 | MBREC stage-2 address (so `afinfo` is at +0x1A00 from it) |
   | +8 | which boot copy was used (0–3) |
   | +12 | NAND page size in sectors |
   | +16 | `storage.bin` entry point |
   | +20 | `boot_map_memory` callback |

### `load_boot_file(type)`

1. Finds the BDIR entry with that type.
2. Reads its first sector to get the 16-byte header `{image_end, bss_end, load_base,
   entry}`.
3. Calls `boot_map_memory` to get memory for it.
4. Reads the whole file and checks the 32-bit word sum against the BDIR checksum.
5. Clears `.bss` (`image_end` to `bss_end`) and returns `entry`.

### `boot_map_memory(type, …, sectors)`

| Type | What it gives |
|---|---|
| 9, 12 | fixed SRAM at `0xB4064E00` (`startup.bin` and `shutoff.bin` share it) |
| 16 | the kernel region at `0xC0000000`: physical address from `afinfo + 0x100`; the size at `afinfo + 0x104` must be 512 KB or less |
| 17 | the `sm.drv` region at `0xC1800000`: physical address from `afinfo + 0x108`; the size at `afinfo + 0x10C` must be 320 KB or less |
| 18–21 | DRAM taken from a free list, returned as a kseg0 address with no TLB entry (BREC's 4 MB heap uses type 18) |
| others | DRAM taken from the free list and TLB-mapped at the file's own `load_base`, in 64 KB page pairs (TLB entries 3–15) |

## Stage 3: BREC `brec_entry` (`0xC3083EDC`)

BREC prints `[BOOT] brec_entry.c module_entry Jun  8 2012 14:58:27 283`.

1. **Setup:** saves the parameter block, prints the build line, takes a 4 MB heap
   (map type 18) and calls `storage.bin`'s entry.
2. **NAND driver:** a series of `storage_cmd` calls (each command is described in
   [`ff_fw_storage.md`](ff_fw_storage.md)). They set the boot size (from
   `afinfo + 3`, default 1024), start the NAND hardware ("nand inithw ok"), and pass
   it `afinfo` settings and the page size. If the NAND needs it, it also loads
   `rr_nfin.bin` (type 28). Failures return `0x300000xx`.
3. **`brec_boot_main`:**
   1. Loads `mfp_cfg.bin` and `gpio_cfg.bin` from the system area and applies the
      pin settings.
   2. Checks `fwinfo.bin`'s CRC ("fwinfo.bin crc err").
   3. Loads `welcome.bin` (type 1), the boot display driver. It in turn loads
      `lcd.bin` (8), `fb.bin` (10) and the `TEST16.BIN` font (14).
   4. Loads `shutoff.bin` (type 12) and calls it with mode 1. The file names pins
      `VBUS_CD` and `POW_ON`.
      - 0: carry on.
      - -1: shows `lpow_pic.bin` for a second ("show low pwer pic"), then calls
        `shutoff.bin` with mode 2, presumably to power off. **Likely:** -1 means
        the battery is low.
      - any other value: "enter shutoff", then mode 2.
   5. **`check_boot_mode`:**
      - **Standby wake:** if `sysparam[256]` is 1, it calls `shutoff.bin` with mode 3.
        If that returns 0, it prints "Standby_ONOFF_CTL_WK" and "RunModeTest :ENTER
        POWER OFF" and powers off.
      - **Register `0xB0018000` bits 7–8:**
        - 3: ADFU (`0x30000001`).
        - 1: run mode 2 (stub mode, see stage 4).

        The datasheet calls these bits `TEST` (which test clock goes to the RTC test
        pad). They live in the RTC's always-powered domain, so they survive a reset.
        No code in this firmware sets them: every write to `RTC_CTL0` in the kernel,
        `rtc.ko` and `alarm.ko` keeps bits 7–8 as they were. **Likely:** a PC tool or a
        factory test sets them.
      - **Otherwise** it loads `key.bin` (type 13) and asks it for a boot key:

        | Key result | Effect |
        |---|---|
        | -1 (**Volume +** held, or the hardware check failed) | "NOW ENTER ADFU": returns `0x30000001` to MBREC, which drops into the boot ROM's recovery code |
        | 2 (**Volume −** held) | "WILL ENTER STUB": run mode 2, the kernel's USB debug mode (see stage 4) |
        | 3 (`KEY_LOCK`, which nothing produces) | "NOW ENTER LOCK": shows `lock_pic.bin` for a second, calls `shutoff.bin` mode 2, run mode 3 |
        | 100 (`KEY_RESERVED_MAX`, which nothing produces) | "WILL DISABLE_KERNEL_PRINT": sets bit 1 of `init_param`, which turns off kernel logging |
        | anything else | normal boot |

        How `key.bin` reads the buttons, and its hardware check, are described in
        [`ff_fw_keys.md`](ff_fw_keys.md).
   6. Sets clock registers and takes 10 readings with `c3089990`. **Unknown:** what
      is being read.
   7. Prints `disp_inited_in_boot`. If it's 1, it shows `boot_pic.bin` (the boot
      logo).
   8. **`load_kernel_images`:** `syscfg.sys` (map type 16, `0xC0000000`) and `sm.drv`
      (type 17, `0xC1800000`), from the system area. If either fails, the error becomes
      `0x50000012`/`0x50000013` and BREC takes the failure path below.
   9. **`check_boot_copies`:** checks every copy's MBREC stage 1, stage 2 and BREC
      checksums.
   10. **`repair_boot_copy`:** runs if MBREC had to use copy 1–3.
       **Likely:** it rewrites the damaged copies from the good one.
4. **`jump_to_kernel`:**
   1. Reads MBREC sectors 14–15 (1 KB) into `boot2kernel_info` (`0xC308E210`).
   2. Stops the NAND driver and sets Wired = 3.
   3. Records the boot logo's physical address so the kernel can keep showing it.
   4. Prints "copy param for kernel, and go...".
   5. Jumps to **`kernel_entry` (`0xC0001400`)** with `a0 = boot2kernel_info`.

### Failure path

Errors of the form `0x50xxxxxx` come from `brec_boot_main`. For these, BREC:
1. writes the number into the text `err_no = 0x........` and shows it through
   `welcome.bin`;
2. runs the card upgrader (`run_card_upgrader`): it loads `upg_lcd.bin` (type 6) and
   `upg.bin` (type 5), and `upg.bin` loads `card.bin` (type 2);
3. if the upgrade works, prints "upg success, reset", writes `0x35` to `0xB001801C`
   and waits for the reset;
4. if not, prints "upg err %d" and returns to MBREC, which falls back to the boot ROM
   (see stage 1).

## Stage 4: kernel (`syscfg.sys`)

### What BREC hands over: `boot2kernel_info`

BREC fills a 1,048-byte block at `0xC308E210` and passes its address in `a0`. The
kernel copies it to `boot_info` (`0xC004D9C0`) in `save_boot_info`. Offsets below
are from the start of the block.

| Offset | Name used here | Set by BREC from | Kernel use |
|---|---|---|---|
| +0 | crystal flag | `sysparam[207]` | 0: switch the RTC's 32 kHz clock to the external crystal (`RTC_CTL0` bit 5 = 1). Not 0: use the built-in oscillator |
| +1 | run mode | the boot checks in stage 3 | see the table below. Read with `get_run_mode` (syscall `0x00020057`), changed with `set_run_mode` (`0x00020058`) |
| +2 | USB print | `sysparam[208]` | picks the debug set-up below |
| +4 | `afinfo` | MBREC sectors 14–15 | a full copy of the 1 KB `afinfo` block |
| +0x64 | memory layout | `afinfo + 0x60` | read by `mem_init` (`0xC0045660`) |
| +644 | `init_param` | `afinfo + 0x280`; BREC sets bit 1 | bit flags, below |
| +648 | stub settings | `afinfo + 0x284` | bit fields passed to the debug set-up |
| +1028 | boot logo | BREC | physical address of the logo, so the kernel can keep it on screen |
| +1040, +1044 | readings | BREC step 6 | pointers to two 80-byte arrays (10 readings of 8 bytes). The kernel copies them to `chipid_buf` (`0xC004D920`, a name from the kernel's export table) and `0xC004D970` |

### Run mode (+1)

| Value | Set when | What the kernel does |
|---|---|---|
| 0 | normal boot | normal start-up, unless USB print is on (below) |
| 1 | nothing in BREC sets it | same as 2 |
| 2 | **Volume −** held, or `RTC_CTL0` bits 7–8 = 1 | **USB debug mode** (below) |
| 3 | the lock screen (unreachable, see [`ff_fw_keys.md`](ff_fw_keys.md)) | no special handling found: the kernel boots normally |
| 11 | nothing sets it | `mem_init` stops in an endless loop. **Likely** a leftover test value |

### `init_param` (+644)

Read in `kernel_init` (`0xC0002E74`).

| Bit | Effect |
|---|---|
| 0 | turns on `resource_monitor` (`0xC004F23C`) |
| 1 | clears `serial_print_enable` (`0xC00483F8`): kernel logging off. BREC sets this for key result 100 |
| 2 | with run mode 1 or 2, calls `set_uview_mode(0, 0x30000)`. **Unknown** what that mode is |
| 3 | sets a flag at `0xC0048414` that the `OSSem*` functions check. **Unknown** what for |

### USB debug mode

`StartTask` (`0xC0011E94`) checks the run mode before it loads any driver.

**Run mode 1 or 2:**
1. Splits the stub settings word (+648) into fields (bits 12–15, bits 8–11 and the low
   byte) and applies them with `stub_config` (`0xC002EC40`).
2. Makes `/mnt/remotedisk` and mounts it with the file system type `remote_io`.
3. Starts the debug link with `stub_start` (`0xC002EAC0`): mode 0 if USB print is
   off, otherwise mode 2.
4. Calls `install_stub(1)`, which sets `stub_installed` (`0xC00493E4`), and then
   carries on with the normal boot with interrupts off until the scheduler starts.

**Run mode 0 with USB print on** (word 0 of the block & `0xFFFF00` = `0x10000`):
prints "into usb_printf", mounts `/mnt/remotedisk` the same way and starts the link in
mode 1.

**What the link is:** the kernel contains a USB device driver whose strings are
"Actions", "USB-2-Serial", "ATD Tools", "Gadget Stub and Serial", "gs_serial" and
"gs_stub". With the `gdb_stub.c` code next to it (`gdb_get_mem`, `gdb_set_mem`, "get
command"), this is **likely** a USB serial link to a PC tool ("ATD Tools") that carries
a GDB debugger, the kernel log and a remote disk. Which of modes 0–2 carries what isn't
traced; **likely** mode 1 is the log only, and 0 and 2 add the debugger.

**Other modules that check it:**
- `umonitor.ko` (the USB connection monitor) calls `get_run_mode`. In stub mode it
  prints "stub is running already, monitor do nothing" and stays out of the way.
- `pm.ko` (power management) calls `is_stub_installed`. If the stub is in, it raises a
  field in a 48-entry table to at least 11. **Likely:** this is the clock-level
  (DVFS) table, so the clocks never drop low enough to break the USB link.

### Normal start-up

`kernel_entry` at `0xC0001400`:
1. sets `gp = 0xC0049CB0` and the stack to `0xB4067F00` (SRAM, the same place MBREC
   used);
2. clears the BSS (`0xC0048CC0`–`0xC0053000`) and runs `save_boot_info`;
3. runs `kernel_init` (exception vectors, the syscall API tables, the `init_param` bits
   above, `mem_init`);
4. calls `StartTask`, which loads `mfp.ko`, `pm.ko`, `rtc.ko` and `libc_sys.ko`, asks for
   the uart, timer, counter and nand drivers, and prints "OSStart, go ...".

The kernel then loads the rest of the `*.ko` modules and `init.exe` (`0x79000000`) from
the system area. More on the kernel itself is in [`ff_fw.md`](ff_fw.md#kernel-syscfgsys).

## The boot font: `TEST16.BIN` (type 14)

Decoded from the text-drawing code in `upg_lcd.bin` (`0xC05002C4`) and `welcome.bin`
(`0xC0220090`). Tool: `tools/boot_font.py` (dump, glyph sheet, sample text).

| Item | Value |
|---|---|
| Size | 4,224 bytes = 128 records of 33 bytes |
| Index | the character code: record *n* is at offset `n × 33` |
| Character set | ASCII. Glyphs exist for the 95 printable codes `0x20`–`0x7E`; codes 0–31 and `0x7F` are empty |
| Record | 32 bitmap bytes, then **1 width byte** (byte 32). The width is also the advance; there is no extra spacing |
| Bitmap | rows of `ceil(width / 8)` bytes, most significant bit = leftmost pixel; only `width` bits of each row are used |
| Height | 16 rows. Glyphs up to 8 pixels wide use 1 byte per row, so their last 16 bytes are padding (all zero in this file); wider glyphs use 2 bytes per row |
| Widths | 2–14 pixels (proportional): `i` and `l` are 2, digits 8, `W` and `%` 14 |
| Drawing | set bits become `0xFFFF` (white) in the RGB565 frame buffer, which is cleared to black first |

**`upg_lcd.bin`** (the card upgrader's display) sets the font parameters to
`{record size 33, height 16}` (`0xC05008A8`–`0xC05008C0`), which matches the file. It
adds up the widths of a line and centres it. Its strings are "upgrade:000%
waiting......", "upgrade:000%  ok!" (the digits are filled in at run time) and "update
err ".

**`welcome.bin`** (the boot display) sets `{record size 129, height 32}`
(`0xC022007C`), the layout of a 32×32-pixel font with 4 bytes per row. That doesn't
match `TEST16.BIN`. With a 129-byte stride, only codes 0–31 (all blank) fall inside the
4,224-byte file. **Likely:** `welcome.bin` was built for a 32-pixel font, and on this
device any text it draws (BREC's "err_no = 0x........" message) comes out as garbage
or nothing. This hasn't been tested on hardware.

Images: `wiki/ATJ2279B_ff_TEST16_glyphs.png` (all 95 glyphs, labelled with code and
width) and `wiki/ATJ2279B_ff_TEST16_sample.png` (the upgrader's strings as
`upg_lcd.bin` would draw them, plus an `err_no` line rendered correctly).

Source for the ASCII range: [Wikibooks ASCII table](https://en.wikibooks.org/wiki/Template:ASCII-table).

## Not traced yet

- What `shutoff.bin` modes 1–3 actually test, beyond the pin names.
- What the stub settings fields mean. (Settled since: BREC itself loads `mfp.bin`, type 22; and
  of the debug link's modes, 0 carries the debugger, 1 the log and 2 both, with the remote disk
  riding on the debugger's File-I/O calls. See [`ff_fw_kernel.md`](ff_fw_kernel.md#usb-debug-link).)
- What BREC's 10 readings (step 6) measure.
- The meaning of `afinfo`'s fields beyond the offsets used above. The `afinfo.bin` in
  the firmware is an empty (all-zero) template. The upgrade tool's `AFINFO()` script
  fills it in when it writes the NAND, so the real addresses and sizes aren't in the
  firmware file.

## Background

- MIPS32 address space: kseg0 (`0x80000000`) and kseg1 (`0xA0000000`) map straight
  to physical memory, cached and uncached. kseg2 (`0xC0000000` and up) goes through
  the TLB. This is why MBREC has to set up TLB entries before anything at `0xC…` can
  run. Sources: [MIPS32 Privileged Resource Architecture](https://www.ece.lsu.edu/ee4720/mips32v3.pdf),
  [FreeBSD `cpuregs.h`](https://web.mit.edu/freebsd/head/sys/mips/include/cpuregs.h).
- `RTC_CTL0` (`0xB0018000`): bit 5 `CKSS1` picks the 32 kHz clock source (external
  crystal or built-in), bits 7–8 `TEST` pick a test clock for the RTC test pad, bit 11
  `RST` resets the RTC. Source: [ATJ227X Datasheet v1.0](http://pulkomandy.tk/ATJ227x/Datasheets/ATJ227X_Datasheet_V1.0_101126.pdf),
  section 9.1.7.1.
