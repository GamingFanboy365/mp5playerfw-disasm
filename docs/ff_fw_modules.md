# ff.fw: `libc_sys.ko`, `fs.ko` and `sm.drv`

Three modules that sit right under the apps. This is traced from the disassembly. The labelled
listings are `disasm/ff_fw/libc_sys.ko.S`, `fs.ko.S` and `sm.drv.S`.

How sure each statement is:
- **Confirmed:** read directly from the code or its strings.
- **Likely:** a reasonable reading of the code.
- **Unknown:** written as such.

| Module | What it is | How others reach it |
|---|---|---|
| `libc_sys.ko` | the POSIX layer: threads, mutexes, condition variables, semaphores, message queues, processes, sleeping | syscall module `0x07` (131 functions) |
| `fs.ko` | the FAT file system | registered with the kernel's VFS as `"fat"`; `init.exe` mounts `/dev/flasha` with it |
| `sm.drv` | the NAND flash driver and flash translation layer (FTL); it provides the `flash` block device | called directly by the kernel at boot; 17 functions exported by name |

## `libc_sys.ko`

An ELF module linked at `0xC3C00000` (56 KB of code, no symbol table). The kernel's
`StartTask` loads it early, together with `mfp.ko`, `pm.ko` and `rtc.ko`.

### Init (Confirmed)

`.init` (`0xC3C0DA74`):
1. runs two internal set-up functions;
2. looks up `free_dll_by_pid` with `kernel_sym` (syscall `0x0002003E`) and keeps the address;
3. calls `api_install(6, libc_sys_api_table)`, which makes it syscall module **`0x07`**.

The table is at `0xC3C0CDA0` and has 170 slots (functions `0x00`–`0xA9`). 131 hold a
function; the unused slots hold their own index number (slot 0 holds 0, slot `0x1F` holds `0x1F`),
which looks like a placeholder for "not implemented".

### What it's built on (Confirmed)

It is a thin layer over the kernel's µC/OS calls. It imports 39 kernel functions,
including `OSQCreate`/`OSQPend`/`OSQPostByPrio` (message queues), `OSSemCreate`/`OSSemPend`/`OSSemPost`
(semaphores), `OSTaskChangePrio`/`OSTaskSuspend`/`OSTaskResume`, `OSTimeDly`, `malloc`/`free`/`realloc`,
`_execve`, `_exit`, `sys_mmap`, `sys_munmap`, `sys_msync`, `sys_shm_open` and `sys_shm_unlink`.

### The API

Names come from the function names the module prints in its error messages
(`error! %s,%d:`). 90 functions are named that way (**Confirmed**). 13 more are named from
what they call or where they sit in the table (**Likely**). 28 have no name yet. The full list,
with the syscall number and caller count for each, is in the symbol table
(`syms_modules.tsv` rows for `libc_sys.ko`).

