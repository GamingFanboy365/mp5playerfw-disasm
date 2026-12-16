# ff.fw: `config.app` (start-up and shut-down) and `msg_serv.app` (the message server)

`manager.app` starts `config.app` first (see [`ff_fw_manager.md`](ff_fw_manager.md)).
`config.app` loads the drivers, starts the other system programs and, at the end, turns the
player off. `msg_serv.app` is the "message server". It polls the keys, the battery and the
hot-plug events, and it runs the backlight and power-off timers.

Both programs keep a symbol table and full DWARF debug info, so every function name below is
their own. Labelled listings: `disasm/ff_fw/hidden_disk/apps_config.app.S` and
`apps_msg_serv.app.S`.

| File | Load address | Functions | Source files (DWARF) |
|---|---|---|---|
| `apps/config.app` | `0x69C00000` | 160 | `config_main.c`, `config_drivers.c`, `config_config.c`, plus a FAT/exFAT formatter linked in from a library (`format.c`, no DWARF) |
| `apps/msg_serv.app` | `0x69400000` | 256 | `msg_server_main.c`, `post_msg.c`, `process_msg.c`, `msg_queue.c`, `msg_server_config.c`, `sys_event_monitor.c`, `system_timers.c`, `drv_op_charge.c`, `drv_op_key.c`, `drv_op_lcd.c`, `drv_op_sound.c`, `drv_op_usb_monitor.c`, `drv_op_hdmi_monitor.c`; also `drv_op_gsensor.c`, `test_auto_work.c` and `test_fb_to_bmp.c`, which compiled to nothing |

Both were built from the SDK folder `usdk227c/case_tp/apps/` (the path names the ATJ2273B SDK).

How sure each statement is:
- **Confirmed:** read from debug info, symbols, strings or the code.
- **Likely:** a reasonable reading of the code.
- **Unknown:** written as such.

## The message numbers

**Confirmed:** both programs carry the same `msg_type` enum in their DWARF as `manager.app`
(the enums are byte-for-byte equal). The ranges are:

| Range | Base name | Who handles it |
|---|---|---|
| 100–106 | (none) | `MSG_POWER_OFF` and the `MSG_SHORTCUT_*` keys |
| 1001–1028 | `SYSTEM_BASE` | system events sent to apps (`MSG_APP_QUIT`, `MSG_LOW_VOLTAGE`, card, USB…) |
| 2001–2020 | `PROCESSMANAGER_BASE` | `manager.app` |
| 3000 | `CONFIG_BASE` | no messages are defined |
| 4001–4044 | `MSG_SERVER_BASE` | `msg_serv.app` |
| 5001–5032 | `MENGINE_BASE` | the music engine |
| 7001–7020 | `FMENGINE_BASE` | the FM engine |
| 8000, 9000 | `PHOTO_BASE`, `EBOOK_BASE` | no messages are defined |

Reply types: `MSG_REPLY_NO_REPLY` 0, `MSG_REPLY_SUCCESS` 1, `MSG_REPLY_FAILED` 2. A message is
`msg_apps_t`: type, 1,024 bytes of content, sender PID.

---

# Part 1: `config.app`

## Functions

| Function | Address | What it does |
|---|---|---|
| `main` | `0x69C01690` | the whole start-up, the message loop, then the shut-down (Confirmed) |
| `_config_msg_cb` | `0x69C00F04` | message handler; runs the boot/shut-down stage machine (Confirmed) |
| `get_sys_configs` | `0x69C00020` | reads the start-up flags from the settings (Confirmed) |
| `restore_system_setting` / `store_system_setting` | `0x69C0022C` / `0x69C001EC` | display-output (LCD/TV) setting at boot and at power-off (Confirmed) |
| `set_config_upgrade_flag` | `0x69C002C8` | writes `UPGRADE_FLAG = 0` (Confirmed) |
| `writeback_config` | `0x69C002F4` | `sync_config` then `nandflash_update` (Confirmed) |
| `mount_flash_disk` | `0x69C00A60` | loads `card.ko`, checks, formats if needed and mounts the user disk (Confirmed) |
| `_set_default_font` / `_unset_default_font` | `0x69C00D34` / `0x69C00EBC` | creates or destroys the system font (Confirmed) |
| `config_fb_open`, `conifg_fb_set_display_num`, `config_fb_close` | `0x69C006E4`… | frame buffer set-up (the "conifg" typo is in the symbol) (Confirmed) |
| `hdmi_monitor_device_open` / `_close` | `0x69C00850` / `0x69C008DC` | opens and closes `/dev/hdmi_monitor` (Confirmed) |
| `sound_device_open` / `_close` | `0x69C00920` / `0x69C009DC` | `dlopen libsound.so` and `mmm_ao_open` (Confirmed) |
| `config_lcd_shutoff` | `0x69C003C0` | puts the LCD in standby (`/dev/fb` ioctl `0x5300`) (Confirmed) |
| `config_pm_shutoff` | `0x69C004E0` | the final power-off call (Confirmed) |
| `_install_application_module` | `0x69C00A58` | empty (`jr ra`); never called (Confirmed) |
| `format`, `fs_os_formatfat32`, `fs_os_formatfat16`, `exfat_format`, `is_block_dev_format` | `0x69C049A8`… | linked-in formatter; only `format(…, "fat32")` is used (Confirmed) |

**Confirmed:** `config.app` has one thread (the C runtime's `process_start` creates the main
thread). In `main` it lowers its own scheduling-priority value by one. When booting is
finished it raises it by one again.

## Boot order (`main`)

**Confirmed**, in this order:

1. **Libraries** (`_init`, inlined): `dlopen` of `applib.so`, `gui.so`, `commonui.so`,
   `fusion.so`, `apconfig.so`, `mnavi.so`, `playlist.so` and `style.so`. Their handles go in
   `app_var`. A failure prints "open … err!" and skips the rest of the list. Then
   `applib_init(argc, argv, 1)`.
2. **Display drivers:** `insmod` and `mknod` for `pm.ko`, `fb.ko`, `lcd.ko`, `misc.ko`,
   `fft.ko` and `hantro.ko`.
3. **Test-mode hooks:** see below. Between them it opens the frame buffer
   (`config_fb_open`).
