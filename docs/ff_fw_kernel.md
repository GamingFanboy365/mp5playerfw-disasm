# ff.fw: kernel (`syscfg.sys`) notes

These notes are about the kernel image `FWIM/syscfg.sys`. They add to two other pages and don't repeat them:

- [ff_fw.md, "Kernel"](ff_fw.md#kernel-syscfgsys): exception vectors, syscall dispatch, the API (MOD) table and earlier naming passes.
- [ff_fw_boot.md, stage 4](ff_fw_boot.md#stage-4-kernel-syscfgsys): what the boot loader hands over, run modes and the USB debug mode.

Symbols are in [ff_fw_symbols.tsv](ff_fw_symbols.tsv), module `syscfg.sys`. Each row's last column starts with **Confirmed** or **Likely** and gives the evidence.

## Summary

| | Before | First pass | Second pass (USB, GDB) | Third pass (the rest) | Last 21 | **Now** |
|---|---|---|---|---|---|---|
| Function starts | about 950 | 1,047 | 1,047 | 1,046 | 1,046 | **1,046** |
| Named functions | 363 | 713 | 925 | 1,025 | 1,046 | **1,046 (100%)** |
| Named data | 36 | 70 | 105 | 114 | 114 | **114** |

- **Every function has a name.** Most names are ours, chosen from what the code does: only the
  227 exports and the functions that print their own name carry the vendor's names. Each row in
  [ff_fw_symbols.tsv](ff_fw_symbols.tsv) says **Confirmed**, **Likely** or **Unknown purpose**
  with its evidence. 7 rows are marked Unknown purpose, and a few more (such as the empty
  `gdb_empty_…` functions) describe what the code does without a known reason.
- **First pass:** 384 rows (350 functions, 34 data; 124 Confirmed, 260 Likely), 7 start addresses
  corrected and one clashing data name renamed. See [below](#first-pass-what-is-named-by-subsystem).
- **Second pass:** 247 rows (212 functions, 35 data; 23 Confirmed, 224 Likely) for the
  [USB debug link](#usb-debug-link) and the [GDB stub](#gdb-stub).
- **Third pass:** 109 rows (100 functions, 9 data) for everything else; `0xC0020B70` turned out not
  to be a function. See [Third pass](#third-pass-the-rest-of-the-kernel).
- **Last pass:** the final 21 small USB/GDB helpers. See [Last pass](#last-pass-the-final-21-functions).
- **Confirmed:** the RTOS is **µC/OS-II V2.52**. `OSVersion` (`0xC0012940`) returns 252. Earlier notes
  called it "an older, modified version". It is V2.52 with Actions additions.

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

## USB debug link

This section covers `0xC002B2E0`–`0xC0033A00` and the shell and setup helpers at `0xC003A66C`–`0xC003B52C`. It is the second naming pass. The rows are in `ff_fw_symbols.tsv`, module `syscfg.sys`.

### What it is

- **Confirmed:** it is a small USB device ("gadget") stack for the chip's Actions AOTG controller at `0xB0290000`. The same controller is used by `udc.ko`, `msc.ko` and `ucore.ko` (see [ff_fw_drivers_io.md](ff_fw_drivers_io.md)).
- **Likely:** the low-level part follows the Actions `am7x_udc.c` AOTG gadget driver closely. The function shapes, register use and call order match: `ep_irq_enable`/`disable`/`clear`, `nuke`, `done`, `handle_setup`, `write_fifo`, `read_fifo`, `aotg_ep_queue`, `aotg_udc_irq` and so on. `udc.ko` still has some of these names as strings.
- **Likely:** the upper part follows the Linux 2.6 "Gadget Serial" driver (`g_serial`, `serial.c`) and its helpers in `usbstring.c` and `config.c`. Several string-table entries keep the Linux wording ("Gadget Serial Bulk", "Gadget Serial Control", "Gadget Serial Data").
- **Confirmed:** the code is built without optimisation (`s8` frame pointer everywhere). Inline helpers such as `list_empty` and the register accessors exist as real functions, and the irq source file has its own copies of them.

### Four personalities

`stub_start(mode)` picks one of four sets of descriptors. Each set has its own "select" function. All use vendor ID `0x10D6` (Actions).

| `stub_start` mode | Select function | Product string | PID | Interfaces | Status |
|---|---|---|---|---|---|
| 0 | `gs_select_stub` | "ATD Tools" | `0xFF00` | one vendor interface (class FF/FF/FF): bulk IN `0x81`, bulk OUT `0x01`, interrupt IN `0x82` | Confirmed |
| 1 | `gs_select_serial` | "USB-2-Serial" | `0x82FF` | CDC-ACM: control interface 0 and data interface 1; device class 2 | Confirmed |
| 2 | `gs_select_composite` | "ATD Tools", configuration string "Gadget Stub and Serial" | `0xFF17` | device class EF/02/01 with two interface associations: "gs_stub" (the vendor interface, 3 endpoints) and "gs_serial" (CDC-ACM, interfaces 1 and 2) | Confirmed |
| 3 | `gs_select_shell` | "USB-Shell" | `0x83FF` | CDC-ACM | Confirmed |

What each link carries:

| Mode | Carries | Used by boot | Status |
|---|---|---|---|
| 0 | GDB remote packets only, on the vendor bulk endpoints | run mode 1 or 2 with USB print off | Likely |
| 1 | the printk/printf log only, as a virtual serial port. The GDB stub is not installed. | run mode 0 with USB print on | Likely |
| 2 | GDB packets on the vendor interface and the log on the CDC interfaces, at the same time | run mode 1 or 2 with USB print on | Likely |
| 3 | a line shell (`help`, `exit`) on a virtual serial port | never | Confirmed (no caller passes 3) |

- **Likely:** the "remote disk" (`/mnt/remotedisk`, `remote_io`) is not a separate USB function. Its file operations are GDB File-I/O host calls (`break 6`) and so travel over the GDB link of mode 0 or 2.
- **Likely:** in mode 2, data the host sends to the CDC bulk OUT endpoint is read and thrown away. The log only goes one way.

### Start-up order

`stub_start` does this (Confirmed from the code):

1. Calls the select function for the mode.
2. `aotg_udc_hw_init(mode)`: turns on the USB controller and PHY clocks (`CMU_DEVCLKEN` bits 13 and 27), pulses the USB reset bit, sets the FIFO start addresses for the mode and writes three PHY registers.
3. `gs_bind`: allocates the requests and six endpoint buffers, registers `aotg_udc_irq` on irq 22 and, except in modes 1 and 3, calls `gdb_stub_install`. In modes 0 and 2 a 16 KB stack for the exception path is also allocated. The CDC modes (1, 2, 3) also get the 4 KB log fifo.
4. `aotg_udc_pullup(1)`: clears `USBCS.DISCONN`, so the host sees the device.
5. Mode 1 returns here. Mode 3 starts the shell. Modes 0 and 2 wait until the host has selected a configuration, print "usb enumeration is completed" and call `gdb_breakpoint`. So the board stops in the debugger as soon as the PC tool connects.

### Interrupt handler

`aotg_udc_irq` switches on the `IVECT` register (Likely; values as in the Actions header):

| `IVECT` | Event | Handler |
|---|---|---|
| `0x00` | setup data | `handle_setup`, then `gs_setup` |
| `0x0C` | suspend | clears the irq flag only |
| `0x10` | bus reset | state 4, clears irq flags, sets full-speed packet sizes, resets every endpoint's FIFO and toggle |
| `0x14` | high-speed handshake | speed = high, bulk packet size 512 |
| `0x18` / `0x1C` | ep0 IN / OUT | `handle_ep0_in` / `handle_ep0_out` |
| `0x28` | EP1 OUT | shell mode: `shell_rx_irq`. Otherwise the host's Ctrl-C: saves EPC and calls `gdb_breakpoint` |
| `0x34` | EP2 OUT | CDC data from the host, drained and ignored |
| `0xD8` | OTG state change | `aotg_otg_connect` or `aotg_otg_idle` |

### Control requests

- **Likely:** standard requests go through two jump tables (`0xC0042058`, and `0xC0042070` for `GET_DESCRIPTOR`). The device answers device, configuration, string, device-qualifier and other-speed requests, `SET_CONFIGURATION` and `SET_INTERFACE`.
- **Likely:** class requests go to the handler stored by the select function. The serial, shell and composite handlers know the three CDC-ACM requests below. The vendor-only handler (mode 0) refuses every class request with -22.

| `bRequest` | CDC name | What the code does | Status |
|---|---|---|---|
| `0x20` | SET_LINE_CODING | copies 7 bytes from the ep0 buffer into a line-coding buffer | Likely |
| `0x21` | GET_LINE_CODING | returns the 7 stored bytes | Likely |
| `0x22` | SET_CONTROL_LINE_STATE | stores `wValue & 0xFF` at `0xC004C908`. Bit 0 (DTR) gates the log output. The shell handler also turns the EP1 OUT irq on or off. | Likely |

- **Unknown:** `SET_LINE_CODING` seems to copy the buffer before the data stage has arrived. If so, the stored line coding is stale. Nothing uses it except `GET_LINE_CODING`.

### Log output ("USB print")

- **Likely:** `printk`, `printf` and `gdb_shell_command` call `usb_printf_output`. If the host is connected and has set DTR (`usb_serial_ready`), the text is sent at once in 512-byte chunks, with LF turned into CR LF. Otherwise it is kept in a 4 KB fifo and sent later. When the fifo is full the code prints "====fifo buffer output over!====".

### Data transfer for GDB

- **Likely:** `stub_usb_read` and `stub_usb_write` move GDB packets by polling the bulk FIFOs. Interrupts for EP1 OUT are turned off while the stub runs (`stub_rx_irq_enable`).
- **Likely:** large binary transfers (`y` and `Y` packets, below) use two DMA channels named "STUB" between memory and the bulk FIFOs.

### Unused or odd (USB)

- **Confirmed:** no callers for `stub_stop`, `aotg_ep_dequeue`, `aotg_ep_set_halt`, `aotg_udc_get_frame`, `aotg_udc_clear_all_irqs`, `read_fifo_buf`, `write_fifo_sync`, `gs_ep0_queue_busy`, `shell_process_line` and `shell_wait_line`.
- **Confirmed:** the "USB-Shell" personality (mode 3) is complete but boot never starts it.
- **Confirmed:** the high-speed descriptor list of mode 2 (`0xC0048C08`) lacks the "gs_stub" interface association that the full-speed list has. A strict host may then see the vendor interface without its association at high speed.
- **Confirmed:** every string table puts "Gadget Stub and Serial" where Linux g_serial has "Gadget Serial CDC ACM", including the plain "USB-2-Serial" set.
- **Unknown:** what bits 25 and 27 of `0xB000002C` (set and cleared around USB start) do. They are named only by number (`pmu_usb_bit25_ctl`, `pmu_usb_bit27_ctl`).

## GDB stub

This section covers `0xC0033A00`–`0xC0037DB0` and `0xC0037DB0`–`0xC003F450` (`../src/gdb_stub.c`). It adds to [Remote file I/O and the GDB stub](#remote-file-io-and-the-gdb-stub) above.

### Structure

- **Likely:** the core follows the classic MIPS remote stub (as in Linux 2.6 `arch/mips/kernel/gdb-stub.c`): `computeSignal` with a `hard_trap_info` table, `hexToInt`, `mem2hex`/`hex2mem` with a fault guard, `getpacket`/`putpacket`, and a `breakpoint()` function whose own `break` the stop handler steps over.
- **Likely:** the breakpoint code follows the Linux kgdb pattern (2.6.26 `kernel/kgdb.c`): a fixed table of software breakpoints with states removed, set and active, and functions to set, remove, activate and deactivate them. `ebin2mem` also matches kgdb.
- **Confirmed:** packets are `$data#cs` with a two-digit checksum, acked with `+` or `-`. The buffers are the endpoint buffers of 0x4200 bytes. `qSupported` answers `PacketSize=4200` (hex).

### Register frame

- **Confirmed:** `g` sends 38 32-bit registers (152 bytes) from offset 24 of the exception frame: r0–r31, then status, lo, hi, badvaddr, cause and pc. This is GDB's MIPS register order. Cause is at frame+168 and EPC at frame+172.
- **Confirmed:** the stop reply is `T05` followed by `25:<pc>;48:<fp>;1d:<sp>;`. Hex 25 is register 37 (pc), hex 1d is register 29 (sp) and hex 48 is register 72, the frame-pointer number that the Linux MIPS stub also uses. A watch hit adds `watch:`, `rwatch:` or `awatch:` with the data address.

### Command table

The packet's first character indexes a jump table at `0xC00423EC` (Confirmed). Status is **Likely** for each meaning unless marked.

| Packet | What it does |
|---|---|
| `?` | `S` + signal |
| `!` | `E00` (extended mode refused) |
| `q` | `qSupported` → `PacketSize=4200`; `qOffsets` → `Text=0;Data=0;Bss=0` (Confirmed); others → empty |
| `D`, `k` | turns off "load from PC" and the breakpoints flag, answers `OK` |
| `g` / `G` | read / write all 38 registers |
| `p n` / `P n=v` | read / write one register (n < 38) |
| `m addr,len` / `M addr,len:hex` | read / write memory, fault-safe |
| `X addr,len:bin` | write memory, binary |
| `x addr,len` | read memory, binary reply |
| `Y addr,len,ch` | DMA write: answers `$OK#9a`, waits for `+`, then DMAs the data from the host into memory. Address must be in kseg0/kseg1. |
| `y addr,len,ch` | DMA read: sends memory to the host by DMA |
| `c [addr]`, `s [addr]` | continue. `s` is the same as `c`: there is no single-step. |
| `F ret[,errno]` | File-I/O reply: puts the result in v0 and errno in v1 (64-bit values allowed) |
| `Z0`/`z0` | software breakpoint (`break 5`) |
| `Z1`–`Z4` / `z1`–`z4` | hardware breakpoint and write/read/access watchpoints through the CP0 Watch registers. Only one WatchLo/WatchHi pair is supported. |
| `Z5`, `Z6` / `z5`, `z6` | profiling points (`break 10`, `break 11`), not in GDB's protocol |
| `r` | reset the chip through the watchdog |
| `*` | CPU monitor subcommands, below |
| `@` | numbered monitor subcommands, below |
| other | empty reply (not supported) |

`*` subcommands (jump table `0xC00429AC`):

| Letter | What it does | Status |
|---|---|---|
| `a` | returns CP0 PRId, Config, Config1–3 and Debug | Confirmed |
| `k insn` | writes the host's instruction word into a slot inside `gdb_mon_exec_slot`, flushes caches, runs it and returns v0. This runs any one instruction, such as `mfc0`. | Confirmed |
| `K insn,val` | same with a0 = val, answers OK. Used to write CP0 registers. | Confirmed |
| `T index` | reads a TLB entry with `tlbr` | Confirmed |
| `P hex` | writes the performance-counter control registers | Confirmed |
| `c` + `i` or `d` + range | meant to dump I- or D-cache tags, but never reads the cache (see below) | Likely |
| `C` | flushes the whole I- and D-cache | Likely |
| `B n` | breakpoints flag | Confirmed |
| `L n` | `set_load_from_pc` | Confirmed |
| `I n` | `set_image_path_name_of_pc` | Confirmed |
| `Q addr,…` | `module_load`, returns the result | Confirmed |
| `S …` | `set_hook_switch` | Confirmed |
| `H addr,len` | checks an address range and finds its module with `addr_to_module_id` | Likely |

`@` subcommands (jump table `0xC0042A54`, hex number after `@`):

| Number | What it does | Status |
|---|---|---|
| 3 | answers OK, then resets the chip through the watchdog | Likely |
| 8 | parses two values and answers OK; does nothing else | Likely |
| 9, 10 | `/dev/fb` ioctl `0x4662` / `0x4663`, then sends the frame buffer to the host as raw data (screen capture) | Likely |
| 12 | stores a value | Unknown |
| 13 | posts system message 10 | Likely |
| 14 | parses a value and answers OK | Likely |

### Stops and resuming

- **Likely:** on entry the stub takes a timing snapshot (`get_ab_ticks` and two performance counters) and turns off the EP1 OUT irq. While building the stop reply it takes out all software breakpoints and profiling points and clears the watch registers.
- **Likely:** a `break 6` is a File-I/O host call and goes to `gdb_fileio_request` instead of a stop reply.
- **Likely:** a `break 10` or `break 11` is a profiling point. The stub sends a `$P…` packet with three 64-bit deltas (ticks and two performance counters) and resumes by itself. The PC tool can so time code paths without stopping the target for long.
- **Likely:** the stub's own `break 5` inside `gdb_breakpoint` is stepped over (PC + 4). After a host Ctrl-C the saved EPC is restored instead.
- **Confirmed:** any other exception prints "stop stub,cause generating exception %d" and the stub hangs.
- **Likely:** on `c`, the stub re-arms changed watchpoints, writes all software breakpoints and profiling points, turns the EP1 OUT irq back on and returns from the exception.

### Unused or odd (GDB)

- **Confirmed:** `*k` and `*K` let the host run any single CPU instruction in kernel mode by patching code at `0xC003DB1C`. This is a powerful back door while the debug link is up.
- **Confirmed:** `*c` loops over the requested cache indexes but never executes a cache instruction. It sends the same uninitialised stack word for every index.
- **Confirmed:** `IS_ERR` uses -19999 as the lowest error code, not Linux's -4095.
- **Confirmed:** no callers for `gdb_isremovedbreak` and `gdb_remove_all_break`.
- **Likely:** `s` (single-step) is accepted but behaves like `c`.
- **Likely:** `x`, `y`, `Y`, `*`, `@`, `Z5` and `Z6` are not in GDB's documented packet set (current GDB defines `x` as a binary read, which matches). The PC side must be the vendor's own tool, as the extra File-I/O calls already suggest.
- **Confirmed:** `gdb_get_mem` (at `0xC003B5E0` and `0xC003B6E0`) prints "%s:Insight wants to access invalid address 0x%x" (string at `0xC004293C`) when the PC asks for memory it may not read. Insight is a graphical front end for GDB.

### Sources for this section

- Actions AOTG register header ("aotg_regs.h -- for Actions ATJ213x AOTG") and the `am7x_udc.c` gadget driver, in a public am12xx SDK tree: <https://github.com/gipi/am12xx_8268b/tree/master/sdk/linux/drivers/usb/am7x>
- Linux 2.6.19 Gadget Serial and helpers: <https://github.com/torvalds/linux/blob/v2.6.19/drivers/usb/gadget/serial.c>, `usbstring.c` and `config.c` in the same folder.
- Linux 2.6.19 MIPS GDB stub: <https://github.com/torvalds/linux/blob/v2.6.19/arch/mips/kernel/gdb-stub.c>
- Linux 2.6.26 kgdb (breakpoint states and functions): <https://github.com/torvalds/linux/blob/v2.6.26/include/linux/kgdb.h>, <https://github.com/torvalds/linux/blob/v2.6.26/kernel/kgdb.c>
- GDB remote protocol packets and stop replies: <https://sourceware.org/gdb/current/onlinedocs/gdb.html/Packets.html>, <https://sourceware.org/gdb/current/onlinedocs/gdb.html/Stop-Reply-Packets.html>
- USB CDC 1.2 class specification (PSTN requests 0x20–0x22): <https://www.usb.org/document-library/class-definitions-communication-devices-12>

The sources were compared by structure only. No third-party code or tables were copied.

## First pass: what is named, by subsystem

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

- **Likely:** the data row `serial_print_enable` (`0xC00483F8`) had the same name as the exported function `serial_print_enable` (`0xC00110FC`), which writes this word. The data row is now `serial_print_flag`.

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

## Third pass: the rest of the kernel

This pass names every function start that was still unnamed outside the USB device controller code and the GDB stub. The second pass covered those two areas at the same time.

- **Confirmed:** the 1,047-start list was rebuilt with the method above. 713 starts were named, so 334 were not.
  - 233 of the 334 are in `0xC002B2E0`–`0xC003F920` (USB and GDB code). They were left to the second pass.
  - 1 is not a function (see [Correction](#correction-from-the-third-pass)).
  - The other 100 now have rows in [ff_fw_symbols.tsv](ff_fw_symbols.tsv).
- New rows: 100 functions and 9 data words.
  - Functions: 42 **Confirmed**, 51 **Likely**, 7 **Unknown purpose**.
  - Data: 7 **Confirmed**, 2 **Likely**.
- Rows whose purpose could not be found start with "Unknown purpose:" and have a placeholder name with the address, like `unk_return1_c0002d14`.

### What was named, by subsystem

| Subsystem | Functions | Confirmed | Likely | Unknown purpose |
|---|---|---|---|---|
| Time, RTC, CP0 Count, timers (`../mips/time.c`, `../mips/count.c`, clock-change callbacks) | 19 | 15 | 4 | 0 |
| Memory: pages, heaps, per-module accounting | 19 | 4 | 15 | 0 |
| VFS and block devices | 9 | 1 | 8 | 0 |
| Interrupt, JTAG and `kernel_init` register helpers, `IS_ERR`/`ERR_PTR` | 9 | 7 | 2 | 0 |
| DMA (`../mips/dma.c`) | 8 | 8 | 0 | 0 |
| Loader: compressed ELF blocks, shared libraries, symbol table | 8 | 1 | 7 | 0 |
| printk, serial, API odds | 8 | 6 | 2 | 0 |
| `act_tar`/apm packages and the code check (`../act_tar.c`, `../code_checksum.c`) | 8 | 0 | 8 | 0 |
| µC/OS-II and Actions task/semaphore additions | 4 | 0 | 4 | 0 |
| zlib gzio stdio shims | 2 | 0 | 1 | 1 |
| Stubs and wrappers of unknown purpose | 6 | 0 | 0 | 6 |
| **Total** | **100** | **42** | **51** | **7** |

Data rows: `null_syscall_warn`, `print_mode`, `print_force_serial`, `printk_hook`, `shared_sysinfo`, `losc_switch_timer`, `irq_timer_slots`, `kernel_sym_hash`, `process_list`.

### Main findings

- **Confirmed: the three timer interrupts.** The interrupt numbers in `OSInitHookEnd` match the ATJ227X interrupt source table:

| IRQ | Name given | Source (datasheet) | Handler |
|---|---|---|---|
| 9 | "rchtimer" | TIMER0 | `timer_interrupt` (the 100 Hz system tick) |
| 8 | "softtimer" | TIMER1 | `irq_timer_interrupt` (4 slots used by `set_irq_timer` and friends) |
| 7 | "rtc" | 2Hz/WatchDog | `rtc_irq_handler` |

- **Confirmed:** `time_init` (`0xC00453C8`) sets up both RTC timers.
  - The reload value is (core PLL in Hz / divider product + 50) / 100, so the tick is 100 Hz.
  - It starts the timers with `0x26` (EN, RELO, ZIEN).
  - It turns on the 2 Hz interrupt.
  - `losc_init` chooses the external or built-in low-speed oscillator from `boot_info` byte 0.
- **Likely:** the low-speed oscillator watchdog. While the 2 Hz RTC interrupt keeps arriving, `rtc_irq_handler` re-arms the `losc_switch` timer (jiffies + 200). If the interrupts stop, `losc_switch` runs and moves the LOSC to the built-in oscillator ("switch losc from ext to in").
- **Confirmed:** the kernel registers three clock-change callbacks with `pm.ko` `request_clkadjust`:
  - `uart_clkadjust_cb` (id 5): empty, returns 0;
  - `timer_clkadjust_cb` (id 6): reprograms the RTC timers;
  - `counter_clkadjust_cb` (id 7): saves the time and rescales CP0 Count.
- **Confirmed:** CP0 Count is the fine clock. `count_compare_interrupt` (Cause IP7) sets Compare to −1 and adds one full Count period to the base time each time Count wraps.
- **Confirmed:** `kmalloc`/`kfree` pass their return address to `kmalloc_caller`/`kfree_caller`. That is how memory is charged to the module that asked for it.
- **Likely:** compressed ELF modules. The loader looks for a section named `__bcomprtab`. Its records are {address, file offset, stored size, unpacked size}. Blocks are either loaded at once (`elf_load_bcompr_blocks`) or on a page fault (`bcomprtab_lookup`, `bcompr_alloc_buf` in `handle_page_invalid`). Stored blocks are unpacked with zlib `uncompress`.
- **Confirmed:** printk routing, MOD2 0x63/0x64:
  - `print_mode` bit 31 sends printk and printf output over the USB debug link. `StartTask` sets it in debug mode.
  - `register_printk_hook` is called by `umonitor.ko` with a function that writes a log file.
- **Likely:** MOD1 0x71 (`get_shared_sysinfo`) returns a small block (`0xC0049660`) that only user code uses: `apconfig.so` (`DRM_TIME_OFF`), `init.exe` and `vram.ko`.
- **Likely:** MOD1 0x07 is `OSTaskDelForLibC`. It deletes a task after clearing its bit in the owning module's task mask. `libc_sys.ko` uses it from `pthread_exit` and from process cleanup.
- **Likely:** the code check (`codecheck_file`) checks each file with `sys_fcntl(fd, 91)`, where −201 means a bad file. Bad files under `/mnt/sdisk` are flagged in `/dev/appinfo` at offset `0x1FF400`.
- 15 of the new names are `-O0` copies of the Actions register helpers `act_readl(reg)` / `act_writel(val, reg)`. Each compilation unit built without optimisation got its own copy. They are named after their unit, for example `dma_act_writel` and `time_act_readl`.

### Unused or odd

- **Confirmed:** `register_printk_hook` stores the hook in `0xC0049450`, but nothing in the kernel reads that word. So `umonitor.ko`'s log-file writer is never called. Its only effect is to set `print_force_serial`.
- **Confirmed:** `mem_build_size_classes` writes four {first, last} region index pairs (`0xC0049404`–`0xC004942B`). No code reads them.
- **Confirmed:** these functions have no callers:
  - `dump_kernel_symbols`, `is_disk_path` (`strstr(path, "/disk")`);
  - `unk_return1_c0002d14`, `unk_kfree_wrapper_c001a29c`, `unk_malloc_wrapper_c001a744`, `unk_free_wrapper_c001a75c`;
  - `OSTaskStatHook` (there is no statistics task);
  - `gzio_fflush`, `gzio_unk_empty_c0025544`;
  - the two empty init functions `unk_empty_init_c004683c` and `unk_empty_init_c0046844`.
- **Confirmed:** `uart_clkadjust_cb` is empty. A core clock change does not reprogram the UART divider.
- **Likely:** `shrink_memory_stub` is an empty reclaim hook (it returns −1). `inner_malloc` calls it when memory is low.
- **Confirmed:** `rtc_irq_handler` clears the 2 Hz pending bit by writing the register back with bit 0 (ALIP) masked off. So a pending alarm interrupt is never cleared there.
- **Confirmed:** four of the DMA helpers set or clear bits in registers `0xB0220000`/`0xB0220004`/`0xB0220008`/`0xB022000C`. The DMA block is not in the ATJ227X datasheet. So the names describe the bits, not their meaning.
- **Unknown:** `init_bucket_desc` (`0xC000B594`, named in an earlier pass from its printk) acts as the bucket allocator itself: `kmalloc_caller` gets the block from it. The name may be right if the allocator was inlined into it. It was not changed.

### Correction from the third pass

- **Confirmed:** `0xC0020B70` is not a function start. It is the `jr ra; nop` of `os_cpu_save_sr` (`di v0` at `0xC0020B6C`). Nothing calls or points to `0xC0020B70`. The start finder counted it because an `eret` sits two words before. So `os_cpu_save_sr` is 3 instructions long, and the true number of starts is **1,046**.

## Last pass: the final 21 functions

The second pass left 21 small functions in the USB and GDB ranges unnamed. They are now named:

| Address | Name | What it does |
|---|---|---|
| `0xC002D3F0` | `prefetch` | `pref 0,0(a0)`: an out-of-line copy of the `prefetch()` inline (**Confirmed**) |
| `0xC0031D28`, `0xC0031D60`, `0xC0031D94` | `__raw_writeb`, `__raw_writel`, `__raw_readb` | byte/word register accessors used by the USB printf FIFO (**Confirmed**) |
| `0xC00377E4`, `0xC00381A8` | `deref_word`, `return_arg` | unoptimised inline helpers in the GDB stub (**Confirmed**) |
| `0xC003999C`, `0xC003A498` | `gdb_byte_to_hex_unused`, `gdb_hex_to_long_unused` | hex conversion helpers with no callers (**Confirmed** / **Likely**) |
| `0xC003AB2C`, `0xC003AC84`, `0xC003AD98`, `0xC003AE58` | `shell_read_buf`, `shell_copy_lf_to_crlf`, `shell_char_class`, `shell_strcmp` | USB-Shell helpers: ring-buffer read, newline conversion, line-editing character class (newline 1, backspace 2), string compare |
| `0xC003B4A4` | `gdb_state_below_6` | tests a stub state word; meaning of the states **Unknown** |
| `0xC003B4D4`, `0xC003BD38`, `0xC003CE2C` | `gdb_empty_…` | empty functions |
| `0xC003B500` | `gdb_debug_nop` | empty function called from 27 places; **Likely** a debug print compiled out |
| `0xC003C0E0` | `gdb_set_hw_slot_variant_unused` | an uncalled variant of the hardware breakpoint slot set-up (**Likely**) |
| `0xC003CE04` | `gdb_sdbbp` | executes `sdbbp`, the EJTAG software debug breakpoint (**Confirmed**) |
| `0xC003E904` | `gdb_monitor_cmd12` | monitor command `@12`: copies 8 bytes, replies OK; purpose **Unknown** |
| `0xC003F2D8` | `gdb_flush_caches_32k` | writes back and flushes both caches for `0x80000000`–`0x80008000` (**Confirmed**) |

Also, `0xC0020708`, counted as a start by an early pass, is a branch target inside the
exception handler (`beqz k0,0xC0020708`), not a function.

## Not done yet

Every one of the 1,046 function starts now has a name. 21 of them, 7 of the third pass's
included, are placeholders or describe behaviour without a known purpose (marked
**Unknown** in their rows). Open questions:

- USB link: the meaning of the `0xB000002C` bits 25 and 27, the PHY register values, and whether `SET_LINE_CODING` really reads the buffer too early. Nothing was tested on hardware.
- GDB stub: the exact format of the `$P…` profiling packet, the third argument of `y`/`Y` (a channel number?), `@8` and `@12`, and the PC-side tool that speaks this dialect.
- Host call 32 (a 'U…' packet): its meaning is unknown.
- Meaning of the DMA register bits at `0xB0220000`–`0xB022000C` (the DMA block isn't in the datasheet).
- What `unk_return1_c0002d14`, the three malloc/free/kfree wrappers and the two empty init functions were meant for.
- Which `/dev/appinfo` layout `codecheck_file` writes, and the fields of `shared_sysinfo` beyond +0, +4 and +8.
- What each of the four semaphores made in `OSInitHookBegin`/`OSInitHookEnd` guards.

## Sources

- µC/OS-II source, Apache-2.0 (the current 2.93 release; used for names, init order and `OSVersion` scaling): <https://github.com/weston-embedded/uC-OS2>
- µC/OS-II V2.52 header with `#define OS_VERSION 252`: <https://www.investigacion.frc.utn.edu.ar/gic/miniSitioSASE2018/_u_c_o_s___i_i_8_h_source.html>
- µC/OS-II release notes (version numbering): <https://micrium.atlassian.net/wiki/spaces/osiidoc/pages/163883/C+OS-II+Release+Notes>
- zlib 1.2.3 (`zlib.h`, `gzio.c`): <https://github.com/madler/zlib/tree/v1.2.3>
- GDB File-I/O remote protocol, request packet and supported calls: <https://sourceware.org/gdb/current/onlinedocs/gdb.html/The-F-Request-Packet.html>, <https://sourceware.org/gdb/current/onlinedocs/gdb.html/List-of-Supported-Calls.html>
- MIPS cache op values (Index Invalidate I = 0, Index Writeback Inv D = 1, Index Load Tag I/D = 4/5): Linux `arch/mips/include/asm/cacheops.h`, <https://github.com/torvalds/linux/blob/master/arch/mips/include/asm/cacheops.h>
- Fetch and Lock = operation 7 (op 0x1C I-cache, 0x1D D-cache): U-Boot `cacheops.h`, <https://qemu.googlesource.com/u-boot/+/31cf22099bc3243ba2779d55fba0282bbcf29ddf/arch/mips/include/asm/cacheops.h>, and the MIPS32 Architecture Volume II CACHE instruction, <https://hades.mech.northwestern.edu/images/1/16/MIPS32_Architecture_Volume_II-A_Instruction_Set.pdf>

- ATJ227X datasheet V1.0, interrupt source table (2.5) and RTC registers (9.1.7): <http://pulkomandy.tk/ATJ227x/Datasheets/ATJ227X_Datasheet_V1.0_101126.pdf>

No third-party source code was copied into the repository. The reference sources stayed in the scratchpad.
