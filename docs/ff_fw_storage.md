# ff.fw: `storage.bin`, the boot-time NAND driver

`storage.bin` is boot file type 3. MBREC loads it to `0xC30A0000`, and BREC uses it to
read and write NAND until the kernel takes over. It holds a full flash translation
layer (FTL), not just a page reader. The labelled listing is
`disasm/ff_fw/storage.bin.S`; the names come from the module's own log messages and from
the code.

How sure each statement is:
- **No mark:** read directly from the code or the data files.
- **Likely:** a reasonable reading of what the code does.
- **Unknown:** written as such.

## Layout

| Address | What |
|---|---|
| `0xC30A0000` | header `{image_end 0xC30C2E70, bss_end 0xC30C3848, base, entry 0xC30A0288}` |
| `0xC30A0010` | `storage_boot_cfg`: word +4 is the boot page size in sectors (default 4) |
| `0xC30A0024`, `0xC30A0034` | two boot zones: `{?, first block, last block, count}` = blocks 0–3 and 4–7. **Likely** the MBREC copies and the BREC copies |
| `0xC30A0060` | `lower_page_table`: 128 bytes, `55 AA` then zeros in the image (see read retry below) |
| `0xC30A00F8` | pointers to the driver's globals, `nand_info` (`0xC30C30D4`) first |
| `0xC30A0288` | `storage_entry`: registers `storage_dispatch` as BREC API group 3, function 0 |
| `0xC30C30D4` | `nand_info` (BSS): the chip geometry and flags, filled by command 14 |

The module calls back into BREC through the group-0 API stubs at `0xC30C163C`:
0 register, 1 load boot file, **2 malloc, 3 free**, 10 printf, 12 (called between NAND
command steps; **likely** a short delay). Command 2 is called with a byte count and its
result is checked for NULL; command 3 is called with those pointers. BREC's own table
agrees: it fills slot 2 with `malloc` (`0xC3084B9C`) and slot 3 with `free`
(`0xC3084C50`) at `0xC3084CE0`.

## Commands (`storage_dispatch`, `0xC30A18F8`)

BREC calls `storage_cmd(cmd, a, b, c, arg5, arg6)`. The dispatcher switches on `cmd`
(0–23, table at `0xC30C19A0`); anything else returns 255.

| Cmd | Function | What it does | BREC uses it in |
|---|---|---|---|
| 0–4, 18, 23 | `boot_area_op(cmd, a, b, arg5)` | operations on the boot blocks, below | `check_boot_copies`, `repair_boot_copy`, `brec_load_boot_file`, `jump_to_kernel`, `brec_entry` |
| 5 | `ftl_mount` | allocates and loads the FTL tables | `brec_entry` (error `0x30000007`) |
| 6 | `storage_close(c)` | flushes, then hands the driver state to the kernel (below) | `jump_to_kernel` |
| 7 | `ftl_read(c, arg6, arg5)` | logical read: start sector, count, buffer | `sysparam_read`, `welcome_cmd`, `lfi_load_file`, `check_fwinfo`, `brec_boot_main` |
| 8 | `ftl_write(c, arg6, arg5)` | logical write | the same callers; `lfi_load_file` writes a flag back into a file header |
| 9 | `ftl_flush` | writes cached FTL state back | after writes |
| 10 | `scan_bad_blocks` | prints "%d ------ %d is a BadBlock!" for each bad block | not used |
| 11 | `build_zone_tables` | checks the zone tables of each die and rebuilds them if needed ("Need rebuild zonetbl") | `brec_entry` (error `0x30000017`) |
| 12 | `get_disk_info(arg5)` | fills 24 bytes: total physical sectors, sectors per block, sectors per page, usable sectors, and two more counts (**Unknown** meaning) | not used |
| 13 | `nand_init_hw` | pad drive strength ("PAD_DRV0"), NAND clock source, controller reset | `brec_entry`, followed by "nand inithw ok" |
| 14 | `scan_nand_storage(arg5)` | copies a 128-byte chip record, reads each chip's ID and sets up `nand_info` (below) | `brec_entry` (error `0x30000016`) |
| 15 | | writes a 4-byte version: `F003`, or `SF03` when flag bit 4 is set | not used |
| 16 | `get_boot_geometry(arg5)` | boot page size and pages per block; re-selects the ECC setup when the boot ROM ID byte at `0xBFC00012` is 16 or 19 | called by command 6 |
| 17 | | none (returns 255) | |
| 19 | | installs a 128-byte page table from `arg5` | `brec_entry`, with `arg5 = 0xB4066200` |
| 20 | `set_boot_page_size(arg5, c)` | sets the boot page size; without `c` it caps it at 16 sectors ("need chang to 8KB in Brom read case") | `brec_entry`, after "nand boot's page size 0x%x in sectors" |
| 21 | | copies a 512-byte read-retry record and installs its page table | `brec_entry`, with the loaded `rr_nfin.bin` |
| 22 | | returns flag bit 19 of `nand_info`: does this chip need read retry? | `brec_entry` |