4. **Boot clocks:** `sys_pm_set_clk_domain(s_clk_domain_boot)`, which is `{min 0, max 20}`.
5. **Settings library:** if `apconfig.so` didn't load in step 1, it tries again.
6. **The other drivers:** `key.ko` to `umonitor.ko` (table below).
7. **Device nodes only:** `/dev/upgrade`, `/dev/msc`, `/dev/mtpdrm`, `/dev/tunnel`,
   `/dev/video_in`, `/dev/dsp_ae`, `/dev/udc`, `/dev/uvc`, `/dev/dsp_ad`, `/dev/adrm`.
8. **Devices it keeps open:** `/dev/hdmi_monitor` (`hdmi_monitor_device_open`) and the sound
   output (`sound_device_open`). It also sets the number of displays from
   `TVOUT_DISPLAYER_NUM` (1–3, anything else becomes 1) with frame-buffer ioctl `0x4686`.
9. **Settings:** `get_sys_configs`, `restore_system_setting`, `_set_default_font`.
10. **Start the other programs** (see "Boot paths" below).
11. **User disk:** `mount_flash_disk`.
12. **Message loop:** `register_sys_dispatcher(_config_msg_cb)`, then `get_msg` and
    `dispatch_msg` until the loop is told to exit.
13. **Shut-down** (see below).

## Drivers it loads

`mknod` is called with mode `0x2000` (character device) for all of these. The device number is
shown as the raw `dev_t` value passed. **Likely**, that is `major << 8 | minor`.

| Module | Device node | dev_t | Purpose |
|---|---|---|---|
| `pm.ko` | `/dev/pm` | `0x0200` | power and clock management; `init.exe` already calls its kernel functions (Confirmed from strings `pm_init`, `suspend_device_driver`) |
| `fb.ko` | `/dev/fb` | `0x1D00` | frame buffer; contains `try_test_mode_fbsize` (Confirmed) |
| `lcd.ko` | `/dev/lcd` | `0xF000` | LCD panel and backlight PWM (Confirmed from strings `lcd_backlight.c`, "pwm reg init err") |
| `misc.ko` | `/dev/misc` | `0xFF00` | small clock helper: `request_clkadjust`, `free_clkadjust`, `get_clock` (Confirmed strings; use Likely) |
| `fft.ko` | `/dev/fft` | `0x1400` | **not** a Fourier transform: it is the FreeType font engine (strings `freetype_createfont`, `freetype_setfontsize`, and FreeType's renderer names `smooth-lcd` / `smooth-lcdv`[^ft]) (Confirmed) |
| `hantro.ko` | `/dev/hantro` | `0x10000` | the Hantro video decoder (Confirmed from strings). The dev_t is odd: `0x10000` doesn't fit the `major << 8` pattern of the others |
| `key.ko` | `/dev/key` | `0xE800` | buttons (Confirmed: `key_module_init`) |
| `charge.ko` | `/dev/charger` | `0xEC00` | battery and charger (Confirmed: `charge_module_init`, `charge_adapter_monitor_init`) |
| `fm.ko` | `/dev/fm` | `0xEF00` | FM tuner. Its source path is `fm_lib/rda5807m/…`, so the chip is an RDA5807M[^rda] (Confirmed) |
| `rtc.ko` | `/dev/rtc` | `0xE600` | real-time clock (Confirmed) |
| `kerninfo.ko` | `/dev/kerninfo` | `0xE500` | kernel event queue (`kerninfo_get_msg`/`kerninfo_put_msg`); `msg_serv.app` reads hot-plug events from it (Confirmed) |
| `tvout.ko` | `/dev/tvout` | `0xED00` | composite TV output (Confirmed) |
| `hdmi_mot.ko` | `/dev/hdmi_monitor` | `0xF600` | HDMI hot-plug monitor; it posts to `kerninfo` (Confirmed strings) |
| `hdmi.ko` | `/dev/hdmi` | `0xF100` | HDMI output (Confirmed) |
| `alarm.ko` | `/dev/alarm` | `0xFE00` | alarms ("new alarm error", "query alarm error") (Confirmed) |
| `snd_cfg.ko` | `/dev/snd_cfg` | `0xF300` | sound set-up; exports `set_extpa_state` (external amplifier on/off) (Confirmed) |
| `sndrv.ko` | `/dev/sound` | `0xE700` | sound DMA driver. It's the only module given an `insmod` argument: a pointer to the value `1` (meaning Unknown) |
| `watchdog.ko` | `/dev/wd` | `0xFA00` | hardware watchdog, used by `manager.app` (Confirmed) |
| `umonitor.ko` | `/dev/umonitor` | `0x0A00` | USB cable monitor (see below) |
| `card.ko` | `/dev/card` | `0xFE00`, block | SD card; loaded by `mount_flash_disk`, not by `main` (Confirmed) |

**Confirmed:** `umonitor.ko` gets an `umonitor_arg_t` (type from DWARF):
`vbus_threshold = VBUS_47`, `usbtimer = 500`, `chktimer = 100`, `use_vbus = use_bvld = use_id = 1`,
`use_dp = 0`. The three GPIO-pin fields are never filled in, so they hold whatever was on the
stack. **Likely:** `VBUS_47` means a 4.7 V VBUS threshold, and the driver ignores the pins.

**Confirmed:** the device numbers of `/dev/upgrade`, `/dev/msc` and `/dev/uvc` are all `0x0D00`.
`/dev/udc` is `0x0C00`, `/dev/mtpdrm` is `0x3D00`, `/dev/tunnel` is `0x3C00`, `/dev/video_in`
is `0xF800`, `/dev/dsp_ae` is `0xFC00`, `/dev/dsp_ad` is `0xFB00` and `/dev/adrm` is `0xFD00`.
`init.exe` already created `/dev/mtpdrm` and `/dev/tunnel`, so they are made twice.

**Confirmed:** other programs load the drivers for some of these nodes. `usb.app` loads
`udc.ko` and `msc.ko`, and names `amtp.ko` and `tunnel.ko`, which are not in the firmware. An earlier version of this page said `tp.ko`; the string is `amtp.ko`. `camera.app` loads `udc.ko`, `uvc.ko` and `video_in.ko`.
`msg_serv.app` loads the USB-host drivers. Nothing on the hidden disk loads `gsensor.ko`,
`gpu.ko`, `uview.ko`, `oem.ko` or `shutoff.ko`. (The kernel itself loads `uview.ko`, but only in
the debug run modes 1 and 2; see [`ff_fw_inventory.md`](ff_fw_inventory.md).)

## The test-mode hooks

**Confirmed:**
- `kernel_sym("try_test_mode_fbsize")` is called right after `fb.ko` is in. The function lives
  in `fb.ko`. Next to it are the strings `do_test_mode_fbsize_enable` and
  `do_test_mode_clk_fb_enable`.
- `kernel_sym("try_test_mode_clk")` is called after `config_fb_open`. That function is in
  `pm.ko`.
- Both are called with no real arguments. The result isn't used.
- If a lookup fails, `main` prints "assert failed in file config_main.c at line 244" (or 253).
  For the clock hook it then calls the returned error value anyway, which would crash.

**Likely:** these let a factory or test build change the frame-buffer size and the clocks.
What turns a test mode on is **Unknown**.

## Start-up flags (`get_sys_configs`)

**Confirmed** settings, each read as a 4-byte integer and counted only when it is `1`:

| Setting | Variable | In `config.txt` |
|---|---|---|
| `UPGRADE_FLAG` | `upgrade_flag` | 0 |
| `need_gen_plist` | `plist_flag` | not present (other apps set it) |
| `poweron_enable` | `poweron_enable` | 1 |
| `poweroff_enable` | `poweroff_enable` | 1 |
| `CALIBRATION_WHEN_USB_IN` | `calibrat_when_usb_in` | 0 |
| `TP_CALIBRATION_FLAG` | read only if the previous one is 1 | 1 |
| `USER_FONT_VALID` | if 1, the user disk is mounted early so the font can be read from it | 0 |

**Confirmed:** `calibrat_flag` is set when `CALIBRATION_WHEN_USB_IN = 1` and
`TP_CALIBRATION_FLAG` isn't 1. Despite its name, the code never checks whether USB is
plugged in. With the shipped settings, `calibrat_flag` is 0.

## Settings restore and font

- **Display output (Confirmed):** `restore_system_setting` loads the displayer configuration
  (`sys_load_displayer_config`). If the default output isn't the LCD, it asks applib to
  detect the output (`sys_detect_displayer`). If a different TV output is found, it writes it
  to the `TVOUT` setting. **Likely** this only matters when the player was switched off while
  on TV out. At power-off, `store_system_setting` saves the displayer configuration and
  `sys_set_main_disk(0)`.
- **Font (Confirmed):** `_set_default_font` asks applib for the font file, then
  `gui_create_font(file, 16)`. If that fails, it sets `USER_FONT_VALID = 0` and tries again
  with the default font. When `NANDBASE` is 0 it also turns on a 128 KB glyph cache
  (`gui_config_font_glyph_cache`). The `config.txt` comment says `NANDBASE = 1` means a NAND
  product, else NOR, and it is 1 here.

## The user disk (`mount_flash_disk`)

**Confirmed:**
1. It runs only once (static `already_mounted`).
2. `mknod /dev/flashu` (block), `insmod card.ko`, `mknod /dev/card` (block).
3. If the main disk isn't the internal one (`sys_get_main_disk() != 1`), it stops here.
4. It reads sector 0 of `/dev/flashu`. If bytes 510–511 aren't `55 AA` (the FAT boot-sector
   signature[^bs]), it formats the disk as FAT32.
