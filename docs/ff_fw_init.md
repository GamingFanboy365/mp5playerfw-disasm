# ff.fw: `init.exe`, the first user program

The kernel loads `init.exe` at `0x79000000` once its own modules are in (see
[`ff_fw_boot.md`](ff_fw_boot.md)). It's small (8,508 bytes, about 7.7 KB of code) and
stripped, but it calls everything through syscall stubs and logs with its own
`__func__` names, so most of it can be read directly. Labelled listing:
`disasm/ff_fw/init.exe.S`; names are in [`ff_fw_symbols.tsv`](ff_fw_symbols.tsv).

How sure each statement is:
- **Confirmed:** read from strings, syscall numbers or the code.
- **Likely:** a reasonable reading of the code.
- **Unknown:** written as such.

## Functions

| Address | Name | What it does |
|---|---|---|
| `0x7900131C` | `__start` | ELF entry. Registers the process with the kernel, then starts `process_start` as a detached thread (Confirmed) |
| `0x79001210` | `process_start` | Loads `libc_fs.so` (tries twice), calls `init_main`, then `exit` (Confirmed) |
| `0x79000818` | `init_main` | the whole start-up sequence below (name Likely, from "init main fail") |
| `0x790002FC` | `set_default_date_time` | reads `TIME` and `DATE` from the settings, checks them ("date format error") and sets the clock (Confirmed) |
| `0x790001A0` | `reset_drm_time` | opens `/dev/rtc`, resets the DRM clock and sets `DRM_TIME_OFF` (Likely) |
| `0x7900013C` | `parse_decimal` | turns digits into a number; used by `set_default_date_time` (Likely) |
| `0x790011A0` | `run_ctors` | calls each function in a list at `0x7900200C` until a zero entry (Likely) |
| `0x79001520`… | stubs | 48 one-syscall stubs, from `0x79001588` on |

## Start-up sequence (`init_main`)

**Confirmed** order, with the log message each step prints on failure:

1. **`vram.ko`:** `insmod vram.ko` ("insmod vram.ko fail"). Despite the name, this is a NAND-backed
   store for firmware-info and DRM records, not video memory (see [`ff_fw_drivers_av.md`](ff_fw_drivers_av.md)).
2. **Clocks and power:** looks up kernel functions by name with `kernel_sym` and calls
   them:
   - `set_fwinfo` / `get_fwinfo`;
   - `set_ddr_param4vdd`;
   - `set_clktrees` ("pm src %d");
   - `do_dvfs_mdfyclks_enable` and `do_dvfs_uview_enable`, which turn on dynamic clock
     and voltage scaling.

   In one branch it also looks up `ostasksw_debug_cfg` and calls `config_pcnt` twice.
   That's probably a task-switch profiling option; what selects the branch is
   **Unknown**.
3. **Devices:** `mknod /dev/vram`.
4. **File system:** `insmod fs.ko` ("insmod fs.ko fail"). Then it opens `/dev/vram` and
   checks it with `ioctl` 0 ("open /dev/vram fail", "ioctl fail").
5. **The hidden disk:**
   - `mknod /dev/flasha`;
   - `mkdir /mnt/diska`;
   - `mount /dev/flasha /mnt/diska` as `fat` ("mount fail rc %x").
6. **More devices:** `mknod` for `/dev/mtpdrm`, `/dev/tunnel` and `/dev/rtc`, and
   `mkdir /mnt/diska/sys`.
7. **Settings:** `dlopen apconfig.so`.
8. **MTP check:** tries to open `/mnt/sdisk/amtp.ko`, and remembers whether it exists
   (`amtp_present`, `0x79002014`).
9. **Settings check:** syscall `0x00110005`, which **likely** checks the settings file.
   On failure: "check_config_bin error, reset all config" and `reset_all_config`. Then
   the `UPGRADE_FLAG` setting is read and cleared.
10. **Clock:** opens `/dev/rtc` and sends `ioctl` 7, **likely** "is the time set?". If that
    fails, or `/dev/rtc` can't be opened ("open rtc fail", logged as `check_date_time`), it
    runs `set_default_date_time`.
11. **DRM clock:** if `amtp.ko` was found, reads `DRM_TIME_OFF`, or resets the DRM clock
    with `reset_drm_time` ("get drm_tim_off config fail, reset drm time now").
12. **Environment:** reads the `env` setting (1 KB) and passes it to the process
    environment ("get config CFG_ENV!").
13. **Hand-off:** `execlp("manager.app")`, then sleeps in a loop forever. If
    `apconfig.so` didn't load, it prints its error messages and still starts
    `manager.app`.

`manager.app` then starts the launcher (see [`ff_fw_launcher.md`](ff_fw_launcher.md)).

## The DRM / MTP path

There's a second branch, taken when a value filled in by `insmod vram.ko` is `-1`.
**Confirmed** from the code, though what makes `vram.ko` return `-1` is **Unknown**:
1. It sets `UPGRADE_FLAG` and runs `set_default_date_time`.
2. It loads `libmdrm.so` and calls its `amtp_wmdrmpd_command`. WMDRM-PD is Windows Media
   DRM for portable devices, used over MTP.
3. It clears the DRM store `/mnt/sdisk/HDSFrame.hds` with `clear_hds` ("Clear HDS
   region error %d").
4. It then rejoins the normal sequence at step 10.

`libmdrm.so` and `amtp.ko` aren't in this firmware, and `HDSFrame.hds` ships as 4 KB of
zeros. So this is Windows Media DRM support from Actions' SDK that this product doesn't
use (see [`ff_fw_unused.md`](ff_fw_unused.md)).

## Syscall `0x0011xxxx` (`apconfig.so`)

`init.exe` is one of the few callers of the settings module's housekeeping calls:

| Syscall | Name | Source |
|---|---|---|
| `0x00110000` | `get_config` | stub names (33 modules) |
| `0x00110001` | `set_config` | stub names |
| `0x00110003` | `reset_all_config` | stub name |
| `0x00110004` | `clear_hds` | stub name |
| `0x00110005` | (settings check) | **Likely**, from the failure message; no module names it |
| `0x00110006` | `sync_config` | stub names |

Reading `init.exe` showed that `tools/syscall_names.py` missed stubs for function 0 of
each module. Those are only two instructions (`lui v1,MOD / syscall`), with no `ori`.
The tool now recognises them, which names 13 more syscalls, including `open`
(`0x00060000`) and `get_config` (`0x00110000`). It also corrected one wrong name,
`0x00150001`, which is `mmm_ai_cmd`, not `mmm_ai_open`.