BREC's first call is command 24, which this driver doesn't have, so it gets 255. BREC
ignores the result.

### BREC's start-up order

1. cmd 24 (ignored), cmd 13 (hardware init, "nand inithw ok").
2. cmd 14 with the 64-byte chip record from `afinfo + 416` and the word at
   `afinfo + 384`.
3. cmd 20 (boot page size), cmd 0 (boot-zone set-up).
4. cmd 22. If the chip needs read retry: cmd 19 with `0xB4066200`, then load boot file
   type 28 (`rr_nfin.bin`; "load NAND_RR_INDEX err" if it's missing) and pass it with
   cmd 21.
5. cmd 11 (zone tables), cmd 5 (mount), then `brec_boot_main` reads files with cmd 7.

**Unknown:** what is at `0xB4066200`. MBREC copies 8,188 bytes of boot-ROM code to
`0xB4066000`, so this may be a default page table from the boot ROM, which isn't in the
firmware.

### Boot-area operations (`boot_area_op`, `0xC30A0750`)

These run with the boot settings swapped in: the boot page size (at most 16 sectors) and
a separate ECC setup, then restore the normal ones.

| Op | What it does |
|---|---|
| 0 | works out how many blocks one boot copy needs and fills the boot-zone counts |
| 1 | nothing |
| 2 | read one boot page (`boot_read_page`) |
| 3 | write one boot page (`boot_write_page`). Over 1,024 pages prints "Boot Size is overflow" and calls `panic_nand` |
| 4 | erase boot blocks from the given block, up to the zone's block count, marking blocks that fail as bad |
| 18 | check a block for the bad-block mark (`nand_bad_blk_check`) |
| 23 | `boot_op23`, a write path through `boot_phy_write`. **Unknown** use; BREC doesn't call it |

A block counts as bad when the first spare byte of its page is not `0xFF`
(`is_bad_marker`). `phy_mark_bad_block` writes the mark.

When the chip's flags have bit 19 set, the boot area uses only half of each block's pages
(a third when `+52` bit 11 is set). This matches the page tables below.
**Likely:** only the lower pages of MLC/TLC cells are used, since they're more reliable.

## Chip set-up (command 14, `scan_nand_storage`)

The upgrade tool picks the chip record. Its `STORCHIPID()` script reads the NAND ID,
finds the matching record in `NAND_ID/nfchipid.bin` (`0xFF` bytes in a record match
anything) and puts its first 64 bytes into `afinfo`. BREC passes those bytes to
command 14.

`nfchipid.bin`: a 512-byte header (`w_length 0x7700`, `b_head_length 1`, `b_type 9`,
`b_id_len 128`, `b_infolen 64`, then a merge bitmap), then **234 records** of 128 bytes:
64 bytes of parameters, then the part name. By maker (ID byte 0): Toshiba 51,
Samsung 47, Hynix 47, Micron 33, ST 23, Intel 19, SanDisk 9, ESMT 3, ATO 1, Eon 1.

How `scan_nand_storage` uses the 64 bytes:

| Record bytes | Goes to `nand_info` | Meaning | Example: H27UCG8T2ATR |
|---|---|---|---|
| 0–7 | +17… | expected chip ID | `AD DE 94 DA 74 C4` |
| 8 | +2, +3 | **likely** dies or planes per chip | 1 |
| 9 | +5 | sectors (512 bytes) per page | 16 (8 KB) |
| 10 | +22 | **likely** ECC strength in bits | 40 |
| 11 | +16 | **Unknown** | 30 |
| 12–13 | +6 | pages per block | 256 |
| 14–15 | +10 | blocks per die | 4,096 |
| 20–23 | +12 | flags. Bit 19 = needs read retry (set on every read-retry chip below). Bit 4 is set on the small-page K9F1208U0B and selects version `SF03` | `0xE00C0003` |
| 62 | | number of chip enables, 1–2 (1–4 when the top byte of the `afinfo + 384` word is set). It's 0 in the database, so **likely** the upgrade tool fills it in | |

The driver then resets each chip enable, reads 8 ID bytes with command `0x90`, and stops
with "ScanNandStorage Err - CENum ... ChipID ..." if the record is missing or the
chip-enable count is wrong.

## Read retry (`NAND_RR/rr_nfinf.bin`, boot file type 28)

Read retry re-reads a page with shifted read voltages when the ECC can't correct it. The
upgrade script `STORRR()` matches the chip ID against this file and writes the matching
512-byte record into the boot area as type 28. BREC passes it to command 21.

The file has a 512-byte header (`sNFRR_head`: `WLength 0x2C00`, header 1 sector,
`HeaderType 9`, `IdLength 512`, `Version 1`), then **21 records** of 512 bytes:

| Offset | What |
|---|---|
| `+0x000` | 8-byte chip ID (`0xFF` = any) |
| `+0x008` | per-vendor retry parameters (offset tables) |
| `+0x0B0` | register or feature addresses (e.g. `0x89` for Micron) |
| `+0x0F9` | 128-byte page table, copied to `lower_page_table` |
| `+0x180` | the vendor's retry command bytes |
| `+0x1A0` | part name |

| Maker | Parts | Retry commands in the record | Page table |
|---|---|---|---|
| Toshiba | TC58NVG6DCJTA00 (two IDs), TC58NVG4D2HTA00, TC58NVG5D2HTA00, TC58NVG6D2GTA00 | `5C C5`, `55`, `26 5D` | 0, 1, 3, 5, 7… (or 0, 1, 2, 3, 6, 7…) |
| SanDisk | SDTNPQAHEW, SD-7681-SDTNPQAHEW, SD-3841 | `5C C5`, `55`, `26 5D` | the same two shapes |
| SanDisk | SDTNQGAMA-008G, SDTNQFAMA-004G | `B6`, `D6`, `3B B9`, `53` | 0, 1, 3, 5, 7… |
| Hynix | H27UCG8T2MYR, H27UBG8T2BTR, H27UAG8T2CTR, H27UCG8T2ATR, H27UBG8T2CTR, H27UCG8T2BYR/BTR | `36`, `16`, `37` | 0, 1, 2, 3, 6, 7… |
| Micron | MT29F64G08CBABA, 29F32G08CBADA, 29F128G08CBCAB | `EF`, `EE` | 0, 1, 2, 3, 4, 5, 8, 9… |
| Samsung | K9GBG08U0B, K9ABG08U0A | `A1`, `A2` | 0, 1, 3, 5… / 0, 1, 3, 6, 9… |

The driver has a retry routine for each command style. `read_retry` (`0xC30B1E8C`) picks
one and gives up with "rr max retry" after the last setting.
- **Hynix** (`hynix_get_rrt`, `init_hy20_rr_table`): reads the retry table from the
  chip's OTP area with `0x36` (set parameters), `0x16` (apply), a page read (`00 30`),
  `0xFF`, `0x38`. It checks the table's inverted copy ("hy20RRTSetInverseChk").
  `0x36` and `0x16` are the commands Linux's `nand_hynix.c` uses for the same job.
- **Micron/ONFI** (`onfi_set_rr_option`): `0xEF` SET FEATURES at feature address
  `0x89`. Linux's `onfi.h` defines that as `ONFI_FEATURE_ADDR_READ_RETRY`.
- **Toshiba** (`[TRR]` messages, `trr_set_rr_data`): `5C C5`, then `55` with register
  values, then `26 5D` before the read. **Likely**, going by the code and the record
  bytes only; I couldn't find these commands in a public source.
- **SanDisk** (`[SD-ERR]` messages): `3B B9`, `53` and `B6`. **Likely** for the same
  reason.

`0xC30B9144` sends SET FEATURES `0x01 = 0x11`, which by ONFI's definitions is timing
mode 1 on the NV-DDR interface, then switches the controller to its DDR setting. No code
in `storage.bin` calls it directly.

## NAND controller and commands

The controller is at `0xB0280000`; about 800 of the module's roughly 1,000 hardware-register accesses go there.
The datasheet doesn't list its registers. This is what the code shows:

| Register | Use in the code |
|---|---|
| `+0x04` | status: bit 31 busy, bit 3 ready |
| `+0x08` | configuration (bits 4–6 cleared or set per command) |
| `+0x0C` | byte count |
| `+0x10` | data in/out |
| `+0x14`, `+0x18` | row and column address |
| `+0x20` | command bytes (first command in bits 0–7, second in bits 8–15) |
| `+0x24` | **likely** the cycle sequence (`0x69` for read ID, `0x61` for status) |
| `+0x38` | start |

Commands written to `+0x20`: `0x00`+`0x30` (read page), `0x80`/`0x10` (program),
`0x60`/`0xD0` (erase), `0x70`/`0x71`/`0x78` (status), `0x90` (read ID), `0xFF` (reset),
`0xEF` (set features), plus the retry commands above. The standard values match Linux's
`rawnand.h`.

**ECC and randomizer:** the ATJ227X datasheet lists hardware BCH ECC (8/12/24/40 bits)
and a hardware randomizer. The driver selects an ECC setup through `0xC30B8944`, with a
separate one for the boot area. When a page can't be corrected it prints
"ecc error b %d, p %d, s %d" and tries read retry.
`phy_randomize_buffer` also scrambles a 512-byte buffer in software: a pattern derived
from 8 seed words at `0xC30C2C78` and the page number, XORed over 128 words.
**Likely** for spare-area data.

## Logical-to-physical mapping (the FTL)

The function names and log messages describe a hybrid block/log FTL:
- **Zones:** each die is split into zones. A zone has a block map table (logical block →
  physical data block), a log block table, and page map tables for the log blocks
  (`_ReadBlkMapTbl`, `_WriteBlkMapTbl`, `_RebuildPageMapTbl`). The tables are stored in
  NAND with checksums ("zone table %d:check sum failed").
- **Super blocks:** blocks from several planes or dies are grouped and written together
  ("supblock", `erase_super_block`).
- **Writes** go to a log block (`create_new_log_block`, `ftl_logic_page_write`). When
  log blocks run out, one is merged back:
  - `_SwapDataAndLogMerge`: the log block is complete and in order, so it simply
    becomes the data block;
  - `_MoveMergeAlignBank`, `_MoveDataToLogMerge`, `_SimpleMergeDataAndLog`: copy pages
    into a free block.
- **Free and bad blocks:** free blocks come from a table (`_GetFreeBlk`), and a block that
  fails is swapped out and marked bad (`_SwapBadBlock`).
- **Capacity:** the usable size is `(total physical sectors >> 10) ×` a 16-bit ratio
  (`logical_capacity`). The ratio is set at run time.

**Likely:** this is the same FTL `sm.drv` uses at run time, given the handoff below.

## Handoff to the kernel (command 6)

`storage_close` flushes the FTL and copies the driver's state to on-chip SRAM:

| Address | From | Bytes |
|---|---|---|
| `0xB4060400` | `nand_info` | 556 |
| `0xB4060500` | `0xC30C37A8` | 16 |
| `0xB4060600` | `0xC30C2E74` (capacity ratio and nearby values) | 8 |
| `0xB4060700` | `0xC30C3054` | 128 |
| `0xB4060800` | `0xC30C3380` | 1,064 |
| `0xB4060900` | `chip_param_buf` | 1,064 |
| `0xB4060E00` | `0xC30C3008` | 20 |

Some of these copies are longer than the gap to the next address, so the later copies
overwrite the end of the earlier ones. `sm.drv` is the only other module that reads these
seven addresses. **Likely:** this is how the kernel's storage driver gets the chip
set-up without probing again.

## Not traced yet

- What each field of `nand_info` beyond those above means, and the exact retry-table
  formats for each vendor.
- What is at `0xB4066200` (cmd 19's source).
- Boot-area op 23.
- The register meanings at `0xB0280000` are read from use; there is no register map.

## Sources

- Linux v6.6 NAND drivers:
  - `nand_hynix.c` (`NAND_HYNIX_CMD_SET_PARAMS 0x36`, `APPLY_PARAMS 0x16`, the OTP read sequence): <https://github.com/torvalds/linux/blob/v6.6/drivers/mtd/nand/raw/nand_hynix.c>
  - `rawnand.h` (standard command codes): <https://github.com/torvalds/linux/blob/v6.6/include/linux/mtd/rawnand.h>
  - `onfi.h` (`ONFI_FEATURE_ADDR_READ_RETRY 0x89`, `ONFI_FEATURE_ADDR_TIMING_MODE 0x01`, `ONFI_DATA_INTERFACE_NVDDR`): <https://github.com/torvalds/linux/blob/v6.6/include/linux/mtd/onfi.h>
  - `internals.h` (maker ID codes): <https://github.com/torvalds/linux/blob/v6.6/drivers/mtd/nand/raw/internals.h>
  - `nand_toshiba.c`, which has no read-retry code: <https://github.com/torvalds/linux/blob/master/drivers/mtd/nand/raw/nand_toshiba.c>
- ATJ227X Datasheet v1.0, section 3.2 (NAND controller features): <http://pulkomandy.tk/ATJ227x/Datasheets/ATJ227X_Datasheet_V1.0_101126.pdf>