5. `mkdir /mnt/disk0` and `mount /dev/flashu /mnt/disk0 fat`. If the mount fails, it prints
   "mount %s to %s error! try to format it", formats as FAT32 and mounts again.

**Confirmed:** after a firmware upgrade (`UPGRADE_FLAG = 1`), `main` reads the `UdiskVolume`
setting ("ActDisk" in `config.txt`). It opens `/mnt/disk0` and sets it as the volume label
with `fcntl` commands 34 and 32. **Likely**, the upgrade reformatted the disk and this puts
the label back.

## Boot paths and the stage machine

`config.app` keeps its progress in `invoke_stage` (DWARF enum `invoke_stage_s`):
`STAGE_INIT` 0, `STAGE_ANIMON` 1, `STAGE_CALIBRAT` 2, `STAGE_PLGENR` 3, `STAGE_BOOT_FINISH` 4,
`STAGE_LAUNCHER` 5, `STAGE_MSGSERVER` 6, `STAGE_ANIMOFF` 7, `STAGE_SHUTDOWN_FINISH` 8.

The machine moves on each `MSG_SET_APP_FOREGROUND` (2013). **Likely:** `manager.app` sends this
message to `config.app` whenever a program that `config.app` started exits. `config.app` also
sends it to itself to skip a stage.

**What `main` does (Confirmed):**
- If `poweron_enable = 1`: stage 1, and start `anim_on/anim_on.app` (`MSG_CREAT_APP_SYNC`).
  Otherwise: stage 1, and send itself 2013.
- Then `mount_flash_disk`.
- **Normal boot** (no upgrade, no playlist rebuild, no calibration): it starts both
  `msg_serv.app console` and `launcher/launcher.app console` right away
  (`MSG_CREAT_APP_SYNC`). The "console" argument makes them start quietly (see Part 2).
- Otherwise it starts nothing more and waits for the stage machine.

**The stage machine (`_config_msg_cb` on 2013, jump table at `0x69C059F8`):**

| Stage when 2013 arrives | What happens (Confirmed) | Next stage |
|---|---|---|
| 0 `STAGE_INIT` | nothing | — |
| 1 `STAGE_ANIMON` (boot animation ended) | if calibrating: start `msg_serv.app` and `calibrat/calibrat.app`; else send itself 2013 | 2 |
| 2 `STAGE_CALIBRAT` | if `UPGRADE_FLAG`: clear it. If upgrade or `need_gen_plist`: clear the flag in memory; if the main disk is internal, check the media folders on `/mnt/disk0` and start `pl_gener/pl_gener.app`, else send itself 2013 (stage 3). Else, if calibrated just now: start the launcher and finish booting. Else (normal boot): send `MSG_SET_APP_FOREGROUND_SYNC` (2014) to the launcher, then to `msg_serv.app`, retrying every 10 ms until each replies success, then finish booting | 3 or 4 |
| 3 `STAGE_PLGENR` (playlist builder ended) | start `msg_serv.app` (unless it was started for calibration) and the launcher, then finish booting | 4 |
| 4 `STAGE_BOOT_FINISH` | nothing | — |
| 5 `STAGE_LAUNCHER` (launcher quit during power-off) | send `MSG_KILL_APP` for `msg_serv.app` | 6 |
| 6 `STAGE_MSGSERVER` (message server quit) | if `poweroff_enable = 1`: start `anim_off/anim_off.app` (`MSG_CREAT_APP`); else leave the message loop | 7 or 8 |
| 7 `STAGE_ANIMOFF` (power-off animation ended) | leave the message loop | 8 |