| Functions (`0x0007xxxx`) | Group |
|---|---|
| `04`–`2A` | processes: `__kernel_get_pid`, `__kernel_release_pid`, `__kernel_get_tid`, `__kernel_release_tid`, `_kernel_alloc_sysprio`, `_kernel_free_sysprio`, `execl`, `execv`, `execvp`, `kill`, `waitpid`, `__kernel_set_envp`, `__kernel_release_envp`, `__thread_special`, `__kernel_insert_sub_to_parent`, `__kernel_remove_sub_from_parent`, `_put_to_process_cleanup`, `_get_out_process_cleanup`. **Likely:** `0F` `execve`, `11` `execle`, `12` `execlp` |
| `30`–`38` | message queues: `mq_open`, `mq_close`, `mq_unlink`, `mq_send`, `mq_timedsend`, `mq_receive`, `mq_timedreceive`, `mq_setattr`, `mq_getattr` |
| `40`–`49` | condition variables: `pthread_cond_init`, `_destroy`, `_wait`, `_timedwait`, `_signal`, `_broadcast`, `pthread_condattr_destroy`, `_getpshared`, `_setpshared`. **Likely:** `46` `pthread_condattr_init` |
| `50`–`5A` | mutexes: `pthread_mutex_init`, `_destroy`, `_lock`, `_trylock`, `_unlock`, `pthread_mutexattr_destroy`, `_setpshared`, `_getpshared`, `_settype`, `_gettype`. **Likely:** `55` `pthread_mutexattr_init` |
| `5D`–`6C` | threads: `pthread_getschedparam`, `pthread_setschedparam`, `pthread_setschedprio`, `pthread_create`, `pthread_exit`, `pthread_join`, `pthread_detach`, `pthread_key_create`, `pthread_key_delete`, `pthread_getspecific`, `pthread_setspecific`, `pthread_cleanup_push` |
| `70`–`81` | thread attributes: `pthread_attr_init`, `_destroy`, `_set/getinheritsched`, `_set/getdetachstate`, `_set/getscope`, `_set/getschedpolicy`, `_set/getschedparam`, `_set/getstacksize`, `_set/getstack`. `76` and `77` are two more `pthread_attr_*` functions (they check the attribute tag `p_at`); which ones is **Unknown** |
| `82`–`92` | `exit`, `clock_gettime`, `nanosleep`, `atexit`. **Likely:** `83` `sleep` and `84` `usleep` (both wrap `nanosleep`), `92` `sched_yield` (calls `OS_Sched`) |
| `95`–`99` | **Likely:** `mmap`, `munmap`, `msync`, `shm_open`, `shm_unlink` (each wraps the kernel call of that name) |
| `A0`–`A9` | semaphores: `sem_open`, `sem_close`, `sem_unlink`, `sem_init`, `sem_destroy`, `sem_getvalue`, `sem_wait`, `sem_trywait`, `sem_timedwait`, `sem_post` |

The thread functions keep "magic" tags in their objects: `COND`, `MUTE`, `p_at`, `SEMN`, `SEMW`
and `SEM` appear next to the error strings. **Likely** they mark which kind of object a handle is.

### Who uses it (Confirmed)

1,079 call stubs for module `0x07` across 71 files, 37 of them apps and libraries inside the
hidden disk image (`HideDsk.img`). 74 of the 131 functions are called. The most used:

| Function | Files calling it |
|---|---|
| `0x24` (not named yet) | 56 |
| `pthread_create`, `pthread_attr_init`, `pthread_attr_destroy`, `pthread_attr_setinheritsched` | 50 each |
| `exit` | 44 |
| `pthread_attr_setdetachstate` | 43 |
| `0x16` (not named yet) | 42 |
| `__kernel_get_pid`, `__kernel_release_pid`, `__kernel_set_envp`, `0x06`, `0x0E`, `0x25` | 34 each |

The functions used by 34 files are **likely** the process start-up code that every app is
linked with.

## `fs.ko`

An ELF module linked at `0xC0800000` (75 KB of code, no symbol table). It has a Linux-style
module record (`.gnu.linkonce.this_module`): name `fs.ko`, init `0xC080E0C8`, exit `0xC080E180`.

### What it does (Confirmed)

- **Init:** fills a 256-entry table with -1, calls `register_filesystem(&fat_fs_type)`
  (syscall `0x00020029`), allocates a `0x32000`-byte (200 KB) buffer with `kmalloc`, hands it to the
  first of seven set-up functions and runs the other six. If the buffer can't be allocated it prints "fs error, can't malloc enough
  buffer" and returns -1.
- **`fat_fs_type`** (`0xC0813080`) is named `"fat"`. **Likely**, its 3rd and 4th words are the
  mount and unmount functions (`fat_get_sb` `0xC080D850`, `fat_kill_sb` `0xC080D978`), in the
  order Linux's `file_system_type` uses.
- **Who mounts it:** `init.exe` runs `insmod fs.ko` (failure message "insmod fs.ko fail"), then
  mounts `/dev/flasha` on `/mnt/diska` as `fat`. `/dev/flasha` is the block device from
  `sm.drv`. Several apps (`config.app`, `ebook.app`, `msg_serv.app`, `setting.app`, `usb.app`) also
  contain the string `fat`, **likely** to mount memory cards.
