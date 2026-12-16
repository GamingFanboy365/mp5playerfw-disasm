# ff.fw: the tool apps (ebook, browser, setting, usb, dict, flash)

This page covers six apps on the hidden disk (`/mnt/diska/apps/`):
`ebook.app`, `browser.app`, `setting.app`, `usb.app`, `dict.app` and `flash.app`.
All six keep their symbol tables and DWARF debug data, so function, variable, enum
and source file names below come straight from the files.

How apps start, talk to `manager.app` and get system messages is described in
[`ff_fw_manager.md`](ff_fw_manager.md) and [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md).
The launcher tiles are in [`ff_fw_launcher.md`](ff_fw_launcher.md). The Flash engine
(`libmmmfp.so`) is in [`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md#libmmmfpso-flash-player).
The touch-panel story and the `tp.ko`/`amtp.ko` correction are in
[`ff_fw_apps_small.md`](ff_fw_apps_small.md). This page does not repeat them.

Marks: **Confirmed** = read from code, strings, symbols or DWARF. **Likely** = strong
inference. **Unknown** = not settled.

## Overview

| App | Size (bytes) | Load address | Symtab funcs / objects | DWARF CUs | What it is |
|---|---|---|---|---|---|
| `ebook.app` | 813,348 | 0x67800000 | 1241 / 1129 | 20 | Text/JAR e-book reader with bookmarks and an (unreachable) text-to-speech engine |
| `browser.app` | 181,744 | 0x64000000 | 326 / 104 | 6 | File manager: browse, search, copy, move, delete, open with the right app |
| `setting.app` | 314,924 | 0x67000000 | 442 / 225 | 18 | System settings, disk format, reset, system check |
| `usb.app` | 442,508 | 0x62c00000 | 649 / 502 | 10 | USB modes: U-disk (MSC), MTP, charge, and the "upgrade file" hand-off |
| `dict.app` | 123,768 | 0x66000000 | 245 / 34 | 5 | Dictionary (StarDict and an own format), with optional spoken words |
| `flash.app` | 147,536 | 0x70000000 | 238 / 123 | 9 | Front end for the SWF player `libmmmfp.so` |

**Confirmed** (ELF headers, `.symtab`, `.debug_info`). All were built with GNU C 3.4.4
(`mipssde-6.06.01-20070420`) per the `.comment` and DWARF producer strings. **Confirmed**.

Build trees (from DWARF `DW_AT_comp_dir`; the developer folder name is left out). **Confirmed**:

| App | SDK tree in the build path |
|---|---|
| ebook, browser | an ATJ2273B `usdk227c` tree, `case_tp/apps/desktop/...` |
| setting | an ATJ2279B tree (`ch7962_v1`) |
| dict | an ATJ2279B tree (`ch7983_handle`) |
| usb, flash | an older `usdk227c` snapshot in a folder named `7c_120306` (**Likely** 2012-03-06) |

So these apps were not built from one tree at one time. **Confirmed** for the paths;
what that means for compatibility is **Unknown**.

Each app folder holds `s480272_style_1/<app>.res`, `<app>.sty` and 29 language `.str`
files. `setting/` also has `key_tones/keytone1.wav`–`keytone4.wav`. `ebook/` has
`Resource.irf` (4,062,768 bytes, magic `IsResV4.0`). `usb/` has no `.desktop` file;
`setting.desktop` has only empty fields; `flash.desktop` says `Name=flash` in every
language. **Confirmed**.

### How each app is started

| App | Started by | Arguments | Mark |
|---|---|---|---|
| ebook | launcher tile (ID 3); `browser.app` for `.txt`/`.jar` | none, or `playing "<file>"` | **Confirmed** |
| browser | launcher tile (ID 4) | none | **Confirmed** |
| setting | launcher tile (ID 9) | none (code also takes `list <n>`, see below) | **Confirmed** |
| usb | `commonui.so` USB select box | `udisk`, `mtp` or `charge` | **Confirmed** |
| flash | `browser.app` for `.swf`; launcher `Type=FlashGame` entries | none, or `playing "<file>"` | **Confirmed** |
| dict | only `Type=Dict` entries in the unused `launcher.ui1` | `playing <dict file>` | **Confirmed** |

## ebook.app

### Source files

20 DWARF CUs. App code: `ebook_main.c` and the `ebook_*` scene/widget files, `pcm_play.c`,
`TTS_API.c`, `TTSStandardAPISample.c`. About 945 functions have no DWARF: a TTS library,
zlib (version string 1.2.2 in the file), a small ZIP reader (`jbook_*`) and libc. **Confirmed**.

### Scenes and flow

- **Main menu:** Dir List, Tag List, and Now Reading (only if `ebook_nowreading` is set).
- **Dir list:** file list with search (soft keyboard).
- **Tag (bookmark) list:** jump to, delete.
- **Read scene:** paging, auto-reading, and a read-options menu.

Read options (each shown only if its `ebook_option_*_visible` key is 1): Skip to, Auto
Reading Speed (`play_gap`), Add Tag, Select Coding, Font Size, Font Color, Page Effect,
Delete File. **Confirmed**.

Built-in limits: auto-read gap 5–30 s in 5 s steps (built-in default 5000 ms; `config.txt`
gives 30000), skip step 5 %, 32 bookmarks per book (`s_max_bookmark_num`; "Tag is Full"),
font sizes Small/Medium/Large, four font/background colour pairs, page effects Turn Page /
Move Page / Off. **Confirmed**.

### Files and formats

**Text encoding** (`open_book_file`, 0x678006e8). **Confirmed**:

| First bytes | Type | Meaning |
|---|---|---|
| `EF BB BF` | 1 | UTF-8 |
| `FF FE` | 2 | UTF-16 little-endian |
| `FE FF` | 3 | UTF-16 big-endian |
| anything else | 0 | multi-byte code page; which one comes from "Select Coding" (a list of the supported languages; default from `sys_get_language_id`) |

The file pointer is reset to 0 after the check, so the BOM is read as text too. **Likely**
skipped later when drawing; not checked.

**File types:** extension `TXT` or `JAR` (`app_support_ext_ebook = "txt|jar"`). For a JAR,
`jbook_open` checks the extension, finds the ZIP end-of-central-directory record, reads
the central directory, inflates the entries with zlib into a temporary file and opens that
as text. **Confirmed**. So "JAR books" (Java-phone e-book packages) are read as
plain ZIP text; which entries are kept depends on a `strncmp` name filter that was not
decoded. **Unknown** detail.

**Bookmarks:** kept with `playlist.so` (`plist_*` calls) in a list called `ebook_bookmark`
on the main disk, not in a file of their own. **Confirmed**.

### Settings

| Key | Read | Written | In `config.txt` |
|---|---|---|---|
| `ebook_option_{skip_to,play_gap,add_bookmark,select_coding,font_size,font_color,page_effect,delete_file}_visible` | yes | no | yes |
| `ebook_default_font_color`, `ebook_use_color_background`, `ebook_font_color%d`, `ebook_bg_color%d` | yes | no | yes |
| `ebook_auto_play_gap`, `ebook_cur_font_color`, `ebook_font_type`, `ebook_language_mode`, `ebook_fusion_mode` | yes | yes | yes (defaults) |
| `ebook_file_name`, `ebook_file_full_path`, `ebook_page_start_point`, `ebook_nowreading` | yes | yes | no (stored by `apconfig` at run time) |
| `app_support_ext_ebook` | yes | no | yes |

**Confirmed** (string arguments of `get_config`/`set_config`).

### Text to speech

The app links a TTS engine with an `ivTTS_*` API (`ivTTS_Create`, `ivTTS_SetParam`,
`ivTTS_SynthText`, `ivTTS_Run`; obfuscated `SYM...` sections). It reads
`/mnt/diska/apps/ebook/Resource.irf` and plays PCM through `libsound.so` (`mmm_ao_open`).
Before speaking, `set_tts` closes the music engine (`m_engine.app`) and the FM engine
(`fmengine.app`). Choices: English, Chinese, Off. **Confirmed**. The engine vendor is
**Unknown** (not settled from primary sources).

**The TTS option cannot be reached.** It is added to the read-options menu only if
`s_tts_visible == 1`. Nothing writes that variable: its setters (`set_tts_visible`,
`set_option_tts_visible`) have no callers, and the read-scene API slot that would call
them (offset 220 in `s_scene_read_api`) is never used. **Confirmed**. So about 4 MB of
`Resource.irf` and most of the app's code are dead weight on this build.

### Messages

Handles 1001 (quit), 1003 (key lock), 1007 (card out), 1010 (USB host disk out), 1024
(main disk changed), 2011 (`ACTIVE_SYNC`), 4026 (G-sensor rotation). Sends quit messages to
`m_engine.app` and `fmengine.app` when starting TTS. **Confirmed** for the handled list.

## browser.app

### Source files and flow

CUs: `browser_main.c`, `browser_scene_browsing.c`, `browser_browsing_option.c`,
`browser_widget_filelist.c`, `browser_widget_option.c`, `file_operation.c`. One scene.
**Confirmed**.

Roots: Internal Memory `/mnt/disk0/`, Card `/mnt/card`, External Memory `/mnt/external`.
**Confirmed**.

Options menu: Search File (soft keyboard, then search mode), Select All / Cancel All,
Select a number, Move, Copy, Delete. Before Delete it calls `sys_power_threshold_check`;
on low battery it shows "System low power, please charge". **Confirmed**.

### File operations (`file_operation.c`)

| Function | What it does |
|---|---|
| `copy_file` | `statfs` free-space check, buffer from `sys_mem_allocate`, open/read/write loop |
| `move_file` | `rename`; if that fails, copy then remove |
| `copy_dir`, `move_dir` | recursive |
| `remove_dir_recursive` | recursive delete |

The operation runs in its own thread (`browser_widget_filelist_exec_fileop`) under a
modal progress dialog. "Replace?" questions wait on a semaphore (`g_sem_modal`). **Confirmed**.

### Opening a file

`find_open_app` matches the extension against `s_map`. **Confirmed**:

| Type | App | Extension list key |
|---|---|---|
| 1 | `music.app` | `app_support_ext_music` |
| 2 | `video.app` | `app_support_ext_video` (+ `app_support_ext_video_swf`) |
| 3 | `photo.app` | `app_support_ext_photo` |
| 4 | `ebook.app` | `app_support_ext_ebook` |
| 5 | `flash.app` | `app_support_ext_flash` — only if `flash_support == 1` (it is 1) |
| 6 | `emulator.app` | `app_support_ext_emulator` |

It then sends `MSG_CREAT_APP_RESUME` (2003) to the manager with
`<app> playing "<dir><file>"`, from a single-shot timer. **Confirmed**.

### Settings

Reads `SEARCH_FOLDER`, `fsel_sort_style`, `flash_support`, the `app_support_ext_*` keys,
`browser_last_entry_idx` and `browser_last_path`. Writes the last two when going to the
background; they are not in `config.txt`. **Confirmed**.

### Messages

Handles 1001, 1002 (low voltage), 1003, 1005/1007 (card in/out), 1008/1010 (USB host disk
in/out) — these four refresh the list — 1024, 1028, 2011, 2013, 2018, 4026. **Confirmed**.

## setting.app

### Start-up

`setting.app list <n>` sets `entry_parm = n` and jumps to that item by sending itself fake
key messages. The launcher starts it with no arguments, and no other caller was found, so
this path is **Likely** unused.

### Menu visibility

`g_setting_cfgs` holds 23 keys (below). Each menu item also has a visibility key; the
built-in default is 1, and `config.txt` has `setting_lcd_*` and `setting_tv_*` versions,
which `applib` copies to the plain names for the current display. **Confirmed** for the
key names; the copy step is **Likely**.

### Menu tree

Values are from `config.txt` (LCD / TV where they differ). **Confirmed** unless marked.

| Item | Shown | What it changes |
|---|---|---|
| **Theme** | 0 | `CUR_THEME` from the `THEMES` list |
| **Screen mode** (Horizontal / Vertical / Auto) | 0 | `SCREEN_MODE`; sends 4025 `RESET_GSENSOR_ROTATION` to `msg_serv` |
| **Display** → Brightness | 1 | `BACKLIGHT_BRIGHTNESS` (built-in default 3), `sys_set_lcd_backlight` |
| **Display** → Backlight | 1 | `BACKLIGHT_DURATION`: Off, 5, 10, 20, 30 s, 1 min, 5 min; `sys_set_screensaver_idle_time` |
| **Power** → Idle Time | 1 | `IDLE_TIME`: 0, 10, 30, 60, 180, 300, 600 s; `sys_set_auto_standby_idle_time` |
| **Power** → Sleep Time | 1 | `SLEEP_TIME`: 0, 10, 30 min, 1–5 h; `sys_set_timed_shutdown_time` |
| **Date & Time** → date, time | 0 | `sys_set_rtc_date_time`, `TIME_FORMAT` |
| **Date & Time** → DRM Time | 0 | callback just returns |
| **Language** | 1 | `LANG_CODES`; broadcasts 1019 `LANGUAGE_CHANGED` |
| **TV-OUT** (Off / PAL / NTSC / HDMI / YPbPr) | 1 (HDMI, YPbPr 0) | `TVOUT`, `sys_string_to_displayer`, broadcasts 1027 `DISPLAYER_CHANGED` |
| **Sync media playlist** | 1 | goes to background, `MSG_CREAT_APP` (2001) `pl_gener.app` |
| **Adjust screen size** | 0 / 1 | starts `tvoffset.app` |
| **Advanced** | 1 | submenu below |

**Advanced** submenu:

| Item | Shown | What it does |
|---|---|---|
| Information | 1 | user name, firmware version, Internal/Card/External size and free space (`statfs` of `/mnt/disk0`, `/mnt/card`, `/mnt/external`; External hidden) |
| Connection Type (U-disk / MTP Device) | 0 | `CONNECT_TYPE` |
| Select Font | 0 | lists `*.ttf` in `/SYSTEM/FONTS` on the main disk; `USER_FONT`, `USER_FONT_VALID`; broadcasts 1020 `FONT_CHANGED` |
| Key Tone (Key Tone 1–4, on/off) | 1 | `KEY_TONES`, `KEY_TONE_CUR`, `KEY_TONE_FULLPATH`, `KEY_TONE_ON`; sends 4001 to `msg_serv` |
| Show Effect (Fly In / Cube / Rotate / Off) | 1 | four `fusion_set_config` calls |
| Search Folder | 0 | `SEARCH_FOLDER` on/off |
| G-sensor Shake Support | 0 | `GSENSOR_SHAKE_SUPPORT`; sends 4028 `RESET_GSENSOR_SHAKE` |
| Format Internal | 1 | see below |
| Format Card | 1 | `/dev/card` FAT32, falls back to FAT16 |
| Format External | 0 | `/dev/ustor` FAT32 |
| Set User Name | 1 | soft keyboard → `USERNAME` |
| Clear DRM HDS | 0 | `clear_hds` on `/dev/vram` and `/mnt/sdisk/HDSFrame.hds` |
| Check System | 0 | see below |
| Reset Default Settings | 1 | see below |
| Calibrate (touch) | 0 | `MSG_KILL_USER_APPS_CREAT_APP` (2008) `calibrat.app` |

**Format Internal:** kill all user apps (2009), unmount `/mnt/disk0`, format `/dev/flashu`
FAT32 with the formatter linked into the app (`format`, `fs_os_formatfat32/16`,
`exfat_format`), mount again, reset `USER_FONT` if it pointed at the disk, set
`need_gen_plist = 1`, `sync_config`. `_format_done` puts the volume label back from
`UdiskVolume` (`fcntl` on `/mnt/disk0`). **Confirmed**.

**Check System:** kill apps (2009), then the kernel's `system_codecheck` (source file
`code_checksum.c`): mode 0 sums the system areas behind `/mnt/sdisk` and `/mnt/sbakdisk`,
mode 1 checks both; a timer polls progress. Then `sync_config` and `_reboot_system`:
open `/dev/wd`, ioctl(0, 1000), spin until the watchdog resets the chip. **Confirmed**.

**Reset Default Settings:** kill apps (2009); save `TP_CALIBRATION_FLAG` and the 112-byte
`TP_CALIBRATION_INFO`; `reset_all_config`; write them back; rewrite `CUR_THEME` and
`TVOUT_INIT`; `sys_load_displayer_config`; restore default backgrounds
(`bg_music.bin` … `bg_tvin.bin`, nine files) and all animations; set the RTC from the
`DATE`/`TIME` defaults; broadcast 1018 `RESET_DEFAULT_CFG` and 1019; `sync_config`.
**Confirmed**.

**No firmware-upgrade item.** setting.app has no upgrade entry; the only in-app upgrade
path is `usb.app`'s (below). **Confirmed**.

### Settings table

`g_setting_cfgs` (23 keys): `CUR_THEME`, `SCREEN_MODE`, `BACKLIGHT_BRIGHTNESS`,
`BACKLIGHT_DURATION`, `IDLE_TIME`, `SLEEP_TIME`, `LANG_CODES`, `TVOUT_INIT`,
`TVOUT_HDMI_SIZE`, `TVOUT_YPBPR_SIZE`, `TVOUT`, `CONNECT_TYPE`, `DEFAULT_FONT`,
`USER_FONT_VALID`, `USER_FONT`, `KEY_TONE_ON`, `KEY_TONE_FULLPATH`, `KEY_TONES`,
`KEY_TONE_CUR`, `USERNAME`, `VER`, `SEARCH_FOLDER`, `GSENSOR_SHAKE_SUPPORT`. **Confirmed**.

### About box and version strings

- Firmware Version shows `VER` = `1.1.10.200710`. **Confirmed**.
- Pressing OK on that line (item 1) swaps the text to a build date: the first line of
  `/mnt/diska/apps/setting/date.desktop`, or, if that file is missing (it is), the
  compiled-in `__DATE__ __TIME__` string `Nov  9 2017 13:45:43`. **Confirmed**. A hidden
  build-date view.

### Messages

Handles 1001, 1018, 2011, 2013, 4026. Sends 1018, 1019, 1020, 1027 (broadcast), 2001, 2008,
2009, 4001, 4025, 4028. **Confirmed**.

## usb.app

### Source files

CUs: `usb_main.c`, `usb_config.c`, `usb_mtp_thread.c`, `usb_scene_charge.c` (+`_ui`),
`usb_scene_mtp.c` (+`_ui`), `usb_scene_udisk.c` (+`_ui`), `usb_scene_upgrade.c`.
About 553 functions have no DWARF: a whole MTP stack (`mtp_*`, `Mtp*`, `DB*` over SQLite,
`drm.c`, `usb-transfer.c`, `battery.c`; strings `MTP-1.063-N-FRE`, `H-MTP`,
`20091010T095624.0`). **Confirmed**.

### Modes

| argv[1] | Scene | Notes |
|---|---|---|
| `udisk` | `SCENE_UDISK` (1) | |
| `mtp` | `SCENE_UMTP` (2) | |
| `charge_play` | `SCENE_UCHARGE` (3), arg 0 | no caller passes it (`commonui.so` has the string but never uses it) |
| `charge` | `SCENE_UCHARGE` (3), arg 1 | |
| none / other | `SCENE_EXIT` (0) | exits at once |
| — | `SCENE_UPGRADE` (4) | entered from the U-disk scene |

**Confirmed**. All scenes forbid auto standby, timed shutdown, screen saver and shortcut keys.

### U-disk (MSC) scene

1. `insmod udc.ko`, then `msc.ko` with `s_usb_udisk_param`.
2. Exposes `/dev/flashu` (user disk), `/dev/card` (after unmounting `/mnt/card`) and
   `/dev/flasha` (manufacturer disk, hidden: `usb_show_manufacturer_disk = 0`).
3. Opens `/dev/msc`. A timer reads a status word with ioctl `0x4862`: bits 0–2 master
   status, bits 4–7 slave status (IDLE, READ, WRITE, UPDATE, DISCON, ERROR, HDS_FULL).
   Slave DISCON ends the scene; master status 2 (`UDISK_STATUS_UPGRADE`) shows the
   "Firmware Upgrade" text and sets a flag.
4. Sends 4015 `MSG_SET_CHARGE_START_SYNC` with 1 when idle and 0 while busy. **Likely**:
   charging pauses during transfers.
5. Other ioctls: `0x4860`, `0x4866`; cable check on `/dev/umonitor` (`0x4821`, `0x4802`).

**Confirmed** except item 4's purpose.

USB identity comes from `udisk_PID/VID/release/vendor/product/serial` (`0x1101`, `0x10D6`,
"actions", "media-player"). **Confirmed**. `config.txt` also has older-style keys
(`USBATTRI_8`, `USBIDENTIFICATION_16`, `MTPPID`) that no file on the hidden disk reads.
Who reads them is **Unknown** (**Likely** the boot/upgrade tools).

### Upgrade scene (firmware upgrade by file)

1. Name = `AUTOUPG_FW_NAME` (`config.txt`: `us227c.upg`), default the same.
2. Tries `/mnt/disk0/<name>`, then `/mnt/card/<name>`.
3. If found, renames it to `<root>fwimage.upg` and sets `AUTOUPG_FW_FLAG` to
   `0xAA55AA55` (internal disk) or `0x55AA55AA` (card).
4. Opens `/dev/wd`, ioctl(0, 1000), sleeps 5 s → watchdog reboot.

**Confirmed**. Nothing else in the hidden disk or the extracted firmware names
`fwimage.upg` or reads `AUTOUPG_FW_FLAG` (only the `apconfig.so` key table and `usb.app`).
The boot chain in [`ff_fw_boot.md`](ff_fw_boot.md) only shows the card upgrader
(`upg.bin`/`card.bin`) and ADFU. So the reader of `fwimage.upg` is **Unknown**; it may be
in a boot stage not decoded yet, or missing.

### MTP scene

`insmod amtp.ko`, `udc.ko`, `tunnel.ko`. `amtp.ko` and `tunnel.ko` are not shipped, so the
scene fails ("mtp scene init error!"). The MTP thread would open the SQLite database
`<main disk>/actplaylist.db`, use `/mnt/disk0` on `/dev/flashu` as the store, and run over
`/dev/tunnel`, `/dev/mtpdrm`, `/dev/vram`. `config.txt` has `CONNECT_TYPE = "UDISK"`.
**Confirmed**.

### Charge scene

Message box with a battery picture; a timer sends 4016 `GET_CHARGE_STATUS_SYNC` and 4023
`GET_HW_STATUS_SYNC` to `msg_serv`; "battery not exists !" dialog if no battery. Reads
`usb_charge_idle_time` and `BACKLIGHT_DURATION`. **Confirmed**.

### After any scene

Unmount and remount `/dev/flashu` on `/mnt/disk0` (FAT), remount the card, set the main
disk, `sys_check_media_dir`; for MTP, `plist_sync_mtp`. Then, depending on
`need_gen_plist`, `CALIBRATION_WHEN_USB_IN` and `TP_CALIBRATION_FLAG`, send 2008 to start
`pl_gener.app` or `calibrat.app`. Sets `usb_update_appinfo_list = 1`. **Confirmed**.

### Messages

Handles 1001, 1005/1007 (card in/out: unmount `/mnt/card`, ioctl `/dev/card`), 1012
(USB B out), 1014, 1016, 1017, 1024, 2011, 4026. **Confirmed**.

## dict.app

### Start-up and files

- `dict.app playing <file>` uses that dictionary; the index is the same name with the
  extension replaced, plus an `.oft` file.
- Default: `/mnt/diska/res/dict/21shijishuangxiangcidian.dict` (+ `.idx`, `.oft`).
  `/mnt/diska/res` does not exist on the hidden disk, so the default fails with
  "dict info file error!!!". **Confirmed**.

### Dictionary formats (`get_dict_info`)

| First line of the index | Format | Lookup |
|---|---|---|
| `dict_idx1` | own format ("type 2"): a first-letter index table | binary search with `strcasecmp` (`get_word_index_dict_type_2`) |
| anything else | StarDict | reads `.ifo` (checks "StarDict's dict ifo file", `wordcount`, `sametypesequence`), the `.oft` offset cache (header "StarDict's oft file"; item count checked against the file size), big-endian offsets (`swap_byte`), `get_word_info_stardict` |

**Confirmed** from code and strings; the StarDict file layout matches the StarDict format
document [1].

The meaning text is laid out with `mlang` code-page conversion and Arabic shaping helpers.
**Confirmed**.

### Spoken words

If `DICT_VOICE_ENABLE` is set (it is not in `config.txt`), the app reads
`/mnt/diska/res/dict/tts_mp3/<letter>.idx` and plays a slice of `<letter>.mp3` through
`libmmmmp.so`, seeking by frame times. **Confirmed**. The files are not shipped.

### Messages

Handles 1001, 2011, 4026. **Confirmed**.

## flash.app

### Source files and flow

CUs: `flash_main.c`, `flash_config.c`, `flash_control.c`, `flash_scene_list.c`,
`flash_scene_play.c`, `flash_list_dirlist.c`, `flash_list_mainmenu.c`,
`flash_list_setting.c`, `flash_list_display_mode.c`. **Confirmed**.

`main` loads the usual libraries and checks for a main disk (no disk → dialog, exit).
With fewer than 3 arguments it opens the list scene (scene 1). Otherwise it passes
`argv[2]` to `set_file_name` and opens the play scene (scene 2); `argv[1]` is not checked.
On exit it sends 4002 `SET_KEY_TONE_ENABLE` (1) to `msg_serv`, undoing the play scene's
key-tone switch-off. **Confirmed**.

- **List scene:** goes straight to the dir list (`app_support_ext_flash = "swf"`), with
  soft-keyboard search in a worker thread.
- **Play scene:** checks the file with `stat`; sets a clock domain (`{24, 24}`) and raises
  the DDR clock through `/dev/pm` (ioctls 0x0F, 0x10, 0x11; error strings name them
  `GET_DDR_TYPE`, `GET_DDR_CLK`, `SET_DDR_CLK`), and restores it on exit; forbids standby
  and screen saver; turns key tones off. If TV-out is on it shows a warning instead of
  playing (the `.str` text is "Please shut off  TVOUT!"). **Confirmed**; the warning text
  link is **Likely**.
- **Timer:** polls the player status. On VOLUME_UP / VOLUME_DOWN it sends
  `FP_CLEAR_VOLUME_SETTING` and posts 4039 / 4040 (`INC/DEC_VOLUME_SYNC`) to `msg_serv`.
  On stop/error it clears the file name and leaves. **Confirmed**.
- Touch input goes to `swfdec_push_event` (see the engine page).

The command mapping to `libmmmfp.so` is already in
[`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md#how-apps-drive-it); it is not
repeated here.

### Unreachable menus and dead settings

- **Main menu** (one item: Dir List), **Setting menu** (Sound Output, Display Mode) and
  **Display Mode menu** (Scale, Full Screen, Original Size) are only entered from each
  other. `enter_scene_list` calls `list_dirlist_enter` directly, and no other code or
  pointer reaches `list_mainmenu_enter`, `list_setting_enter` or `list_display_mode_enter`.
  **Confirmed** (all `jal` sites and all 32-bit pointers checked; the only other hits are in
  `.pdr` and debug sections).
- "Sound Output" only goes back to the main menu; it does nothing. **Confirmed**.
- `get_configs`/`save_configs` (`flash_video_mode`) are never called. The video mode stays
  at its built-in value `MMM_FP_FULL_SCREEN`. **Confirmed**.
- `config.txt` keys `flash_audio_mode` and `flash_key_map0`–`4` are read by no file on the
  hidden disk. **Confirmed**. The `.str` files still hold "Keyboard Mapping", "Screen Size",
  "Save Changes", "Reset Default Settings".

### Messages

Handles 1001, 1024, 2011, 4026. Sends 4002, 4039, 4040. **Confirmed**.

## Unused or odd

| Item | Mark | Why |
|---|---|---|
| ebook TTS (engine, `Resource.irf` 4 MB) | **Confirmed** unreachable | `s_tts_visible` is never set |
| setting `list <n>` entry | **Likely** unused | no caller passes it |
| setting hidden build date | **Confirmed** | OK on Firmware Version shows `Nov  9 2017 13:45:43`; `date.desktop` missing |
| setting "DRM Time" item | **Confirmed** no-op | callback returns at once (hidden anyway) |
| setting sends 4025 and 4028 | **Confirmed** | `msg_serv` handles neither (see [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md)) |
| `s_menu_tvout_cfgs` in `setting_list_menu_tvout.c` | **Likely** stray | a copy of the first four main-menu keys |
| Theme menu hidden | **Confirmed** | `config.txt` hides it on both displays |
| usb MTP mode | **Confirmed** broken | `amtp.ko`, `tunnel.ko` not shipped; also hidden (`CONNECT_TYPE` item hidden) |
| usb `charge_play` | **Confirmed** unused | no caller |
| usb `fwimage.upg` / `AUTOUPG_FW_FLAG` | **Unknown** reader | nothing found that consumes them |
| `USBATTRI_8`, `USBIDENTIFICATION_16`, `MTPPID` | **Unknown** reader | no hidden-disk file reads them |
| dict.app | **Confirmed** unreachable, no data | only `launcher.ui1` starts it; `/mnt/diska/res/dict` missing |
| `DICT_VOICE_ENABLE` | **Confirmed** unset | key not in `config.txt` |
| flash menus, video-mode config | **Confirmed** dead | see above |
| `flash_audio_mode`, `flash_key_map*` | **Confirmed** unread | no reader on the hidden disk |
| Mixed SDK trees | **Confirmed** | usb/flash from a 2012 snapshot; others from newer 2273B/2279B trees |

## Not done yet

- ebook: which ZIP entries the JAR reader keeps (the `strncmp` filter); how MBCS code
  pages map to "Select Coding" entries; whether the UTF BOM is skipped when drawing.
- ebook: TTS engine vendor and the `Resource.irf` layout.
- usb: meaning of ioctls `0x4860`, `0x4866`; full MSC status bit names; who reads
  `fwimage.upg` and `AUTOUPG_FW_FLAG`.
- dict: the own `dict_idx1` record layout beyond the first-letter table; one message
  constant (1013) seen near a send in `dict_scene` was not resolved.
- flash: whether the play scene sends `FP_SET_KEYMAP`/`FP_SET_AUDIO` (the engine ignores
  them anyway).
- setting: the `THEMES` list contents; exact font-reset messages with `config.app`.
- Browser search mode internals (`SEARCH_FOLDER` effect on dirlist).

## Sources

[1] StarDict file format document (`.ifo` magic, `.idx` entries with network-byte-order
offsets, `.oft` offset cache header):
https://raw.githubusercontent.com/huzheng001/stardict-3/master/dict/doc/StarDictFileFormat