**"Finish booting" (Confirmed):** switch the clock domain from boot (`{0, 20}`) to running
(`{0, 13}`), send `MSG_BOOTUP_FINISH` (2017) to `manager.app` (which then starts the watchdog),
and raise the program's priority value by one. What the clock-domain numbers stand for is
**Unknown**.

**Odd (Confirmed):** in the paths that go through stages 1–3, `msg_serv.app` and the launcher
are started without the "console" argument.

## Messages `config.app` handles

| Number | Name | What it does (Confirmed) |
|---|---|---|
| 100 | `MSG_POWER_OFF` | starts the power-off sequence below |
| 1001 | `MSG_APP_QUIT` | leaves the message loop at once |
| 1022 | `MSG_SET_DEF_FONT_SYNC` | `_set_default_font`; replies success or failed |
| 1023 | `MSG_UNSET_DEF_FONT_SYNC` | `_unset_default_font`; replies |
| 2011 | `MSG_ACTIVE_SYNC` | replies success (an "are you alive" check) |
| 2013 | `MSG_SET_APP_FOREGROUND` | runs the stage machine |
| anything else | | ignored |

`config.app` doesn't handle any card, USB, battery, TV-out or HDMI event itself.

## Power-off sequence

**Confirmed**, from `MSG_POWER_OFF` to the end of `main`:
1. Ignore any more `MSG_POWER_OFF` (`filter_msg(100)`, `clear_sys_msg_queue(100)`) and turn
   off hot-plug event detection (`sys_enable_sys_evt_detect(0)`).
2. Send `MSG_KILL_ALL_USER_APPS_SYNC` (2009) to `manager.app`. If it replies "failed", log an
   error and stop there.
3. If the launcher is running: `MSG_KILL_APP` (2004) for it, then stage 5. Otherwise
   `MSG_KILL_APP` for `msg_serv.app`, then stage 6.
4. The stage machine (stages 5–7 above) stops `msg_serv.app`, plays `anim_off.app`, and leaves
   the message loop.
5. Back in `main`:
   - destroy the font;
   - put the LCD in standby (`config_lcd_shutoff`) and wait 200 ms;
   - close the sound output, `/dev/hdmi_monitor` and the frame buffer;
   - save the display setting and reset the main disk (`store_system_setting`);
   - write the settings back to NAND (`writeback_config`: `sync_config`, `nandflash_update`);
   - `dlclose` `apconfig.so`, drop the clock domain, unregister, `applib_quit`, and `dlclose`
     the other libraries.
6. `os_cpu_save_sr` (**Likely** turns interrupts off), then `config_pm_shutoff`:
   - opens `/dev/pm` and `/dev/umonitor`;
   - reads the USB connection with umonitor ioctl `0x4800`. If nothing is connected, it also
     sends ioctl `0x4807` (meaning **Unknown**);
   - prints "system will enter shutoff" and calls `/dev/pm` ioctl 8. The argument is **10** if
     a USB cable is connected, else **11**.

   **Likely:** 11 is a full power-off. 10 is a different mode used while the cable powers the
   board (charging); its exact meaning is **Unknown**.
7. If that call returns, something went wrong. It prints "after insmod shutoff, result:%d..print
   this is shutoff failed" and removes the drivers in this order: `card`, `umonitor`, `alarm`,
   `tvout`, `kerninfo`, `rtc`, `video_in`, `fm`, `sndrv`, `charge`, `key`, `fb`, `lcd`,
   `hantro`, `pm`, `fft`, `watchdog`. Then `main` returns.

**Odd (Confirmed):**
- The message talks about "insmod shutoff", but `config.app` never loads `shutoff.ko`. Nothing
  else on the hidden disk does either. The string is left over from an older design.
- The rmmod list removes `video_in.ko`, which `config.app` never loaded. It leaves out
  `misc.ko`, `hdmi_mot.ko`, `hdmi.ko` and `snd_cfg.ko`.

---

# Part 2: `msg_serv.app`, the message server

## What it is

**Confirmed:** one program with one thread. Everything runs from its message loop:
- the applib message handler `_proc_sys_msg`;
- seven applib timers.

**Likely:** applib runs the timer callbacks inside the same `get_msg` / `dispatch_msg` loop.
The program does the following:
- reads the buttons and passes key events to the GUI through a POSIX message queue;
- watches the battery and the charger, and asks for a power-off when the battery is flat;
- reads hot-plug events from `/dev/kerninfo`, mounts and unmounts cards and USB disks, and
  tells the foreground app;
- turns the backlight off when idle (the "screensaver"), and runs the auto-power-off and sleep
  timers;
- owns the volume, key click and system tones (through `libsound.so`);
- publishes a 40-byte hardware status (`HARDWARE_STATUS` setting) that `commonui.so` reads.

## Start-up (`main`)

**Confirmed**, in order:
1. Raise its own priority value by one. Touch 20 KB of stack, one byte per 4 KB page
   (`_stack_trunc`; **Likely** to make sure the stack pages exist).
2. `dlopen` `applib.so` and `apconfig.so`; `applib_init(argc, argv, 1)`.
3. **The "console" argument:** `is_console = 1` when `argv[1]` is "console" (any case).
4. Read its 12 settings (`msg_server_cfg_init` / `_read_all`, table below). Then it forces
   `SLEEP_TIME` to 0 and writes it back. **So the sleep timer is switched off at every boot.**
5. Create the key queue `/tmp/ucgui/.gui_key_fifo` (`msg_queue_init`): 16 messages of 16 bytes,
   opened write-only and non-blocking. If it already exists, it opens it without creating it.
6. Open `/dev/key`, drain up to 10 old key codes, and set `long_key_time = 36` and
   `hold_key_interval = 2` (`key_para_init`).