- **Imports:** 26 kernel calls: the block layer (`blk_read`, `blk_write`, `blk_ioctl`), the VFS
  (`register_filesystem`, `unregister_filesystem`, `lookup_dentry`, `get_rel_name`), µC/OS
  semaphores, `kmalloc`/`kfree`, spin locks, and `kernel_sym`. It looks up three kernel
  functions by name: `check_checksum_magic`, `cal_checksum` and `rtc_get_dateandtime` (for file
  timestamps).

### Source files

Its log and assert messages name the source files. Matching each message to the function that
prints it gives this layout (**Confirmed** for the functions that print; the edges are
approximate):

| File | Functions that print | Address range |
|---|---|---|
| `creat.c` | 1 | `0xC0800A84` |
| `dir.c` | 3 | `0xC0802578`–`0xC08047CC` |
| `fat_file.c` | 7 | `0xC0805DC0`–`0xC080758C` |
| `fat_misc.c` | 15 | `0xC080782C`–`0xC080B274` |
| `file.c` | 4 | `0xC080B840`–`0xC080CB98` |
| `inode.c` | 7 | `0xC080E26C`–`0xC080F708` |
| `rearrange.c` | 4 | `0xC08104A0`–`0xC08109F8` |
| `slab.c` | 2 | `0xC0810F3C`–`0xC08110D0` |
| `spc.c` | 13 | `0xC08112B8`–`0xC0811C6C` |
| `sys.c` | 2 | `0xC0811E2C`–`0xC0811F70` |

Other names in its strings: `fat32_init_clusters`, `fat_destroy_inode_lock`. **Unknown:** what
`rearrange.c` and `spc.c` do. **Likely** `rearrange.c` reorders clusters (defragmenting), but
nothing proves it.

## `sm.drv`

Raw MIPS code with no header, loaded by BREC to `0xC1800000` (boot map type 17, from the system
area; 85,984 bytes on disk, 88,612 bytes with its BSS). It's the **NAND flash driver**: the low
level chip access, ECC and read-retry, and a flash translation layer (FTL) that turns the NAND
into a block device.

**What "sm" stands for is Unknown.** Neither the firmware, the upgrade database nor web
searches spell it out. The build path is
`...\ATJ2273B\ch73167\usdk227c\psp_rel\bin\bin_5009\sm.drv`.

### How the kernel starts it (Confirmed)

1. `StartTask` (`0xC0011E94`) calls `0xC1800000` (`sm_entry`) with `a0 = 0`, right after "OSInit,
   OS_TaskIdle ok" and before any `.ko` module is loaded.
2. `sm_entry`:
   1. prints "Flash Drv init str.";
   2. copies the NAND set-up the boot driver left in SRAM (`0xB4060400`–`0xB4060C28`, in blocks of
      556, 16, 8, 128 and 1,064 bytes) into its own data. **Likely** this is the chip ID and timing
      that `storage.bin` found at boot;
   3. reads the chip-version byte at `0xBFC00010` (values 9, 16 and 19 are handled), sets the pad
      drive strength in `0xB01C0088` and prints `PAD_DRV0 = 0x%x.`;
   4. starts the NAND hardware and the FTL tables, then prints "Flash Drv init over.";
   5. returns a descriptor `sm_module_desc` (`0xC1814DE8`): image size, the start and end of its
      export table, and one more function pointer (`0xC1801E78`, purpose **Unknown**) that the
      kernel saves at `0xC004F244`.
3. The kernel then marks the image's pages as used and adds each export to its symbol table
   (`insert_symbol`), so other modules can find them by name with `kernel_sym`.

### Exports (Confirmed)

The export table at `0xC1814D04` holds 17 `{address, name}` pairs:

