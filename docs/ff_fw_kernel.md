# ff.fw: kernel (`syscfg.sys`) notes

These notes are about the kernel image `FWIM/syscfg.sys`. They add to two other pages and don't repeat them:

- [ff_fw.md, "Kernel"](ff_fw.md#kernel-syscfgsys): exception vectors, syscall dispatch, the API (MOD) table and earlier naming passes.
- [ff_fw_boot.md, stage 4](ff_fw_boot.md#stage-4-kernel-syscfgsys): what the boot loader hands over, run modes and the USB debug mode.

Symbols are in [ff_fw_symbols.tsv](ff_fw_symbols.tsv), module `syscfg.sys`. Each row's last column starts with **Confirmed** or **Likely** and gives the evidence.

## Summary

| | Before this pass | After this pass |
|---|---|---|
| Function starts found | about 950 | **1,047** |
| Named functions | 363 | **713 (68%)** |
| Named data | 36 | 70 |

- **Confirmed:** this pass adds 384 rows: 350 functions and 34 data. 124 are Confirmed and 260 Likely.
- **Confirmed:** 7 existing rows had the wrong start address. One existing data name clashes with a function name. Both are listed under [Corrections](#corrections-to-existing-rows).
- **Confirmed:** the RTOS is **µC/OS-II V2.52**. `OSVersion` (`0xC0012940`) returns 252. Earlier notes called it "an older, modified version". It is V2.52 with Actions additions.

## Memory map

| Range | What | Status |
|---|---|---|
| `0xC0000000`–`0xC003F920` | `.text`, starting with the TLB refill and general exception vectors | Confirmed |
| `0xC003F920`–about `0xC0045000` | read-only data: strings, API tables (MOD1 `0xC0040998`, MOD2 `0xC0040450`), `OSUnMapTbl`, the GDB File-I/O jump table `0xC0042724` | Confirmed |
| `0xC0045000`–`0xC0046B70` | init-only code: `OSInitHookBegin`, `OSInitHookEnd`, `init_IRQ`, `cpu_cache_init`, `OS_FlagInit`, `OS_QInit`, `vfs_init`, `init_timers`, `init_workqueues`, `init_kernel_symbols` | Confirmed |
| `0xC0047000`–`0xC0048CC0` | initialised data. Includes the export table `0xC0047C58`–`0xC0048370` (8-byte {address, name} pairs), fops tables and file-system types. The image ends at `0xC0048CC0`. | Confirmed |
| `0xC0048CC0`–about `0xC0053000` | BSS: µC/OS tables, fd table, irq_desc, page counters, GDB buffers. `gp` = `0xC0049CB0`. | Likely (the end is estimated from the highest address used) |

- **Likely:** the softirq thread (`softirq_thread`, `0xC00115E0`) frees the init-only code before it starts `init.exe`.
- **Likely:** the kernel is mapped in kseg2. `cur_page_table` (`0xC004E190`) is the page-table pointer the TLB refill handler uses. `switch_task_mm` (`0xC001262C`) swaps it, along with `cur_pid` and the EntryHi ASID, when the next task belongs to another process.

## How functions were counted

- **Confirmed:** 1,047 starts. They were collected from:
  - `jal` targets;
  - `j` tail-call targets;
  - `addiu sp,sp,-N` prologues;
  - MOD1/MOD2 API-table entries;
  - code pointers in data;
  - the old symbol rows.
- Each start must follow a function end: `jr ra`, `b`, `j`, `eret`, `jr reg`, or nop padding.
- When a prologue was scheduled after other instructions, the start was moved back to the real first instruction. That is how the 7 wrong addresses were found.
- Five labels inside the assembly context-switch code are not counted.
- The count includes:
  - 24 one-instruction "host call" stubs;
  - 3 syscall stubs (`getpid`, `multip_get_pinowner`, `multip_release_pinowner`);
  - a few empty `jr ra` stubs.
- Without those stubs the number is about 1,015. The earlier figure of about 950 missed functions that end in `b`, functions reached only by `j`, and leaf functions with no stack frame.

## Subsystems

### Scheduler: µC/OS-II V2.52 plus Actions additions

- **Confirmed:** the version is V2.52.
  - `OSVersion` returns 252. In V2.5x, `OS_VERSION` is the version × 100, and the V2.52 header has `#define OS_VERSION 252`. Later releases use × 10000; 2.93 returns 29300.
  - `OS_Dummy` follows `OSVersion`, as in `os_core.c`.
  - `OSInit` calls `OSInitHookBegin` first, then `OS_FlagInit` and `OS_QInit` among the other inits, and `OSInitHookEnd` last. That is the documented V2.5x order.
- **Confirmed:** the MIPS port.
  - `OSStartHighRdy`, `OSCtxSw` (`0xC0020890`) and `OSIntCtxSw` (`0xC0020A90`).
  - `OSTaskStkInit` (`0xC00014AC`), which builds a frame with a `0xdead` marker.
  - `os_cpu_save_sr`/`os_cpu_store_sr`.
- **Confirmed:** the port hooks.
  - Working hooks: `OSTaskCreateHook`, `OSTaskDelHook`, `OSTaskSwHook`, `OSTimeTickHook`, `OSTCBInitHook`, `OSTaskIdleHook`, `OSTaskChangePrioHook`.
  - Per-object hooks: `OSSem*Hook`, `OSQ*Hook`, `OSFlag*Hook`. Several are empty.
  - Most of these hooks feed a debug and trace layer. It records event codes 128–177 and per-task CPU accounting.
- **Likely:** Actions additions.
  - A semaphore "owner" field at event +28. `sem_owner_init`, `sem_owner_set` and `sem_owner_release` maintain it, and a deadlock checker uses it (`task_pending_sem`).
  - A per-task private word: `set_task_private`/`get_task_private`, exported as MOD2 0x60/0x61.
  - A per-task process id: `OS_PrioToPid`. The scheduler uses it to switch address spaces (`switch_task_mm`).

### Interrupts, softirqs, timers, workqueues (Linux 2.4/2.6 style)

- **Likely:** the IRQ layer is 2.4-style.
  - `irq_desc` at `0xC004DEF0` has 32 entries of 16 bytes.
  - The `hw_interrupt_type` is "ACT213X Level". Its ops are `startup_act213x_irq`, `shutdown_act213x_irq`, `enable_act213x_irq`, `disable_act213x_irq`, `ack_act213x_irq` and `end_act213x_irq`.
  - The handling path is `plat_irq_dispatch` → `do_IRQ` → `handle_IRQ_event`. Handlers are registered with `setup_irq`/`request_irq`.
  - `arch_init_irq` builds a pool of 32 irqaction blocks.
- **Likely:** softirqs and tasklets are Linux `softirq.c`: `open_softirq`, `raise_softirq`, `__do_softirq`, `tasklet_action`, `tasklet_hi_action`.
- **Likely:** timers and workqueues use Linux names.
  - Timers: `__run_timers`, `__mod_timer`, `run_timer_softirq`.
  - Workqueues: `queue_work`, `queue_delayed_work`, `worker_thread`, `flush_workqueue`, `destroy_workqueue`, `cancel_rearming_delayed_workqueue`.
- **Confirmed:** `OSInitHookEnd` installs the "rchtimer", "softtimer" and "rtc" interrupts. `pcnt_irq_init` installs "pcnt" (irq 6).

### Memory

- The allocator names (`kmalloc`, `malloc`, `free_pages`, `get_free_pages`, `handle_page_invalid`) were already known.
- **Likely:** this pass adds:
  - page helpers: `free_page`, `__get_free_page`, `get_zeroed_page`, `nr_free_pages`;
  - per-module memory reports: `show_mem_info`, `show_module_mem`, `show_mem_info_by_addr` (MOD1 0x7B), `show_all_mem_info` (MOD1 0x7C);
  - `virt_to_phys` (MOD1 0x74).
- **Likely:** cache functions.
  - `cpu_cache_init`: I and D caches, each 4 ways × 4 KB with 32-byte lines (16 KB each).
  - `r4k_blast_icache` (cache op 0) and `r4k_blast_dcache` (op 1).
  - `icache_lock_range`/`dcache_lock_range` (MOD2 0x66/0x67): cache ops 0x1C/0x1D, Fetch and Lock, from `../cache_opr.c`.

### Module loader and dynamic linking

- **Likely:** `load_elf_binary` (`../binfmt_elf.c`) was already named. This pass names its helpers from the failure messages that follow each call: `pre_load_dl`, `register_module`.
- It also names: `get_module_path` (prefixes "/mnt/sdisk/" or "/mnt/remotedisk/"), `get_module_type` (".ko" / ".so"), `is_gzip_file` (gzip modules are loaded through zlib's `gzopen`), `alloc_module_slot` and `build_module_hash`.
- **Confirmed:** `elf_hash` is the standard ELF symbol hash. `init_kernel_symbols` puts every export-table entry into the kernel symbol hash with `insert_symbol`.
- **Likely:** the shared-library table code in `../vfs/dl.c`: `dl_init`, `dl_find_lib`, `dl_alloc_lib`, `dl_hash_insert`. There are 48 library slots of 136 bytes.
- **Likely:** the kernel-module list functions: `module_list_add`, `find_module`, `load_module`, `delete_module`, `print_modules` ("Modules linked in:").

### VFS and file systems

- **Likely:** a small Linux-like VFS. Its parts:
  - inodes and dentries: `new_inode`, `init_special_inode`, `d_instantiate`, `d_alloc_root`, `d_delete`, `path_lookup`, `lookup_create`;
  - a 512-entry fd table: `fget`, `fd_install`, `put_unused_fd`, `get_empty_filp`, `put_filp`;
  - mounts: `do_mount`, `do_kern_mount`, `attach_mnt`, `lookup_mnt`;
  - ramfs-style creation: `ramfs_mknod`, `ramfs_mkdir`, `ramfs_create`;
  - block and char devices: `def_blk_fops` = `blkdev_*`, and `def_chr_fops` = `chrdev_open`.
- **Confirmed:** each file-system type holds an ops table at +32. The slot meanings come from which `sys_*` call uses which offset:

| Offset | Op | Offset | Op | Offset | Op |
|---|---|---|---|---|---|
| +0 | open | +32 | rename | +68 | fstat |
| +4 | close | +36 | remove | +72 | stat |
| +8 | read | +48 | readdir | +76 | statfs |
| +12 | write | +52 | seekdir | +84 | lastdir |
| +16 | lseek | +56 | rewinddir | +88 | prevdir |
| +20 | tell | +60 | mkdir | +92 | reset2parentdir |
| +24 | ioctl (sdfs only) | +64 | rmdir | +96 / +100 | truncate / ftruncate |
| | | | | +116 | mmap (shmfs) |

- **Likely:** four file systems:
  - `remote_io`: files on the PC, over the debug link;
  - `sdfs`: the `/dev/scode` and `/dev/scodebak` code areas;
  - `shmfs`: shared memory, with `mmap` and a realloc-based `ftruncate`;
  - the ramfs root.

### Remote file I/O and the GDB stub

- **Confirmed:** `remote_io` sends each file operation to the PC as a "host call".
  - The call is a two-instruction stub: `li v0,N; break 6`, at `0xC002B0F4`–`0xC002B2D0`.
  - The GDB stub (`../src/gdb_stub.c`) catches the break. `gdb_fileio_request` uses a 65-entry jump table to turn the number into a GDB File-I/O request packet: `Fopen,…`, `Fread,…` and so on.
  - GDB's own File-I/O list has only open, close, read, write, lseek, rename, unlink, stat/fstat, gettimeofday, isatty and system. The stub adds its own: `Ftell`, `Fremove`, `Freaddir`, `Fseekdir`, `Frewinddir`, `Fmkdir`, `Frmdir`, `Fstatfs`, `Flastdir`, `Fprevdir`, `Freset2parentdir`, `Ftruncate`, `Fftruncate` and `Frpc`. So the PC side must be a custom host tool, not stock GDB.

| Call | Packet | Call | Packet | Call | Packet |
|---|---|---|---|---|---|
| 1 | Fopen | 33 | Frpc | 56 | Frmdir |
| 2 | Fread | 49 | Ftell | 57 | Ffstat |
| 3 | Fwrite | 50 | Frename | 58 | Fstat |
| 4 | Fclose | 51 | Fremove | 59 | Fstatfs |
| 5 | Flseek | 52 | Freaddir | 60 | Flastdir |
| 16 | Fsystem | 53 | Fseekdir | 61 | Fprevdir |
| 32 | ('U…' packet, unknown) | 54 | Frewinddir | 62 | Freset2parentdir |
| | | 55 | Fmkdir | 63 / 64 | Ftruncate / Fftruncate |

- **Likely:** other GDB stub functions named this pass:
  - packet handling: `gdb_command_loop`, `gdb_putpacket`, `gdb_put_ok`, `gdb_put_error`, `gdb_hex`, `gdb_send_stop_reply` (including watch/rwatch/awatch);
  - memory access: `gdb_get_mem`/`gdb_set_mem` (Confirmed by `__func__`), protected by `gdb_setjmp`/`gdb_longjmp`;
  - `gdb_handle_exception`;
  - `gdb_stub_install`/`gdb_stub_uninstall`, called from the USB gadget code;
  - a tiny monitor shell (`help`, `exit`).

### zlib

- **Confirmed:** zlib 1.2.3. `zlibVersion` returns "1.2.3" (earlier pass).
- **Confirmed:** this pass adds the remaining small API functions (`deflateBound`, `compressBound`, `inflatePrime`, `deflateTune`, `inflateGetHeader`, `adler32_combine`, …) and the read side of `gzio.c` (`gzopen`, `gzread`, `gzgets`, `gzseek`, `gzdirect`, `gzeof`, `gzclose`, …).
- **Likely:** gzio's stdio calls go through small shims onto VFS calls (`gzio_fopen`, `gzio_fread`, `gzio_fseek`, …).

## What is named, by subsystem (this pass)

| Subsystem | New function rows |
|---|---|
| µC/OS-II core, hooks, port | 49 |
| VFS, file systems, block/char devices | 86 |
| zlib 1.2.3 incl. gzio and shims | 43 |
| libc-style helpers (string, vsprintf, setjmp), serial | 28 |
| Remote file I/O host-call stubs | 24 |
| Softirq, timers, workqueues | 23 |
| Module loader and dynamic linking | 20 |
| GDB stub | 20 |
| Exceptions and debug dumps | 19 |
| Memory, TLB, cache | 19 |
| Interrupts | 12 |
| Platform and API odds (DMA init, chip ID, empty API stubs, pin-owner stubs, gettimeofday) | 7 |
| **Total functions** | **350** |
| Data (lists, tables, µC/OS globals, fops, fs types, GDB state) | 34 |

124 rows are **Confirmed**. These are mostly zlib, host calls, µC/OS init and hooks, and the string library. The other 260 are **Likely**.

## Corrections to existing rows

- **Confirmed:** 7 names were at a prologue, not at the real first instruction. Callers or tables point to the earlier address.

| Name | Old address | Correct address |
|---|---|---|
| `check_module_id_diff` | `0xC000CC24` | `0xC000CC20` |
| `addr_to_module_id` | `0xC000CEDC` | `0xC000CEC4` |
| `__link_dll` | `0xC0018A0C` | `0xC0018A00` |
| `remote_io_remove` | `0xC001D958` | `0xC001D954` |
| `sdfs_get_sb` | `0xC001E3A4` | `0xC001E3A0` |
| `shm_fs_init` | `0xC00469DC` | `0xC00469D8` |
| `deflateCopy` | `0xC002740C` | `0xC0027404` |

- **Likely:** the data row `serial_print_enable` (`0xC00483F8`) has the same name as the exported function `serial_print_enable` (`0xC00110FC`). The function writes this word, so the data row needs another name. `serial_print_flag` is proposed.

## Unused or odd

- **Confirmed:** `gzio_fdopen` always returns NULL, so `gzdopen` can never succeed.
- **Confirmed:** there is a `gzseek64` wrapper that is not part of zlib 1.2.3. Nothing calls it.
- **Confirmed:** host calls 16 (`Fsystem`), 32 and 33 (`Frpc`) have stubs that are never called. So the kernel can ask the PC to run a command or an RPC, but no kernel code does.
- **Confirmed:** `build_module_hash` fails with the message "addr_to_module_id fail". That looks like a copy-paste slip in the loader's log text.
- **Confirmed:** the kernel calls its own `getpid` syscall stub (`syscall 0x70016`) from `dlopen`. That stub has no `jr ra`; the syscall handler returns straight to the caller.
- **Confirmed:** these functions have no callers:
  - debug dumps `print_dentry_tree` and `shm_show_all`;
  - unregister functions `remote_io_exit`, `sdfs_exit` and `shm_fs_exit`;
  - `read_icache_tag` and `read_dcache_tag`;
  - two empty stubs at `0xC0025544` and `0xC0025644` (not named).
- **Confirmed:** two empty functions fill unused API slots: MOD1 42–49 and MOD2 28–31 and 110–112.
- **Likely:** `virt_to_phys` treats `0x1xxxxxxx` addresses as a segment of their own and returns the offset within it. The reason is unknown.
- **Unknown:** `icache_lock_range`/`dcache_lock_range` (MOD2 0x66/0x67) can lock code and data into the cache. No caller has been found yet in the documented modules.

## Not done yet

- USB device controller code (`0xC002B2E0`–`0xC0033A00`, about 140 functions). It is register-level code for `0xB0290000` with no strings, so only its entry points are known. These are the `stub_start`/`stub_config` callers and the gadget install/uninstall pair.
- GDB stub internals (`0xC0037DB0`–`0xC003F400`, about 110 functions): register packets, breakpoints and the fifo printf buffer.
- Host call 32 (a 'U…' packet): its meaning is unknown.
- `../code_checksum.c` and `../act_tar.c` are only partly named (`code_checksum`, `mkdir_p`, `str_replace_char`).
- DMA helpers next to `get_dma_chan`; clock, RTC and `losc_switch` details.
- The rest of `OSInitHookBegin`/`OSInitHookEnd`'s four semaphores: what each one guards.
- API entries whose kernel functions are still unnamed:
  - MOD1 `0x07` (`0xC0016088`): deletes a task with `OSTaskDel` after a module check, in `../os/Os_task.c`;
  - MOD1 `0x71` (`0xC0011E48`);
  - MOD2 `0x63` (`0xC00101DC`) and `0x64` (`0xC00101B0`).
- About 334 starts are still unnamed in total.

## Sources

- µC/OS-II source, Apache-2.0 (the current 2.93 release; used for names, init order and `OSVersion` scaling): <https://github.com/weston-embedded/uC-OS2>
- µC/OS-II V2.52 header with `#define OS_VERSION 252`: <https://www.investigacion.frc.utn.edu.ar/gic/miniSitioSASE2018/_u_c_o_s___i_i_8_h_source.html>
- µC/OS-II release notes (version numbering): <https://micrium.atlassian.net/wiki/spaces/osiidoc/pages/163883/C+OS-II+Release+Notes>
- zlib 1.2.3 (`zlib.h`, `gzio.c`): <https://github.com/madler/zlib/tree/v1.2.3>
- GDB File-I/O remote protocol, request packet and supported calls: <https://sourceware.org/gdb/current/onlinedocs/gdb.html/The-F-Request-Packet.html>, <https://sourceware.org/gdb/current/onlinedocs/gdb.html/List-of-Supported-Calls.html>
- MIPS cache op values (Index Invalidate I = 0, Index Writeback Inv D = 1, Index Load Tag I/D = 4/5): Linux `arch/mips/include/asm/cacheops.h`, <https://github.com/torvalds/linux/blob/master/arch/mips/include/asm/cacheops.h>
- Fetch and Lock = operation 7 (op 0x1C I-cache, 0x1D D-cache): U-Boot `cacheops.h`, <https://qemu.googlesource.com/u-boot/+/31cf22099bc3243ba2779d55fba0282bbcf29ddf/arch/mips/include/asm/cacheops.h>, and the MIPS32 Architecture Volume II CACHE instruction, <https://hades.mech.northwestern.edu/images/1/16/MIPS32_Architecture_Volume_II-A_Instruction_Set.pdf>

No third-party source code was copied into the repository. The reference sources stayed in the scratchpad.