7. Open `/dev/umonitor`, `/dev/charger`, `/dev/lcd` and `/dev/fb`. Set the backlight to
   `BACKLIGHT_BRIGHTNESS`.
8. Build the g-sensor axis matrix from `SCREEN_MODE`, `SCREEN_A_ANGLE` and `SCREEN_X/Y/Z`
   (the g-sensor is never read, see "Unused" below).
9. Open `/dev/kerninfo` for events (`sys_evt_monitor_open_dev`). Open the sound output and
   apply the `VOICE_*` settings (`sound_param_init`).
10. Clear and publish the hardware status.
11. Create the four server timers, each stopped right after creation:

| Timer | Period | Callback |
|---|---|---|
| `key` | 60 ms | `_msg_key_server` |
| `keylock` | 500 ms | `_msg_keylock_server` |
| `charge` | 500 ms | `_charge_server` |
| `sys_evt` | 100 ms | `_sys_event_server` |

12. Load the three system timers, then start and stop them.
13. **If not console:** start everything now (`_start_times`). **If console:** wait. Timers
    start when `config.app` sends `MSG_SET_APP_FOREGROUND_SYNC` (2014). That happens after the
    boot animation, so keys and power-off timers stay idle while `anim_on.app` plays.
    **Confirmed:** `launcher.app` also checks for a "console" argument.
14. Register `_proc_sys_msg`, create the global queue `/global_mq/foreground_app`, and run the
    message loop.
15. On exit: delete the queue, stop all timers, clear the hardware status, close every
    device, and free the settings.

**Confirmed:** `timers_id_t` has seven slots: `key`, `keylock`, `charge`, `sys_evt`,
`g_sensor`, `rise_clk`, `tp`. `g_sensor` and `tp` are never created, but `_start_times` still
calls `restart_timer` on the empty `tp` slot. `rise_clk` is a 2-second one-shot timer, made on
the first key press.

## Its settings (`g_msg_server_cfgs`)

| # | Setting | Type | Built-in default | In `config.txt` | Used for (Confirmed) |
|---|---|---|---|---|---|
| 0 | `SCREEN_MODE` | text | "Vertical" | "Horizontal" | g-sensor matrix only |
| 1 | `BACKLIGHT_BRIGHTNESS` | number | 3 | 4 | backlight level at start and after reset |
| 2 | `BACKLIGHT` | number | 0 | — | read, never used |
| 3 | `BACKLIGHT_DURATION` | number | 0 | 60 | screensaver timer (seconds) |
| 4 | `IDLE_ON` | number | 0 | — | read, never used |
| 5 | `IDLE_TIME` | number | 0 | 0 | auto power-off ("standby") timer (seconds) |
| 6 | `SLEEP_ON` | number | 0 | — | read, never used |
| 7 | `SLEEP_TIME` | number | 0 | 0 | sleep ("timed shutdown") timer; forced to 0 at boot |
| 8 | `GSENSOR_SHAKE_SUPPORT` | text | — | "off" | never used |
| 9 | `GSENSOR_SHAKE_THRESHOLD` | number | 1500 | 2000 | only in the unused g-sensor code |
| 10 | `UHOST_SUPPORT` | text | "on" | "on" | "off" hides USB-host events |
| 11 | `CARD_SUPPORT` | text | "on" | "on" | "off" hides card events |

**Likely** units: the timer values are multiplied by 1,000 before use, so they are seconds.
A value of 0 switches the timer off.

## Keys (`_msg_key_server`, every 60 ms)

**Confirmed:**
1. Read up to 10 de-bounced key codes from `/dev/key` (4 bytes each).
2. `process_key_event` turns them into `key_event_t` (value plus type). If more than one key
   bit is set at once, the code is dropped.

   **Likely:** a long press is reported after 36 ticks (about 2.2 s) and a repeat ("hold")
   every 2 ticks after that. The key values and types are the DWARF `KEY_*` and `KEY_TYPE_*`
   enums (see [`ff_fw_keys.md`](ff_fw_keys.md)).
3. **On every key down:**
   - raise the clocks to the `{20, 20}` domain for 2 seconds (`_set_key_rise_clk_domain`);
   - play the key click if `KEY_TONE_ON`, the "enable" flag and `KEY_TONE_AUTO_PLAY` are all
     on. A long power-key press is excluded.
4. Restart the screensaver and auto-power-off timers.
5. **If the backlight is off:** the key only turns it back on. Its later events (long, up) are
   dropped until a new key goes down.
6. **If the key lock is on:** the key is dropped. A `MSG_KEYLOCK` broadcast in this branch can
   never run, because the compiled test compares two constants.
7. **Key mapping** (if enabled; on by default). The built-in table has two active entries:

   | Key | Becomes |
   |---|---|
   | `KEY_LEFT` (any type) | `KEY_L` |
   | `KEY_RIGHT` (any type) | `KEY_R` |

   Apps can switch entries on or off with `MSG_SET_KEY_MAPPING_SYNC`, and all mapping with
   `MSG_SET_KEY_MAPPING_ENABLE_SYNC`.
8. Post the event to `/tmp/ucgui/.gui_key_fifo` (`post_key_msg`). A new event is dropped when
   the queue has 15 or more messages. A `KEY_TYPE_HOLD_UP` event is always sent.
9. **Shortcuts** (if enabled; on by default), sent to every app with `broadcast_msg`:

   | Key | Message |
   |---|---|
   | `KEY_ONOFF_LONG`, key down | `MSG_POWER_OFF` (100) |
   | `KEY_B`, long press | `MSG_SHORTCUT_RETURN` (105) |

10. A long press of `KEY_SELECT` toggles mute (`sound_set_mute`).
11. After each poll it reads `TVOUT_DISABLE_EXT_PA`. If that is 1 and the output isn't the LCD,
    it turns the external amplifier off (`set_extpa_state(0)` from `snd_cfg.ko`). The
    setting isn't in `config.txt`, so **Likely** this never runs. It costs a settings read
    16 times a second.

**Key lock (`_msg_keylock_server`, every 500 ms; Confirmed):** reads the lock with `/dev/key`
ioctl `0x10150001`. When it changes it updates the hardware status and broadcasts
`MSG_KEYLOCK` (1003) or `MSG_KEYUNLOCK` (1004). Nothing is sent for "unlocked" on the first
poll.

