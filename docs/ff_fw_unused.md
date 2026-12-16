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

### Other 480×272 pictures: Likely

| Resource | Content |
|---|---|
| `music.res` `PIC57`, `PIC78` | aqua panel with a tab, the 480×272 music player frame |
| `calculat.res` `PIC1` | the aqua-bubble wallpaper at 480×272 (the 800×480 copy is `PIC32`) |
| `commonui.res` `PIC227` | solid black 480×272 |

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

### `1234.txt`: Confirmed unreferenced

A 64-byte emulator **decryption key file**, in the same format as the eight `key_*.txt` files
(which are identical to each other). Decoded with `tools/emu_keyfile.py`, its checksum is valid.
- **Date:** 2010-11-03, against 2012-07-11 for the shipped ones.
- **Device:** tied to one device serial (`DiskSN` `0xDA3F6E08`); the shipped ones use 0.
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

## Oddities (used, but wrong or wasteful)

- `apps/tvoffset/tvoffset.desktop` is labelled **"Stopwatch"**, the same name as `watch.desktop`.
  `tvoffset` is the TV-out screen offset tool.
- The aqua-bubble wallpaper is stored five times (`emulator` `PIC1`, `calculat` `PIC32`, `flash` `PIC1`,
  `watch` `PIC1`, `commonui` `PIC284`).
- `HDSFrame.hds` (4 KB) is all zero bytes. `init.exe` refers to it at `/mnt/sdisk/HDSFrame.hds`.

## Not yet checked

- Which `.res` pictures no layout (`.sty`) or code refers to. The `.sty` record format is only
  partly understood (`{u8 kind, u32 name hash, u32 size, s16 x, y, w, h, …, u16 picture id}`).
- Strings in the 29 language files (`*.str`) that nothing uses.
- The alternative launchers' behaviour (they could be run in an emulator later).