| Name | Address | Looked up by |
|---|---|---|
| `get_info_for_mbrec` | `0xC18020E0` | none found |
| `brec_sector_read` | `0xC1802738` | none found |
| `brec_sector_write` | `0xC1802740` | none found |
| `nand_read` | `0xC1801A10` | none found |
| `nand_write` | `0xC1801B30` | none found |
| `nand_adfu_read` | `0xC1801D50` | `msc.ko` |
| `nand_adfu_write` | `0xC1801DC8` | none found |
| `nand_get_cap` | `0xC1801E40` | `vram.ko`, `kerninfo.ko` |
| `update_nand_flash_driver` | `0xC1801CF8` | `msc.ko`, `vram.ko` |
| `nand_update` | `0xC1801C50` | `msc.ko`, `vram.ko` |
| `nand_flush_log` | `0xC1801CA4` | none found |
| `flash_rw_via_usb` | `0xC18014D8` | `msc.ko` |
| `get_nand_flash_type` | `0xC1801E6C` | none found |
| `get_nand_flash_info` | `0xC1801F28` | none found |
| `flash_chg_mode` | `0xC1801738` | `udc.ko` |
| `get_nand_page_size` | `0xC1800C34` | `msc.ko` |
| `rb_dma_irq_wait_enable` | `0xC1801934` | `libmmmcr.so` |

"Looked up by" means the module holds that name as a string and calls `kernel_sym`
(syscall `0x0002003E`) with it; `msc.ko` does this for `flash_rw_via_usb`, for example. `msc.ko` is
the USB mass-storage driver, so it reads and writes the NAND directly while the player is
connected to a PC. The `brec_sector_*` and `get_info_for_mbrec` functions **likely** serve the
upgrade path, which rewrites the boot area.

### The block device (Confirmed)

`sm.drv` uses the kernel's Linux-style block layer: `register_blkdev`, `alloc_disk`, `add_disk`,
`del_gendisk`, `put_disk`, `blk_init_queue`, `elv_next_request`, `end_request`,
`driver_register`. Its driver struct (`0xC1814D8C`) is named `flash`, which gives `/dev/flasha`.
The struct also points to `flash_suspend` (`0xC1801650`), `flash_resume` (`0xC18016A8`) and
`flash_shutdown` (`0xC18016F4`), each of which prints its own name. Other functions it imports
include DMA (`request_act213x_dma`, `get_dma_chan`), interrupts (`request_irq`, for the NAND
ready/busy lines `nand_rb1_irq`/`nand_rb2_irq`) and cache flushing.

### Notable strings

- **FTL:** `_RebuildPageMapTbl`, `_ReadBlkMapTbl`, `_WriteBlkMapTbl`, `_SwapDataAndLogMerge`,
  `_SimpleMergeDataAndLog`, `_MoveDataToLogMerge`, "can't allocate free block from free block
  table", bad-block handling. **Likely** a block-mapped FTL with log blocks that are merged back
  into data blocks.
- **Read retry:** "Hynix 20nm Flash RRT table check failed, no rr parameters can be used!",
  `InitHy20RRTable`, `[RR]`/`[TRR]` retry logs. It supports read-retry tables for Hynix 20 nm
  NAND.
- **Partition checks:** "Nand Check Partition Error!Lba :0x%x,Partition :0x%x".
- **A developer note:** a panic message asks the reader to phone a named developer
  ("panic_nand, please call … right now").

## Not traced yet

- 28 unnamed `libc_sys.ko` functions, including the widely used `0x24`, `0x16`, `0x06`, `0x0E`
  and `0x25`.
- The rest of `fs.ko`'s functions (the operation tables in its `.data`), and what `rearrange.c`
  and `spc.c` do.
- `sm.drv`'s FTL layout on the NAND, and what the descriptor's extra function does.

## Sources

- POSIX threads, semaphores and message queues (function names): <https://pubs.opengroup.org/onlinepubs/9699919799/>
- Linux block drivers (`register_blkdev`, `alloc_disk`, `add_disk`, `del_gendisk`): <https://linux-kernel-labs.github.io/refs/pull/190/merge/labs/block_device_drivers.html>,
  <https://www.oreilly.com/library/view/linux-device-drivers/0596005903/ch16.html>
- ATJ227x reverse-engineering notes (`syscfg.sys` holds the syscall handlers; `/mnt/remotedisk`): <https://pulkomandy.tk/_/_Electronique/_Reverse%20Engineering%20notes%20for%20ATJ227x>