## Battery (`_charge_server`, every 500 ms)

**Confirmed:**
- **On external power:** if the USB line is B (PC) or adaptor, or the adaptor flag is set, all
  battery counters are reset.
- **On battery:**
  - it reads the voltage (`/dev/charger` ioctl `0x10180006`) and averages 10 samples (5 s);
  - if the average is at or below `s_voltage_power_off` (built in as 81, `LI330`), it
    broadcasts `MSG_POWER_OFF` (100);
  - every 40 ticks (20 s), if the average is at or below `s_voltage_low_voltage` (89, `LI350`),
    it broadcasts `MSG_LOW_VOLTAGE` (1002). The third such warning in a row also broadcasts
    `MSG_POWER_OFF`.
- **Every tick:** it refreshes the charge status, the extra status bits, the app-level status,
  the voltage and the "shown" voltage (ioctls `…0A`, `…0B`, `…06`, `…07`), and rewrites
  `HARDWARE_STATUS`.

**Confirmed:** the `LIxxx` names are the DWARF `charge_voltage_e` enum (`LI330` = 81,
`LI350` = 89). **Likely** they stand for 3.30 V and 3.50 V.

**Odd (Confirmed):** `config.txt` sets `VOLTAGE_POWER_OFF = "LI340"` and
`VOLTAGE_LOW_VOLTAGE = "LI350"`, but `msg_serv.app` never reads them. `charge_para_init` is
empty, and the 34-entry `voltage_map` string table ("LI210" … "LIMAX") is never used. So the
cut-off is the built-in `LI330`, not the configured `LI340`.

## Hot-plug events (`_sys_event_server`, every 100 ms)

**Confirmed:** `/dev/kerninfo` ioctl 1 returns a raw event. `sys_evt_monitor_get_evt` masks it
with `0xFC0000FF` and translates it to the DWARF `sys_evt_type_e`. The USB-disk events carry
the disk's LUN in bits 8–15.

| Raw code | `SYS_EVT_*` | What `msg_serv.app` does | Message to the foreground app |
|---|---|---|---|
| `0x04000000` | `USB_A_IN` (2) | `insmod ucore.ko`, `uhc.ko` (USB host stack) | — |
| `0x04000001` | `USB_A_OUT` (6) | `rmmod uhc.ko`, `ucore.ko` | — |
| `0x04000002` | `USB_B_IN` (8) | asks umonitor for the cable type (ioctl `0x4804`), starts charging. PC cable: status usb=1, line B | `MSG_USB_B_IN` (1011) |
| | | wall adaptor on the USB socket: line `ADAPTOR` | `MSG_USB_ADAPTOR_IN` (1013) |
| `0x04000003` | `USB_B_OUT` (9) | stops charging, clears usb/line | `MSG_USB_B_OUT` (1012), also when an adaptor is pulled |
| `0x04000006` | `ADAPTER_IN` (10) | starts charging, adapter=1 | `MSG_ADAPTOR_IN` (1015) |
| `0x04000007` | `ADAPTER_OUT` (11) | stops charging, adapter=0 | `MSG_ADAPTOR_OUT` (1016) |
| `0x08000000` | `USB_HOST_DISK_IN` (3) | `insmod usb_stor.ko` | — |
| `0x08000001` | `USB_HOST_DISK_OUT` (7) | clears usb status, `rmmod usb_stor.ko` | — |
| `0x08000002` | `USB_HOST_DISK_READY` (4) | `mknod /dev/ustorA`+LUN (block, dev `0x4600 + 8·LUN`), mount on `/mnt/external` as FAT; usb=1, line A; one disk at a time | `MSG_USB_HOST_DISK_IN` (1008); on mount failure 1008 then `MSG_USB_HOST_DISK_INIT_FAILED` (1009) |
| `0x08000003` | `USB_HOST_DISK_UNREADY` (5) | if it's the mounted LUN: unmount `/mnt/external` | `MSG_USB_HOST_DISK_OUT` (1010) |
| `0x0C000000` | `CARD_IN` (12) | calls the kernel's `card_init` (from `card.ko`) | — |
| `0x0C000002` | `CARD_READY` (13) | mount `/dev/card` on `/mnt/card` as FAT; card=1 | `MSG_CARD_IN` (1005); on failure 1005 then `MSG_CARD_MOUNT_FAILED` (1026) |
| `0x0C000003` | `CARD_ERR` (14) | — | `MSG_CARD_IN` (1005) then `MSG_CARD_INIT_FAILED` (1006) |
| `0x0C000001` | `CARD_OUT` (15) | card=0, unmount `/mnt/card` | `MSG_CARD_OUT` (1007) |
| `0x10000000` | `ALARM_IN` (16) | `/dev/alarm` ioctl 3 (`ALARM_GET_CLOCK`); only if `mode_no` is 1 | `MSG_TVIN_ALARM_IN` (1017), content = clock number |

**How messages are sent (Confirmed):** these go to the global queue `/global_mq/foreground_app`
with `send_async_msg_to_global_mq`, not to every app. **Likely**, applib delivers that queue to
whichever app is in front. Plug and alarm events also turn the backlight back on and restart
the idle timers.

**Main disk (Confirmed):** the main disk is the one apps use for media: 1 internal, 2 card,
3 USB disk (DWARF `HOTPLUGIN_DEV_TYPE_*`).
- If there was no main disk, a newly mounted card or USB disk becomes the main disk.
- When the main-disk card or USB disk is removed, the other external disk takes over if it is
  there. If not, the main disk becomes 0.
- Each time, the media folders are checked (`sys_check_media_dir`), and the foreground app gets
  `MSG_NEED_GEN_PLIST` (1025) then `MSG_MAIN_DISK_CHANGED` (1024). When the main disk becomes 0,
  only 1024 is sent.

**Filters (Confirmed):** `UHOST_SUPPORT = "off"` turns events 2, 3, 4, 6 and 7 into "no event".
`CARD_SUPPORT = "off"` does the same for 12, 13 and 15 (not 14).

