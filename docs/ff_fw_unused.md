# `ff.fw`: unused and leftover content

Content in firmware 1 (`ff.fw`, Actions ATJ2279B, version `1.1.10.200710`) that the device
never uses or cannot use, or that was left over from other products and from development.
Wiki versions of this page are in [`../wiki/`](../wiki/).

Each item is marked with how sure the finding is:

| Mark | Meaning |
|---|---|
| **Confirmed** | Nothing in the firmware refers to it (searched all 224 package files and every file on the hidden disk), or the code that would use it is missing |
| **Likely** | Strong indirect evidence (for example, sized for a screen this device doesn't have), but the code that picks it hasn't been traced yet |

The screen is **800×480**. The LCD drivers (`lcd.bin`, `lcd.ko`) load the constants 800 and 480
and never 272. The launcher layout's root is 800×480, and so are the boot logo and launcher wallpaper.
The UI theme is still *named* `s480272_style_1`.

The graphics are in [`../wiki/`](../wiki/), named as the wiki `[[File:]]` links expect.
To regenerate them, use `tools/actions_pic.py`.

## Graphics

### Stock "Welcome" and "Goodbye" animations (480×272): Likely

`anim_on.res` and `anim_off.res` each hold two frame sets:

| App | 800×480 set (fits the screen) | 480×272 set (leftover) |
|---|---|---|
| power-on (`anim_on`) | 17 frames (`PIC18`–`PIC34`): a slideshow of fighting-game artwork added by the vendor | 17 frames (`PIC1`–`PIC17`): Actions' stock blue-tile animation; a ball with a "c" drops into place to spell "welcome" |
| power-off (`anim_off`) | 1 frame (`PIC15`): "Bye Bye" on black | 14 frames (`PIC1`–`PIC14`): matching tile animation; a "d" ball completes "Goodbye" |

The 480×272 sets match the stock SDK style (and the lock screen below) and can't fill an 800×480 screen.
Files: `ATJ2279B_ff_anim_on_480x272.gif`, `ATJ2279B_ff_anim_off_480x272.gif` (+ `_frames.png` contact sheets).

### Default power-on/off GIFs for 400×240 screens: Likely

`apps/anim_on/.../poweron_sidelong.gif` (400×240, 17 frames), `poweron_upright.gif` (240×400),
`poweroff_sidelong.gif` / `poweroff_upright.gif` (15 frames each). The apps can fall back to these
(`def_poweron_pic_sidelong_name`), but they're sized for a 400×240 panel. The leftover
`lang_s400240.desktop` launcher entries point the same way.

### Lock screen (480×272): Likely

`lock_pic.bin` is a 480×272 RGB565 padlock on the same blue tiles as the stock animations. The other
raw pictures (`boot_pic.bin` boot logo, `lpow_pic.bin` battery screen) are 800×480. File: `ATJ2279B_ff_lock_pic_480x272.png`.

It also can't be shown. The only code that displays it is BREC's "NOW ENTER LOCK" boot path, and no key
can trigger that path (see the next section).

### Calculator portrait background: Likely

`calculat.res` `PIC1` is the aqua-bubble wallpaper at 480×272 (the 800×480 copy is `PIC32`). It is
the background of the calculator's portrait scene (240×400), which is Likely only shown in portrait
screen mode, and Settings hides that option.

An earlier version of this page also listed `music.res` `PIC57`/`PIC78` and `commonui.res` `PIC227`
as unused 480×272 pictures. They are used: the first two are the User EQ and SRS EQ panels, drawn as
480×272 dialogs in the middle of the screen, and `PIC227` is the "Searching…" box. See
[`ff_fw_resources.md`](ff_fw_resources.md).

### Pictures and strings no code looks up: Confirmed

Every picture and string is placed in some layout (`.sty`) record, but no code looks up 42 of the
905 pictures and 22 of the 604 strings (per language). Method and full list:
[`ff_fw_resources.md`](ff_fw_resources.md). Highlights:
- **Flash:** the whole key-mapping and settings screen.
- **USB:** a firmware-upgrade scene with a progress bar.
- **Music:** the SRS effect labels (3D, TruBass, Focus…), "Fade In/Out", "Effect 3" and "Search".
- **E-book:** the text-to-speech speaker icons. **Emulator:** L3/R3 button pictures.
- **Common UI:** a 480-wide header bar and a game-list layout. **Camera:** "Activity".

### Broken Traditional Chinese strings: Confirmed

`commonui_zh_TW.str` is 1,168 zero bytes, so every common-UI string (dialogs, header bar, soft
keyboard) is blank in Traditional Chinese. Several language codes are also wrong, for example
`se_FI` for Finnish.

## Programs and data

### Five alternative launchers: Confirmed

`apps/launcher/` holds seven launcher programs. Only `launcher.app` is started (by `manager.app` and
`config.app`). `launcher_flashgame.app` is a byte-for-byte copy of it. Nothing names the other five:

| File | Size | SHA-256 (first 12) |
|---|---|---|
| `launcher_F15.app` | 56,220 | `2d1a5a2077ab` |
| `launcher_RK.app` | 53,812 | `7cbf407477cc` |
| `launcher_nor.app` | 53,076 | `10b9a31db72f` |
| `launcher_s480272.app` | 53,068 | `732509dd87a8` |
| `launcher_style_59.app` | 74,820 | `865a3c52d4d8` |

They share the same code base (same error strings). Four of them lack the flash-game support that
`launcher.app` has. The names suggest builds for other products or themes.

### Second launcher menu `launcher.ui1`: Confirmed

`apps/launcher.ui1/` holds 42 `.desktop` menu entries, and nothing refers to the folder. Compared with the live menu:
it has 12 emulator games (not 40), two more flash games (`flash7`, `flash8`), and no
`gba.desktop` or `3d_arcade.desktop`. It's probably an earlier or alternative menu set.

### Backup folder `camera___`: Confirmed

`apps/camera___/` has only copies of `camera.desktop`, `dv.desktop` and `pccam.desktop`.
Nothing refers to the folder.

### Boot-key paths no key can trigger: Confirmed

`key.bin` checks the boot keys for `KEY_HOME`, `KEY_LOCK` and `KEY_RESERVED_MAX`, and BREC has handlers for
them: "NOW ENTER LOCK" with `lock_pic.bin`, and "WILL DISABLE_KERNEL_PRINT". But none of `key.bin`'s inputs
(button ADC, key matrix, power key) ever produce those codes, so only Volume + (USB recovery) and Volume −
(debug stub) work as boot keys. Details are in [`ff_fw_keys.md`](ff_fw_keys.md).

### Menu entries for apps that aren't there: Confirmed

| Entry | Name | Problem |
|---|---|---|
| `apps/tvin/tvin.desktop` | TV Recorder | `tvin.app` is not in the firmware (`commonui.so` also refers to `/mnt/diska/apps/tvin/tvin.app`) |
| `apps/g-game/g-game.desktop` | G-Game | `g-game.app` is not in the firmware |
| `launcher/lang_s400240.desktop`, `lang_s480272.desktop` | (empty) | per-resolution variants of `lang.desktop`; nothing selects them |

### Modules the code asks for but the firmware lacks: Confirmed

| Missing file | Asked for by | Likely purpose |
|---|---|---|
| `amtp.ko` (`/mnt/sdisk/amtp.ko`) | `init.exe`, `usb.app` | USB MTP mode. `config.txt` has MTP settings but `CONNECT_TYPE = "UDISK"` |
| `libmdrm.so` | `init.exe` | DRM |
| `decrypt.so` | `libminfo.so`, all `libmmm*.so` media engines | DRM decryption |
| `tunnel.ko` | `usb.app` | unknown (named only in the USB app) |
| `udc4uvc.ko` | `camera.app` ("udc4uvc.ko insmod err") | USB webcam (UVC) mode for the PC-camera entry |

An earlier list here also had `libemubuf.so`. That was wrong: the name only appears in `libg1.so`'s log
text, and the file it actually loads is `libemub1.so`, which ships (see [`ff_fw_emulators.md`](ff_fw_emulators.md)).

### `TEST16.BIN`: not unused after all

This list used to say no code refers to `TEST16.BIN`. That was wrong. It's boot file type 14, and
`welcome.bin` and `upg_lcd.bin` load it by type number, not by name, through BREC's loader. It's the
16-pixel ASCII font, decoded in [`ff_fw_boot.md`](ff_fw_boot.md#the-boot-font-test16bin-type-14). Only
the card upgrader draws with it correctly: `welcome.bin` is set up for a 32-pixel font, so its error
text **likely** never displays properly (half-used, rather than unused).

### Emulator app leftovers

Details are in [`ff_fw_emulator_frontend.md`](ff_fw_emulator_frontend.md).

| Item | Status | Why |
|---|---|---|
| Built-in game folders `/mnt/diska/res_diska/game_gba` and `game_128bit_game` (arguments `built_in_gba`, `built_in_128bit_game`) | Confirmed missing | `emulator.app` opens them, and the launcher passes those arguments for `CUR_APP_ID` 21 and 22, but neither folder is on the hidden disk image |
| 17 home-screen game tiles pointing to `/mnt/diska/res_diska/launcher/*.zip`, `.gba`, `.nes` (*Street Fighter*, *Metal Slug*, *Contra* and others, by file name and icon) | Confirmed missing | pages 2 and 3 of the home screen (`CUR_APP_ID` 10–19 and 23–29). The tiles and icons ship; the ROMs don't. The factory may have copied them on separately. See [`ff_fw_launcher.md`](ff_fw_launcher.md) |
| `game1.desktop`–`game40.desktop` (40 entries; 23 more games beyond the tiles, such as `18_Tekken_Advance.gba` and `kf2k3pcb.zip`) | Confirmed not loaded | `GameApplications = ""` in `config.txt`; the 40-entry list is commented out. The files they name are missing too |
| `FLASHGAME_PATH` `/mnt/diska/res/flash/` and the `flash1`–`flash6` entries (`mouse.swf`…) | Confirmed missing | no `res` folder on the hidden disk |
| The Flash (`.swf`) path inside `emulator.app` (`open_flash`, `flash_*`, 13 `emu_flash_key_*` settings) | Likely unused | `config.txt` comments out `app_support_ext_emulator_flash="swf"`, so no `.swf` file is sent to the emulator; `flash.app` plays them instead |
| Settings `emu_hide_emulator`, `app_support_ext_emulator_classic`, `app_support_ext_emulator_3d` | Confirmed absent from `config.txt` | the app reads them, so they keep their built-in defaults. "3d" hints at a planned 3D game category |
| Per-console key files `key_md.txt`, `key_ps.txt` and the rest (7 files) | Likely unread | `emu_path_mode = 0` (the config comment says "0: all formats share one key file, 1: each format uses its own"), so only `key_all.txt` is read. All eight files are identical anyway |
| Engine commands 10 and 19, and the shared default case 3, 11, 15, 16 | Likely unused | nothing in `emulator.app` sends them |

### Windows Media DRM start-up in `init.exe`: Likely unused

`init.exe` has a branch that loads `libmdrm.so`, calls `amtp_wmdrmpd_command`, and clears
the DRM store `/mnt/sdisk/HDSFrame.hds`. It also keeps a separate DRM clock when
`/mnt/sdisk/amtp.ko` exists. Neither `libmdrm.so` nor `amtp.ko` ships, so this never runs.
See [`ff_fw_init.md`](ff_fw_init.md#the-drm--mtp-path).

### `Type=Dict` launcher entries: Confirmed unused

`launcher.app` starts `.desktop` entries of `Type=Dict` with `dict.app playing …`, but only
the unused `launcher.ui1` menu set has such entries.

### Media engines

Details are in [`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md) and
[`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md).

| Item | Status | Why |
|---|---|---|
| `libmmmdc.so` (older photo engine) and `libmmmdv.so` (older video-recording engine) | Confirmed never loaded | no app or other file names them; `camera.app` uses `libmmmcr.so` for both |
| AAC recording in `libmmmmr.so` | Confirmed broken | the engine maps format 4 to `aeAAC.so`, which doesn't ship; `recorder.app` only offers WAV, MP3 and WMA |
| `id_ipp.so` image plugin | Confirmed missing | `libmmmid.so` lists an "ipp" type next to jpg/bmp/gif/tif/png |
| Image-transform code in `libmmmvp.so` (about 25 KB) and `libmmmid.so` (about 29 KB of code and 32 KB of tables) | Confirmed never called | linked in, no callers |
| Music commands `GET_ELAPSED`, `SET_FFB_DELAY`, `SET_FILE_RANGE`; `SET_FFB_PLAY_TIME` only prints "not available" | Confirmed | no app sends the first three; `m_engine.app` still sends the last |
| Camera commands for smile detection, file lists, file locking and brightness | Confirmed unused | `libmmmcr.so` handles them, `camera.app` never sends them |
| Flash player pause, continue, audio and key-map commands | Confirmed stubs | `swfdec_cmd` only handles commands 1–4 and 9; the rest return −1 |

### System programs

Details are in [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md).

| Item | Status | Why |
|---|---|---|
| G-sensor and touch-panel handling in `msg_serv.app` (rotation and shake messages) | Confirmed never called | nothing polls them, and no program loads `gsensor.ko` |
| HDMI-monitor, LCD/PM standby and backlight-drop helpers in `msg_serv.app` | Confirmed never called | no call and no address taken |
| Battery cut-off `VOLTAGE_POWER_OFF = "LI340"` and the level settings | Confirmed ignored | `msg_serv.app` uses its built-in `LI330` instead |
| `SLEEP_TIME` (sleep timer) | Confirmed reset | forced to 0 and saved at every boot |
| "after insmod shutoff" message in `config.app` | Confirmed leftover | nothing loads a `shutoff.ko` |
| Three empty source files in `msg_serv.app` (`drv_op_gsensor.c`, `test_auto_work.c`, `test_fb_to_bmp.c`) | Confirmed | named in the debug info, no code |

### Codec plugins

Details are in [`ff_fw_audio_plugins.md`](ff_fw_audio_plugins.md) and
[`ff_fw_video_plugins.md`](ff_fw_video_plugins.md).

| Item | Status | Why |
|---|---|---|
| `apWMALSL.so`, `apWMAPRO.so` | Likely never loaded | the format detector only reports "WMA", so `apWMA.so` handles all ASF audio |
| AMR-WB playback | Confirmed broken | `apAMR.so` names an "AWB" decoder; there is no `adAWB.so` |
| ALAC, Speex, Audible (`AA`) | Likely unsupported | the format detector knows the names, but there are no parsers or decoders |
| VC-1 video | Likely broken | `avd_avi` and `avd_wmv` can report "vc1"; there is no `vd_vc1.so` |
| About 178 libavcodec codecs in `vd_misc.so` (including encoders) | Confirmed mostly unreachable | its codec-ID map reaches about 10 of them |
| Debug dumpers in `vd_xvid.so` (to `/mnt/disk0/strm.raw` and `227a.yuv`) and `id_jpg.so` | Confirmed never called | no code or data refers to them |
| Scaler in `ipp.so` | Confirmed never called | a copy of the live one in `libmmmvp.so` |

### Emulator cores

Details are in [`ff_fw_emulator_cores.md`](ff_fw_emulator_cores.md).

| Item | Status | Why |
|---|---|---|
| Core control commands 8, 18 and 19 | Confirmed never sent | `libemu.so` has no path that sends them |
| `game.cfg` reader in `libsfc.so` | Confirmed never called | |
| Video-mode functions in `libg1.so` and `libp1.so` | Confirmed never called | |
| gnuboy's "SuperMario" test `main` in `libgb1.so` | Confirmed never called | |
| "psxGetAudioEnable" message in `libsfc.so` | Confirmed copy-paste leftover | the SNES wrapper was copied from the PlayStation one |
| `SG1_SO_VERSION` exported by `libsg2.so` and `libsg3.so` | Confirmed odd | all three arcade cores report the same version name |
| Windows plugin names (`*.dll`) in `libp1.so`; `c:\5002*_cache.bin` paths in `libg1.so` | Confirmed leftovers | Likely from PC builds of the same code |
| Cheat engine | Confirmed absent | no core has one |

### Kernel drivers

Details are in [`ff_fw_drivers_io.md`](ff_fw_drivers_io.md) and
[`ff_fw_drivers_av.md`](ff_fw_drivers_av.md).

| Item | Status | Why |
|---|---|---|
| `gsensor.ko` (MMA8452Q tilt sensor), `gpu.ko`, `shutoff.ko`, `tp.ko` (GSL1680 touch panel) | Confirmed never loaded | no program or script loads them, and nothing creates `/dev/tp` |
| Nine identical copies of the touch-controller firmware in `tp.ko` (about 366 KB) | Confirmed wasteful | each C file that includes the firmware header got its own copy |
| Two-gamepad, I²C and remote-control paths in `key.ko` | Confirmed never set up | |
| `hdmi_mot.ko` | Confirmed duplicate | a full copy of `hdmi.ko` plus hot-plug handling |
| HDMI info packet "Vienna" / "DTV SetTop Box" | Confirmed leftover | product strings from a set-top box |
| Charger monitor and charge LED in `charge.ko` | Likely never active | the GPIO names they need aren't in `gpio_cfg.bin` |
| `set_extpa_state` in `snd_cfg.ko` | Confirmed broken | ignores its argument |
| Camera sensor ID in `video_in.ko` | Confirmed never checked | read, then ignored |
| Debug log to `/mnt/udisk/debug_log.txt` in `umonitor.ko` | Confirmed unreachable | the switch bit is never set |
| Pop-up event `0x0400000A` from `umonitor.ko` | Confirmed unhandled | `msg_serv.app` has no case for it |
| Password-protected hidden-disk commands in `msc.ko` | Likely unused | no caller found |
| Chip-ID reader and file operations in `oem.ko` | Confirmed never called or registered | |
| Four time/date exports in `rtc.ko`; DRM time get/set | Confirmed stubs | they only print that they're unusable, or do nothing |
| `/dev/udc` (major 12) | Confirmed dead node | created, but no driver registers major 12 |
| DSP clock functions in `pm.ko` | Confirmed stubs | print "api not support" |

### System libraries

Details are in [`ff_fw_syslibs.md`](ff_fw_syslibs.md).

| Item | Status | Why |
|---|---|---|
| `oem.so` | Likely never loaded | nothing names it; its `rmmod` name is built as `` oe`m.ko `` because one byte is never set |
| `font2.so` (bitmap fonts from `/mnt/sdisk/<n>.BIN`) | Likely unused | no such fonts ship; the default font is TrueType |
| `attfvc.ttf` font | Confirmed missing | named by `fft.ko`, not shipped |
| SQLite temporary folder `/mnt/remotedisk/` | Confirmed leftover | the debug remote disk, only mounted in USB debug mode |
| Arabic, Thai, Danish and Polish entries in `mullang.xml` | Confirmed broken | missing or misnamed code-page tables, or the wrong language's table |
| SPX, ALAC and AA in `libminfo.so` | Confirmed unsupported | detected, but no parser exists |
| Unused API entries: `gui.so` 85 of 146, `sqlite.so` 54, `libc_fs.so` 28, `playlist.so` 15, `applib.so` 38 | Confirmed | no stub for them in any module |

### Hidden-disk apps

Details are in [`ff_fw_apps_media.md`](ff_fw_apps_media.md),
[`ff_fw_apps_tools.md`](ff_fw_apps_tools.md) and [`ff_fw_apps_small.md`](ff_fw_apps_small.md).

| Item | Status | Why |
|---|---|---|
| `radio.app` (with `fmengine.app`) and `camera.app` | Likely unreachable | no home-screen tile starts them; camera's shortcut message is never sent |
| `dict.app` | Confirmed unreachable, no data | only the unused `launcher.ui1` starts it; `/mnt/diska/res/dict` is missing |
| Spare launchers `launcher_F15`, `_RK`, `_nor`, `_s480272`, `_style_59`, `_flashgame` | Confirmed never started | `launcher.app`'s path is fixed. `_flashgame` is a byte copy of it; `_nor` and `_s480272` are identical; the others expect a different `desktop.so` |
| E-book text-to-speech (engine and its 4 MB `Resource.irf`) | Confirmed unreachable | the menu item is never made visible |
| Hidden build date in Settings | Confirmed | OK on "Firmware Version" shows `Nov  9 2017 13:45:43` |
| MTP mode in `usb.app` | Confirmed broken | `amtp.ko` and `tunnel.ko` aren't shipped, and the item is hidden |
| `fwimage.upg` / `AUTOUPG_FW_FLAG` written by `usb.app` | Unknown reader | nothing found reads them |
| Flash in `video.app` | Confirmed stub | its player pointers are never set; `flash.app` plays SWF instead |
| Flash app menus and settings; `flash_audio_mode`, `flash_key_map*` | Confirmed dead | only the file list is reachable; nothing reads the keys |
| Music "Record List" sub-menu, fade, A-B repeat helpers | Confirmed never built or called | |
| Camera face masks, motion detection | Confirmed never called | their data files aren't on the hidden disk either |
| Touch-screen calibration (`calibrat.app`) | Confirmed not started | it would fail anyway: `/dev/tp` is never created. Its layout is the only one made for 480×272 |
| Power-on/off GIF animations | Likely unused | the shipped start mode plays `.res` frames |
| Touch handlers in the clock, calendar, calculator and TV-offset apps | Likely dead | no touch events reach them |

### `1234.txt`: Confirmed unreferenced

A 64-byte emulator **decryption key file**, in the same format as the eight `key_*.txt` files
(which are identical to each other). Decoded with `tools/emu_keyfile.py`, its checksum is valid.
- **Date:** 2010-11-03, against 2012-07-11 for the shipped ones.
- **Device:** names one device serial (`DiskSN` `0xDA3F6E08`); the shipped ones use 0. The firmware
  never compares `DiskSN`, so this doesn't actually lock anything (tested by emulation, see
  [`ff_fw_emulators.md`](ff_fw_emulators.md#tested-against-the-firmware)).
- **Key:** the ASCII text "1234567890123456" written as hex, which explains the file name.

Nothing refers to it by name. It's probably a leftover test key. See
[`ff_fw_emulators.md`](ff_fw_emulators.md#key-files-struct-_keyfileformat-64-bytes).

## Development leftovers

### Build paths: Confirmed

The upgrade database keeps the build machine's paths:

- `E:\Mr_hunag_work\ATJ2273B\ch73167\usdk227c\case_tp\images\...` (the project folder is named after
  the **ATJ2273B**, a sister chip; `case_tp` = touch-panel case)
- `F:\us227c_20191122\uvob\fwsp_s\encrypt\...` (SDK snapshot dated 2019-11-22)
- `../../usdk227c\psp_rel/include/ucos/mfp.h`, with the header itself in the package (`MFP_H`)
- Excel pin-configuration sheets in the package: `gpio_2279.xls`, `mfp_config_S227C_TV600.xls`

### Kernel debugging aids: Confirmed present

- A GDB remote stub (`../src/gdb_stub.c`), with the message "%s:Insight wants to access invalid address 0x%x" (Insight is a GDB front end).
- Debug hooks with switches (`../mips/Os_debug_hook.c`: `set_hook_switch`, `set_uview_mode`, `ostasksw_debug_cfg`).
- Source file names and function names in every log message (`printk(__FILE__, __LINE__, __func__)`).

**Reachable:** holding Volume − at power-on makes BREC print "WILL ENTER STUB" and pass run mode 2 to the
kernel. The kernel then starts a USB serial link ("USB-2-Serial", "Gadget Stub and Serial", "ATD Tools"),
mounts a remote disk at `/mnt/remotedisk` and installs the stub. **Likely** this is for Actions' PC debug
tool. Details are in [`ff_fw_boot.md`](ff_fw_boot.md#usb-debug-mode).

**Not reachable:** run mode 11 (the kernel hangs on purpose in `mem_init`), and the `RTC_CTL0` bits 7–8
"reboot into stub or recovery" request, which no code in the firmware sets.

### Kernel leftovers: Confirmed

Details are in [`ff_fw_kernel.md`](ff_fw_kernel.md).
- `gzdopen` can never succeed, and `gzseek64` (not part of zlib 1.2.3) has no callers.
- The host calls for `system`, RPC and number 32 are never made. The remote-disk host calls use GDB
  File-I/O packets plus commands stock GDB doesn't have (`Ftell`, `Freaddir`, `Frpc`, `Fftruncate`).
- The module loader's failure message after `build_module_hash` says "addr_to_module_id fail",
  copied from the line before.
- Several debug-dump and exit functions have no callers.

### Every file accounted for: Confirmed

[`ff_fw_inventory.md`](ff_fw_inventory.md) and [`ff_fw_inventory.tsv`](ff_fw_inventory.tsv) list all
1,017 files (224 in the package, 792 on the hidden disk, 1 deleted entry) with what uses each one:
727 used, 284 unused, 6 leftovers. New finds from that pass:

| Item | Status | Why |
|---|---|---|
| `oemo.bin` | Confirmed unused | nothing names it; `oem.ko` builds the path `oem.bin` |
| `FTBL_874.$$$` (Thai code page) | Confirmed unused | `mullang.xml` asks for `FTBL874.$$$` instead |
| 140 of the 142 `.desktop` menu entries | Confirmed never loaded | the app lists are `"setting;"` and `GameApplications` is empty, so only `setting.desktop` (an empty template) and `lang.desktop` are read. This includes `tvoffset.desktop`, whose wrong "Stopwatch" label therefore never shows |
| `HDSFrame.hds` (4 KB of zeros) | Likely unused | its only readers are a hidden Settings item and an `init.exe` DRM branch that needs the missing `libmdrm.so` |
| Camera-only files: `uvc.ko`, `libmmmcr.so`, `ave_avi.so`, `ve_xvid.so`, `ie_jpg.so`, `shutter1-3.wav` | Likely unused | only `camera.app` uses them, and it is Likely unreachable |
| `fmengine.app` | Likely unused | only `radio.app` starts it |
| `config.spc`, `FMTool.cfg` | Confirmed leftover | data for PC tools, not read by the device or the upgrade script |
| `games.desktop`, `tools.desktop`, `res/*` folders | Confirmed missing | named in the upgrade tables, absent from the image |
| Hidden-disk boot sector | Confirmed odd | claims 2 GiB and an FSInfo/backup sector that aren't there |

## Oddities (used, but wrong or wasteful)

- The aqua-bubble wallpaper is stored five times (`emulator` `PIC1`, `calculat` `PIC32`, `flash` `PIC1`,
  `watch` `PIC1`, `commonui` `PIC284`).
- The boot animation `anim_on.res` was replaced about 8.5 hours after every other file on the hidden
  disk was written; the older copy survives only as a deleted directory entry (its data is overwritten).

## Not yet checked

- About a third of the layout name hashes have no name yet, so a few lookups may be missed
  (see [`ff_fw_resources.md`](ff_fw_resources.md)).