**Not watched (Confirmed):** there is no event for headphones, TV-out or HDMI. Hot-plug
detection of HDMI goes through `hdmi_mot.ko` and `kerninfo`, but `msg_serv.app` has no code
for it. Its own `hdmi_monitor_device_open` is never called. **Likely:** TV/HDMI output is
detected only by applib (`sys_detect_displayer`) when an app asks. `config.txt` has
`TVOUT_DETECT_ENALBE = 0`, with a comment that auto-detect costs 30 mA. Only the TV-in
recording alarm is handled; other alarm modes are ignored here.

## Timers: backlight, auto power-off, sleep

`sys_timers[3]` (DWARF `sys_timer_t`), all one-shot:

| # | Name | Attribute | Time from | When it fires (Confirmed) |
|---|---|---|---|---|
| 0 | "screensaver" | idle | `BACKLIGHT_DURATION` | unless the foreground app forbids it, save the backlight level and set it to 0. Turning it back on waits 200 ms, then restores the level. There is no picture: the "screensaver" is just backlight off |
| 1 | "standby" | idle | `IDLE_TIME` | unless forbidden: if the battery is charging, wait 3,000 more and try again; else broadcast `MSG_POWER_OFF`. So "standby" is auto power-off |
| 2 | "shutdown" | normal | `SLEEP_TIME` | unless forbidden: stop all three timers and broadcast `MSG_POWER_OFF`. If forbidden, remember it; `MSG_RESET_TIMED_SHUTDOWN_SYNC` tries again |

The idle timers (0 and 1) restart on every key press and every plug event.

**Unknown:** the unit of the 3,000 wait. The value is stored straight into the timeout field,
and the other timeouts there are in ms.

## Messages `msg_serv.app` handles (`_proc_sys_msg`)

All **Confirmed**. "Reply" means it answers the sender with `reply_sync_msg`.

| Number | Name | What it does |
|---|---|---|
| 1001 | `MSG_APP_QUIT` | turn the backlight back on, leave the loop |
| 1018 | `MSG_RESET_DEFAULT_CFG` | re-read settings, reload and restart timers, reset backlight and sound |
| 2011 | `MSG_ACTIVE_SYNC` | reply success |
| 2014 | `MSG_SET_APP_FOREGROUND_SYNC` | if started as console: start all timers now. Reply |
| 4001 | `MSG_SET_KEY_TONE_ON` | key click on/off; switching on is put off until the "enable" flag is set |
| 4002 | `MSG_SET_KEY_TONE_ENABLE` | enable flag; carries out a put-off "on" |
| 4003 | `MSG_KEY_TONE_PLAY` | play the key click |
| 4004 / 4005 / 4006 | `MSG_SET_TP_TONE_ON` / `_ENABLE` / `MSG_TP_TONE_PLAY` | the same for touch-panel clicks |
| 4007 | `MSG_SYS_TONE_PLAY` | play the sound file named in the content |
| 4008 | `MSG_SET_SYS_EVT_DETECT_ON_SYNC` | start or stop the hot-plug timer. Reply. (`config.app` turns this off at power-off) |
| 4009 | `MSG_SET_SCREENSAVER_TIME_SYNC` | set timer 0 (also stored in `BACKLIGHT_DURATION`). Reply |
| 4010 | `MSG_SET_AUTO_STANDBY_TIME_SYNC` | set timer 1. Reply |
| 4011 | `MSG_SET_TIMED_STUTDOWN_TIME_SYNC` | set timer 2 (the typo is in the enum). Reply |
| 4012 | `MSG_SET_LCD_BACKLIGHT_SYNC` | set the backlight level. Reply |
| 4013 | `MSG_GET_LCD_ATTR_SYNC` | reply with rotation, width and height (`/dev/lcd` ioctl `0x4702`) |
| 4014 | `MSG_SET_CHARGE_PARAM_SYNC` | `charge_set_param` (max voltage, max current, added time). Reply |
| 4015 | `MSG_SET_CHARGE_START_SYNC` | start or stop charging. Reply |
| 4016 | `MSG_GET_CHARGE_STATUS_SYNC` | refresh, reply with the app-level charge status |
| 4017 | `MSG_SET_CHARGE_COMPENSATION_SYNC` | `/dev/charger` ioctl `0x1018000D`. Reply with the result |
| 4018 | `MSG_SET_KEY_MAPPING_SYNC` | switch a key-mapping entry on or off. **No reply**, despite `_SYNC` |
| 4019 / 4020 | `MSG_SET_VOLUME_SYNC` / `MSG_GET_VOLUME_SYNC` | set or get the volume. Reply |
| 4021 / 4022 | `MSG_ENTER_FM_VOLUME_MODE_SYNC` / `MSG_EXIT_…` | use the FM volume table. Reply |
| 4023 | `MSG_GET_HW_STATUS_SYNC` | refresh, reply with the whole 40-byte `hw_status_t` |
| 4030 | `MSG_RESET_SYS_IDLE_TIMERS_SYNC` | restart timers 0 and 1. Reply |
| 4031 / 4032 | `MSG_RESET_AUTO_STANDBY_TIMER_SYNC` / `MSG_RESET_SCREENSAVER_TIMER_SYNC` | restart one timer. Reply |
| 4033 / 4034 | `MSG_ENTER_SCREENSAVER_SYNC` / `MSG_EXIT_SCREENSAVER_SYNC` | backlight off or on. Reply |
| 4035 | `MSG_DUAL_TVOUT_SWITCH_SYNC` | turn dual-display mode on or off (`g_double_display_mode`); restarts the idle timers. Reply |
| 4036 | `MSG_SET_KEY_SERVER_ENABLE_SYNC` | empty the key buffer, then start or stop the key timer. **No reply** |
| 4037 | `MSG_RESET_TIMED_SHUTDOWN_SYNC` | carry out a put-off sleep power-off. Reply |
| 4038 | `MSG_SET_SHORTCUT_ENABLE_SYNC` | shortcuts on/off. Reply |
| 4039 / 4040 | `MSG_INC_VOLUME_SYNC` / `MSG_DEC_VOLUME_SYNC` | volume ±1. Reply |
| 4041 / 4042 | `MSG_ENTER_HDMI_VOLUME_MODE_SYNC` / `MSG_EXIT_…` | use the HDMI volume table. Reply |
| 4043 | `MSG_SET_KEY_MAPPING_ENABLE_SYNC` | key mapping on/off. Reply |
| 4024–4029 | g-sensor messages | not handled |
| 4044 | `MSG_SET_TP_SERVER_ENABLE_SYNC` | not handled |

**Likely:** a sender of a `_SYNC` message that gets no reply (4018, 4036, and the unhandled
4024–4029 and 4044) waits until applib times out.

## Sound

**Confirmed:**
- `sound_param_init` reads these settings:
  - `VOICE_VOLUME` and `VOICE_MAX_VOLUME`;
  - software volume, the "Europe" volume limit, the fixed system-tone volume;
  - fade time, EQ bands, spectrum mode, hardware EQ, `VOICE_HDMI_MODE`;
  - `KEY_TONE_*` and `TP_TONE_*`.
- It sends these to the `libsound.so` output with `mmm_ao_cmd` (commands `0x4D414Fxx`).
- There are six 41-step volume tables: standard and Europe, each in normal, HDMI and FM
  versions.
- On every volume change it calls `set_extpa_state(2)` at volume 0, else `set_extpa_state(3)`.
  **Likely**, this mutes the external amplifier at zero volume.

## Messages `msg_serv.app` sends: summary

| Message | To | When |
|---|---|---|
| `MSG_POWER_OFF` (100) | all apps (broadcast) | power key long press, flat battery, auto power-off, sleep timer |
| `MSG_SHORTCUT_RETURN` (105) | all apps | `KEY_B` long press |
| `MSG_LOW_VOLTAGE` (1002) | all apps | low battery, every 20 s |
| `MSG_KEYLOCK` / `MSG_KEYUNLOCK` (1003/1004) | all apps | lock switch changes |
| 1005–1013, 1015–1017, 1024–1026 | foreground app (`/global_mq/foreground_app`) | hot-plug and alarm events (table above) |
| key events (16-byte `input_gui_msg_t`) | the GUI, via `/tmp/ucgui/.gui_key_fifo` | every key |

Never sent by `msg_serv.app`: `MSG_USB_ADAPTOR_OUT` (1014), `MSG_DISPLAYER_CHANGED` and
`MSG_DISPLAYER_RESET` (1027/1028), `MSG_GSENSOR_*`, and the other `MSG_SHORTCUT_*` (101–104,
106).

## Unused or odd in `msg_serv.app`

**Confirmed** never called (no call and no address taken):
- `hdmi_monitor_device_open` / `_close`;
- `drv_op_lcd_enter_standby` / `_exit_standby` / `_is_standby`;
- `drv_op_pm_enter_standby` / `_exit_standby` (`/dev/pm` ioctls 18/19);
- `lcd_enter_backlight_drop` / `lcd_exit_backlight_drop`;
- `sound_set_key_tone_auto_play`, `sound_set_tp_tone_auto_play`;
- `usb_monitor_para_init`, `usb_get_connect`, `usb_set_interrupt_status`;
- `msg_server_cfg_write_all`, `get_sys_timer_timeout`;
- `process_tp_event`, `process_gsensor_event`, `gsensor_get_rotation`.

The g-sensor code would broadcast rotation and shake messages, but nothing polls the g-sensor,
and no program loads `gsensor.ko`. Touch-panel input isn't read either. The settings `BACKLIGHT`,
`IDLE_ON`, `SLEEP_ON` and `GSENSOR_SHAKE_SUPPORT` are read and then ignored.

**Also odd (Confirmed):**
- the configured battery thresholds are ignored (see "Battery");
- the dead `MSG_KEYLOCK` branch in the key server;
- `restart_timer` is called on the never-created `tp` timer;
- a `USB_B_IN` whose cable-type query fails sends a message of type 0 (`MSG_NULL`);
- three empty source files: `drv_op_gsensor.c`, `test_auto_work.c`, `test_fb_to_bmp.c`.

---

## Not done yet

- What the `/dev/pm` ioctl 8 arguments 10 and 11 do inside `pm.ko`, and umonitor ioctl
  `0x4807`.
- What `try_test_mode_fbsize` (in `fb.ko`) and `try_test_mode_clk` (in `pm.ko`) check, and
  how a test mode is turned on.
- What the clock-domain numbers (`{0,20}`, `{0,13}`, `{20,20}`) mean in `pm.ko`.
- The meaning of `sndrv.ko`'s insmod argument (1), and whether the unfilled GPIO fields of the
  `umonitor.ko` argument matter.
- Confirm in `applib.so` how `/global_mq/foreground_app` reaches the foreground app, how
  `broadcast_msg` works, and what happens to an unanswered `_SYNC` message.
- Confirm that `manager.app` sends `MSG_SET_APP_FOREGROUND` to `config.app` when a program it
  started exits (the stage machine depends on it).
- Whether `apconfig.so` has built-in defaults for keys missing from `config.txt`
  (`HARDWARE_STATUS`, `TVOUT_DISABLE_EXT_PA`, `BACKLIGHT`, `IDLE_ON`, `SLEEP_ON`,
  `need_gen_plist`). The analysis above assumes it doesn't.
- The exact long-press and hold timing in `process_key_event`, and the unit of
  `wait_charge_finish_interval`.
- The `mmm_ao_cmd` command numbers (`0x4D414Fxx`) and the six volume tables.
- Which programs handle `MSG_SHORTCUT_RETURN`, `MSG_LOW_VOLTAGE` and the hot-plug messages.

## Sources for outside facts

[^ft]: FreeType's LCD renderer modules were named `smooth-lcd` and `smooth-lcdv` until a 2020
    change merged them into `smooth`:
    [ftsmooth.c (Skia mirror, VER-2-8)](https://skia.googlesource.com/third_party/freetype2/+/VER-2-8/src/smooth/ftsmooth.c),
    [freetype-commit, May 2020](https://lists.gnu.org/archive/html/freetype-commit/2020-05/msg00018.html).
[^rda]: RDA5807M: a single-chip broadcast FM stereo radio tuner, controlled over a serial bus:
    [RDA5807M datasheet (radiolocman mirror)](https://www.radiolocman.com/datasheet/data.html?di=642795),
    [datasheetcafe copy](https://www.datasheetcafe.com/rda5807m-pdf-23618/).
[^bs]: A FAT boot sector ends with the bytes `55 AA` at offsets 510–511:
    [FAT notes (aeb.win.tue.nl)](https://aeb.win.tue.nl/linux/fs/fat/fat-1.html),
    [OSDev wiki: FAT](https://wiki.osdev.org/FAT).
