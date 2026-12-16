# ff.fw: media apps (music, video, photo, camera, radio, recorder) and their background engines

This note covers nine programs on the hidden disk (`/mnt/diska/apps/`):

| File | Load address | Functions (symtab) | Source files (DWARF) | What it is |
|---|---|---|---|---|
| `music/music.app` | `0x64800000` | 709 | 30 C files (`music_*.c`, `plistclass.c`, `style_menu.c`) | Music browser and "now playing" UI |
| `m_engine.app` | `0x69000000` | 168 | `mengine_main.c`, `mengine_control.c`, `mengine_playlist.c`, `loop.c`, `shuffle.c` | Background music engine (a separate process) |
| `video/video.app` | `0x66C00000` | 679 | 26 app files plus a subtitle library (`srt/`, `sub/`, `ass/`, `smi/`, `pgs/`, `xsub/`, `scale/`) | Video player |
| `photo/photo.app` | `0x67C00000` | 554 | 24 `photo_*.c` files | Picture viewer and slide show |
| `camera/camera.app` | `0x68000000` | 573 | 34 `camera_*.c` files | Still camera (DSC), video camera (DV) and PC camera |
| `radio/radio.app` | `0x64400000` | 336 | 15 files (`radio_*.c`, `fmengine.c`) | FM radio UI and FM recording |
| `fmengine.app` | `0x68C00000` | 69 | `fmengine_main.c` | Background FM engine (a separate process) |
| `recorder/recorder.app` | `0x67400000` | 247 | 9 `recorder_*.c` files | Voice / line-in recorder |
| `pl_gener/pl_gener.app` | `0x60400000` | 132 | `plist_generate_main.c`, `_scene.c`, `_ui.c` | Media-library (playlist database) builder |

All nine keep a symbol table and full DWARF, so every function, enum and struct name below is
their own. No rows were added to [`ff_fw_symbols.tsv`](ff_fw_symbols.tsv). Labelled listings:
`disasm/ff_fw/hidden_disk/apps_<name>.S`.

The engines these apps drive are in [`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md)
(`libmmmmp`, `libmmmvp`, `libmmmmr`, `libmmmid`) and
[`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md) (`libmmmcr`). Process start/stop is
`manager.app` ([`ff_fw_manager.md`](ff_fw_manager.md)); system messages, volume and key
tones are `msg_serv.app` ([`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md)). This note does
not repeat the engine command tables; it says which commands each app sends.

How sure each statement is:
- **Confirmed:** read from symbols, DWARF, strings or the code.
- **Likely:** a reasonable reading of the code.
- **Unknown:** written as such.

---

## Common structure

**Confirmed** for all six UI apps (music, video, photo, camera, radio, recorder):

- `main` `dlopen`s `/mnt/diska/lib/applib.so`, `/mnt/diska/lib/commonui/commonui.so`,
  `/mnt/diska/lib/fusion.so` (screen transition effects), `gui.so`, `/mnt/diska/lib/style.so`
  and `apconfig.so` (settings, `get_config`/`set_config`, syscall MOD `0x11`). Apps that use
  the media library also load `sqlite.so`, `mnavi.so` (file selector `fsel_*`, MOD `0x0A`) and
  `playlist.so` (`plist_*`, MOD `0x0B`).
- `applib_init`, then the theme: `<common theme dir>/commonui.sty` and `<app theme
  dir>/<app>.sty`, plus `<app>.res` (pictures) and `<app>_<lang>.str` (strings). The theme
  folder is `s480272_style_1` next to each app.
- Each screen is a "scene" function (`music_scene_list`, `video_scene_playing`, ...). A scene
  creates a GUI window, registers a system-message handler (`register_sys_dispatcher`) and
  runs `get_msg`/`dispatch_msg` until `exit_msg_loop`; it returns the next scene number to
  `main`, which loops.
- Every app's system handler takes `MSG_APP_QUIT` (1001, from `manager.app`) and
  `MSG_ACTIVE_SYNC` (2011, replied to). Most also handle `MSG_GSENSOR_ROTATION_CHANGED`
  (4026: re-layout for rotation), `MSG_DISPLAYER_RESET` (1028) and the card / USB events,
  and pass the rest to commonui's `msgbox_proc_sys` / `dirlist_proc_sys`.
- Key tone, standby, screensaver, clock and similar calls go through applib wrappers
  (`sys_set_key_tone_enable`, `sys_forbid_auto_standby`, `sys_forbid_screensaver`,
  `sys_pm_set_clk_domain`, ...), which message `msg_serv.app` for the app.

### Message numbers

The apps carry the same `msg_apps_type_e` enum as `manager.app` (see
[`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md#the-message-numbers)). Two ranges belong to
the engines in this note. **Confirmed** from the enum and the handlers:

| Range | Engine | Names |
|---|---|---|
| 5001–5032 | `m_engine.app` | `MSG_MENGINE_GET_ENGINE_INFO_SYNC` … `MSG_MENGINE_CLEAR_ERR_SYNC` (table below) |
| 7001–7020 | `fmengine.app` | `MSG_FMENGINE_GET_STEREO_MODE` … `MSG_FMENGINE_LINEIN_INSERT` (table below) |

### Where files go: the media directories

Apps ask applib for folders by number (`sys_get_main_disk_dir(id)`, `sys_get_media_dir`).
The numbers are the `dir_type_e` enum (commonui DWARF), and the folder names are
`media_dir_<disk>_<kind>` keys in `config.txt`. **Confirmed**:

| id | Name | `media_dir_udisk_*` in `config.txt` | Used by |
|---|---|---|---|
| 8 | `DIR_RECORDER` | `/RECORD/` | music "Record List" |
| 9 | `DIR_RADIO_RECORD` | `/` (comment shows `/RECORD/FM/`) | FM recordings |
| 10 | `DIR_RECORDER_MIC` | `/RECORD/MIC/` | voice recordings |
| 11 | `DIR_RECORDER_LINEIN` | `/` | line-in recordings |
| 14 | `DIR_SYSTEM_FM` | `/` (comment shows `/SYSTEM/FM/`) | radio preset `.ini` files |
| 16 | `DIR_SYSTEM_PLAYLIST` | `/SYSTEM/PLAYLIST/` | media-library database (`plist_set_rootdir`) |
| 18 | `DIR_ROOT` | — | `pl_gener` scan root |
| 4 / 5 | `DIR_VIDEO_CAMERA` / `DIR_PHOTO_CAMERA` | `/` (comments show `/VIDEO/CAMERA/`, `/PICTURES/CAMERA/`) | camera |

**Odd (Confirmed):** several of these are set to the disk root in the shipped `config.txt`, with
the intended sub-folder commented out. So FM recordings, line-in recordings, camera files and
the FM preset file all land in the root of the user disk.

---

## The media library (`playlist.so` + `sqlite.so`)

**Confirmed** from strings and the app calls:
- `playlist.so` keeps one SQLite database, `actplaylist.db`, in the folder given by
  `plist_set_rootdir` (all apps pass `DIR_SYSTEM_PLAYLIST`). The library also has the fixed
  path `/mnt/diska/actplaylist.db`; when that one is used is **Unknown**.
- The main table is `mtpObjectTable`. Its columns follow the MTP object model (format, parent,
  storageID, persistentUID, albumArtist, DRM-style `prot`, ...). A second table,
  `sys_plistinfo`, lists the named lists (`listname`, `listtype`, `ismtplist`, `mtplistid`).
  **Likely**: the schema was shared with the MTP driver, which this firmware does not ship
  (`amtp.ko` is missing, see [`ff_fw_unused.md`](ff_fw_unused.md)).
- `sqlite.so` contains the version string `3.5.9`. **Likely** SQLite 3.5.9, released
  2008-05-14 [1].

Named lists ("tables" in the app code) seen in this note. **Confirmed**:

| List | Owner | Purpose |
|---|---|---|
| (media lib, type `0x10001`) | `pl_gener` | every media file on the disk |
| `submusiclib` | `pl_gener`, music | music-only sub-library |
| `extramusiclib` | music | **Unknown** |
| `npmusiclist` | music, `m_engine` | music now-playing list |
| `plisttmplist`, `searchlist` | music | browse level / search results |
| `artistlist`, `albumlist`, `genrelist` | music | category views |
| `mymusiclist1`–`5` | music | "My Playlist 1–5" |
| `level1`–`level5` | music | "My Rating" 1–5 stars |
| `blmusiclist` | music | bookmarks ("Add Tag") |
| `vide_nplist` (sic), `tag_list`, `recent_list` | video | now playing, tags, resume points |
| `photo_np_list`, `photo_np_list2` | photo | now playing |

The apps open lists by number (`plist_open(type, …)`): music uses 1000–1006, video
1010–1012, photo 1020–1021. **Confirmed** (constants at the call sites).

### `pl_gener.app`: building the library

**Who starts it (Confirmed from strings and code):** `launcher.app` when `need_gen_plist` is set;
commonui's `_need_gen_plist` (after a USB / card message box, unless `ignore_gen_plist` is
set), and also `config.app`, `setting.app` and `usb.app`. It is in both `music_mutex_apps` and
`radio_mutex_apps`, so `manager.app` stops the background engines first.

**What it does (Confirmed, `_plist_generate_process`, run in its own thread while the scene
draws a "Generating playlists..." progress bar):**
1. Read `app_support_ext_all`; `plist_set_rootdir(DIR_SYSTEM_PLAYLIST)`, `plist_init`.
2. `plist_generate_medialib(DIR_ROOT, 0x10001, 1, progress_cb)`: scan the whole disk.
3. Read `app_support_ext_music`, recreate `submusiclib` with `plist_add_query(<root>*)`,
   then `plist_erase_invalid_data`.
4. Drop the now-playing lists `npmusiclist`, `vide_nplist`, `photo_np_list`, `photo_np_list2`,
   and write `music_nowplaying = video_nowplaying = photo_nowplaying = 0`.
5. `plist_quit`, exit. On leaving the scene it sets `need_gen_plist` (**Likely** to 0).

`plist_generate_proc_sys_msg` only clears a buffer for message 1028; it does nothing else.
**Confirmed.**

---

## `music.app` and `m_engine.app`

### Process model (background play)

**Confirmed:**
- `music.app` never loads `libmmmmp.so`. Playback lives in `m_engine.app`, which `music.app`
  starts through `manager.app`: `music_open_engine` sends `MSG_CREAT_APP_SYNC` (2002) or
  `MSG_CREAT_APP` (2001) with the command `/mnt/diska/apps/m_engine.app`.
- Every control call is a `send_sync_msg` to `/mnt/diska/apps/m_engine.app` through
  `_send_msg`. The 32 `music_*` wrappers map one-to-one onto 5001–5032.
- **When music.app exits** (`music_close_engine`): it asks the engine for its state
  (5001, 240-byte `mengine_t`). If `play_status` is `EG_PAUSE`, `EG_STOP` or `EG_ERROR` (bit
  mask `0x26`), it sends `MSG_APP_QUIT` (1001) to the engine. If it is playing (including A-B
  and fast-forward states), the engine is **left running**. That is background music.
- The background engine is stopped by `manager.app` when an app in `music_mutex_apps` starts
  (radio, recorder, TV-in, video, emulator, camera, USB, `pl_gener`, Flash), see
  [`ff_fw_manager.md`](ff_fw_manager.md#starting-an-app-_exec_app).
- Others talk to it too: commonui's headbar (`_get_param`) sends 5001 to show the play state;
  commonui's `_change_displayer` (LCD/TV switch) asks `manager.app` to kill it (2004);
  `ebook.app`'s `close_engine` queries both engines.

### `m_engine.app`

**Start (Confirmed, `main` and `mengine_init`):** loads `applib.so`, `libmmmmp.so`,
`libsound.so`, `apconfig.so`, `sqlite.so`, `playlist.so`, `mnavi.so`; reads its settings;
builds the now-playing list; `mmm_ao_open`, `mmm_mp_open`; applies the EQ (`mmm_ao_cmd`
`0x4D414F28`); sets the loop mode; then dispatches messages with `mengine_cb`.
`mengine_deinit` writes the settings back.

**Settings it reads and writes (Confirmed):** `music_display_mode`, `music_display_effect`
(read only), `music_play_mode`, `music_eq_mode`, `music_usereq_param`, `music_srseq_param`,
`music_fade`, `music_play_speed`, `music_ffb_speed`, `music_ffb_time`, `music_ab_count`,
`music_ab_time`, `music_ab_autoplay`, `music_file_total`, `music_file_index`,
`music_file_path`, `music_tag_info`, `music_fsel_mode`, and `app_support_ext_music`.

**The now-playing list (`mengine_playlist.c`, Confirmed):** two back ends behind one
`nplist_*` API. If `music_fsel_mode` is set it walks the folder of the current file with
`mnavi.so` (`fsel_*`, filter `app_support_ext_music`); otherwise it uses the `npmusiclist`
table. `loop.c` / `shuffle.c` give the next/previous index for the six `loop_mode_e` modes
(sequence, repeat one, repeat all, shuffle, shuffle+repeat, "only one").

**Messages (`mengine_cb`, Confirmed):** every message is preceded and followed by
`mengine_update` (polls `GET_STATUS`, handles end of track, auto-next, intro mode, errors).

| Msg | Handler | Engine commands sent (`libmmmmp` `0x4D4D50xx`, `libsound` `0x4D414Fxx`) |
|---|---|---|
| 5001 `GET_ENGINE_INFO` | reply with `mengine_t` (status, file info, DRM licence info, config) | — |
| 5002 `GET_FILEPATH` | reply with the current path | — |
| 5003 `SET_EQ` | `_convert_eq_value` (EQ presets, user EQ, SRS WOW / WOW HD / user) | ao `0x28` |
| 5004 `SET_PLAYMODE` | `loop_set_mode`; intro mode | — |
| 5005 `SET_DISPMODE` | stores; spectrum on/off | ao `0x2F` |
| 5006 `SET_FADE` | stores only | — |
| 5007 `SET_PLAYSPEED` | variable speed | ao `0x29` |
| 5008–5010 | A-B auto / count / wait time | `5064`, `5065` |
| 5011–5014 | start A-B, clear A-B, A-B next/prev | `5025`, `5026`, `5027` |
| 5015–5018 | play, stop, pause, resume | `5005`, `5001`, `5002`, `5003`, `5004` |
| 5019 `SEEK` | | `5021` |
| 5020 / 5021 | set file path / index (rebuilds the list) | `5005`, `5043` |
| 5022 / 5023 | next / previous | |
| 5024 `DELETE_FILE` | `remove()` the file and drop it from the list | |
| 5025–5029 | fast forward / backward / cancel; FFB step / time | `5022`, `5023`, `5024`, `5061`, `5062` |
| 5030 `MAKE_BOOKMARK` | **replies only; does nothing** | — |
| 5031 `SET_LAST_FILE` | re-open the last file | |
| 5032 `CLEAR_ERR` | reply | — |
| 4029 `MSG_GSENSOR_SHAKED` | `mengine_gsensor_shaked` → play next | |
| 1001 | quit | |

`_play` also sends `SET_FFB_PLAY_TIME` (`5062`), which the engine does not implement (see
[`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md#commands)). **Confirmed.**

### `music.app`

**Arguments (Confirmed, `main`):**
- `music.app playing <file>`: load the media libraries (`app_extra_init`), start the engine,
  `music_set_filepath(<file>)`, open the playing scene. `browser.app` uses this form.
- `music.app … list <n>`: the list scene, with `<n>` kept as `entry_parm`.
- No arguments (launcher tile 1): the list scene.

**Scenes and menus (Confirmed from function names and data tables):**
- **List scene** main menu (`s_mainmenu_config`), each item behind a `*_visible` key:
  Now Playing, All Music, Artist, Album, Genre, My Playlist, Dir List, Record List,
  My Rating, Tag List. All ten are `1` in `config.txt`.
  - Artist / Album / Genre (`music_list_category.c`) can show a **cover-flow** view
    (`music_list_coverflow.c`). Album art is decoded with `libmmmid.so`
    (`SET_ALBUM_FILE` for embedded art) or, failing that, `folder.jpg` in the same folder
    (`album_check_file`), and rotated with `ipp.so` (`id_ipp_*`).
  - My Playlist: five fixed lists "My Playlist 1–5" plus any MTP playlists in the database
    (`plistclass_get_mtplist_*`).
  - Search uses the soft keyboard and the `searchlist` table.
- **Playing scene** option menu (`s_playing_option_config`): Select EQ, Play Mode, Display
  Mode, Add to My Playlist, Set Rating, Add Tag, AB Repeat, Variable Speed, Delete, Advanced
  (scan speed, replay times, replay interval), EQ Settings (user EQ and SRS user widgets),
  Information. All `1` in `config.txt`.
- **Display modes:** spectrum (`mmm_ao_cmd 0x4D414F41` returns the spectrum, painted by
  `playing_paint_effect`), lyrics, effects 1–3 (**Likely** only effects 1 and 2 are offered: the layout code never loads the "Effect 3" label; see [`ff_fw_resources.md`](ff_fw_resources.md)).
- **Lyrics (`music_playing_lyric.c`):** opens `<song>.lrc` next to the song, parses `[mm:ss]`
  tags and builds a time index in a RAM buffer (the `_write_vsector_to_sd` names refer to
  SDRAM, not an SD card). **Confirmed.**

**Settings read (Confirmed):** the 22 `music_*_visible` keys, `app_support_ext_music`,
`music_nowplaying` (read and written), `music_enter_album_coverflow`,
`music_album_ui_change`, `recorder_line_in_support`, `key_up_down_popup_voladj`.

**Messages it sends (Confirmed):** 2001/2002 to `manager.app`; 5001–5032 and 1001 to
`m_engine.app`; `MSG_SET_KEY_MAPPING_SYNC` (4018) to `msg_serv.app` (`music_keymap_control`,
called when the category / cover-flow view opens and closes).

---

## `video.app`

**Arguments (Confirmed, `main`):** `list [<n>]`, `playing <file>` (used by `browser.app`), and
`dv_dirlist <file>` (used by `camera.app` to play back a recording).

**Engine (Confirmed):** `video_mmm_init` loads `libmmmvp.so` and `libsound.so` in-process;
`video_control` wraps `mmm_vp_cmd` with the commands listed in
[`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md#libmmmvpso-video-player) and sets the
frame buffer through `/dev/fb` ioctls. Video does not play in the background: the engine is
closed when the app leaves.

**Scenes:** list (main menu: Now Playing, Dir List, Tag List, Flash Dir List), playing, and
`video_scene_swf`. The playing-option menu (each behind `video_*_visible`): Play Mode, Scan
Speed, Add Tag, Display Mode (full screen / original / scaled), Resume, Delete, Information,
Track, Subtitle. **Confirmed.**

**Thumbnails:** the dir and tag lists decode a preview frame per file in a thread
(`video_thread_get_one_preview`, engine `GET_MICRO_PIC`). **Confirmed.**

**Resume (Confirmed, `video_cfg_read` / `video_cfg_write`):** `video_resume_enable`,
`video_nowplaying`, `video_np_index`, `video_np_fullpath`, `video_np_tag`, `video_play_param`,
`video_fsel_mode`, `video_default_playmode`, `video_default_displaymode` are read and written;
`video_default_subtitle`, `video_dirlist_swf_visible`, `app_support_ext_video` and
`app_support_ext_video_swf` are read. Per-file resume points are kept in `recent_list`.

**Subtitles (Confirmed from file and function names):** external SRT, MicroDVD/SubViewer-style
`sub`, VobSub (`idx`/`sub`, `spudec.c`), ASS/SSA, SAMI (`.smi`), PGS and XSUB parsers, plus a
scaler (`scale.c`, `main_565.c`). The ASS code's function names match libass's public API
(`ass_new_track`, `ass_read_styles`, `ass_process_data`, ...) [2]; the VobSub code's names
match MPlayer's `vobsub.c` (`vobsub_set_lang`, `packet_queue_ensure`, `vobsub_add_timestamp`)
[3]. **Likely** derived from those projects; not compared further.

---

## `photo.app`

**Arguments (Confirmed, `main`):** `list [<n>]`, `playing <path>` (from `browser.app`; stores
`photo_nowplaypath` and `photo_current_index`), and `preview <root> <file>` (from
`camera.app` and commonui's playback shortcut).

**Decoding (Confirmed, `photo_dec_ctrl.c`):** loads `libmmmid.so` and `ipp.so` in-process;
zoom, move and rotate go through `id_ipp_cmd`. GIFs are animated frame by frame
(`dec_gif_next_frame`); rotate and zoom are refused for GIFs ("Gif can't be rotated").

**Scenes and menus (Confirmed):**
- List: Now Playing, Dir List (with a memory chooser: internal / card / external), Preview
  Mode (list or thumbnail), Slide Effect (only if `photo_enable_seteffect`), Slide Interval.
- Preview: thumbnail grid, file list or now-playing list. Thumbnails are cached as
  `<picture path>.thb` files (`pic_thumbnail_*`). **Likely** written next to each picture.
- Playing option menu: Information, Delete, Set as (background / boot logo / shutdown logo /
  default), Slide Effect, Slide Interval, Zoom, Rotate.

**Slide effects (Confirmed, `fusion_table`):** config index → `fusion.so` mode: 0 Random→15,
1 Fly In→1 (push), 2 Chessboard→9, 3 Cut→16, 4 Erase→17, 5 Louver→10, 6 Random Line→11,
7 Water Wave→12, 8 Cube→3, 9 3D Rotation→6, 10 Off→0.

**Set as… (Confirmed, `photo_option_setbg.c`):**
- Background: `set_user_bg_pic` into the per-app files `bg_music.bin;bg_photo.bin;…` and a
  broadcast of `MSG_BACKGROUND_PIC_CHANGE` (2018).
- Boot / shutdown logo: writes `poweron_pic_*_name.bin` / `poweroff_pic_*_name.bin` (BMP, or
  the raw GIF for animation) into the `anim_on` / `anim_off` app folders, and sets
  `poweron_start_mode` / `poweroff_start_mode` and `poweron_pic_sidelong_name` etc.
- Default: `restore_default_bg_pic`, `restore_default_all_animation`, broadcast 2018.
- **Likely** the whole "Set as" menu only appears if `photo_enable_background` is set (read in
  `photo_option_enter`); boot and shutdown
  items need `photo_set_bootlogo` / `photo_set_standbylogo`. In `config.txt`
  `photo_enable_background = 0`, so the menu is **Likely** hidden as shipped.

**Settings:** `photo_previewmode`, `photo_slide_interval`, `photo_slide_effect_mode`,
`photo_enable_background`, `photo_enable_seteffect`, `photo_set_bootlogo`,
`photo_set_standbylogo`, `photo_nowplaying`, `photo_nowplaypath`, `photo_current_index`,
`photo_enter_type`, `photo_path_type`, `app_support_ext_photo`. **Confirmed.**

---

## `camera.app`

The engine side (`libmmmcr.so` and its commands) is in
[`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md#libmmmcrso-camera-engine). App-level
facts, **Confirmed** unless marked:

- **Arguments (`_parse_args`):** `dsc`, `dv`, `pccam`, `list`, `resume`, `1`, `2`. The scene
  is kept in `cam_default_scene` (1 = DSC, 2 = DV); `cam_playback_scene` remembers which one
  to return to after playback.
- **Scenes:** `camera_scene_dsc` (photo), `camera_scene_dv` (video), `camera_scene_pc` (USB
  web camera: loads `video_in.ko`, `udc.ko`, `uvc.ko` / `udc4uvc.ko`, opens `/dev/uvc` and
  `/dev/umonitor`; on USB connect it sends `MSG_SET_CHARGE_START_SYNC` (4015) to msg_serv).
- **DSC options** (each behind `dsc_visible_*`): playback, white balance, brightness, exposure,
  flash LED, face detection, sticker photo, special effect, save path, resolution, free space,
  self-timer, continuous shooting, shutter sound (3 WAVs in `camera/shutter_wavs/`, played
  with `MSG_SYS_TONE_PLAY` 4007), date stamp, display mode.
- **DV options** (each behind `dv_visible_*`): playback, white balance, brightness, exposure,
  special effect, save path, resolution, free space, record quality, record gain, display mode.
- **File names:** a date folder `%s%04d%02d%02d` and time-named files `%02d%02d%02d.jpg` /
  `.avi`; a `.%03d` variant also exists (**Likely** for name clashes or burst shots).
- **Playback:** `camera_dsc_playback` sends `manager.app` the command
  `/mnt/diska/apps/photo/photo.app preview "<path>" …`; `camera_dv_playback` sends
  `/mnt/diska/apps/video/video.app dv_dirlist "<path>"`; then the camera goes to the
  background (`enter_background_mode`).
- **Settings:** the `dsc_*`, `dv_*` and `cam_*` keys in `config.txt` (about 60 are referenced),
  plus `USERNAME` and `dsc_machinename` (EXIF).

---

## `radio.app` and `fmengine.app`

### Process model

**Confirmed:**
- `radio.app` asks `manager.app` to start `fmengine.app`, then talks to it with
  `fm_engine_msg` (sync or async messages to `fmengine.app`).
- **On exit** (`_scene_deinit`): if the radio is muted (`radio_scene_playing_t.mute == 1`) it
  sends `MSG_APP_QUIT` (1001) to the engine; otherwise the engine **keeps playing in the
  background**. It also stops a running auto-seek (7016) first.
- The FM engine is stopped by `manager.app` when an app in `radio_mutex_apps` starts.
- When the engine broadcasts "earphone not inserted" or "line-in inserted", commonui's
  message box asks `manager.app` to kill both `radio.app` and `fmengine.app` (2004).
- `radio.app` also opens `/dev/fm` itself once at start (ioctl and close).

### `fmengine.app`

**Start (Confirmed):** loads `applib.so`, `apconfig.so` (reads `fm_line_in_check`,
`fm_real_auto_seek`, `fm_auto_seek_start_freq_check`, `fm_max_gain`), `libsound.so`
(`mmm_ai_open`; audio-in source set with `mmm_ai_cmd 0x4D414924`, gain with `0x4D414921`),
opens `/dev/fm`, sends `MSG_ENTER_FM_VOLUME_MODE_SYNC` (4021) to `msg_serv.app`, and starts a
1-second timer that checks the antenna (earphone) and line-in. On exit it sends
`MSG_EXIT_FM_VOLUME_MODE_SYNC`.

**Messages (`fmengine_cb`, Confirmed).** The ioctl numbers are on `/dev/fm` (the RDA5807M
driver `fm.ko`); their names are **Unknown** except where a log string names them.

| Msg | Action |
|---|---|
| 7001 `GET_STEREO_MODE` | ioctl 1 |
| 7002 `GET_INFO` | ioctl 2 |
| 7003 `GET_INTENSITY` | ioctl 3 |
| 7004 `GET_BAND_MODE` | ioctl 4 |
| 7005 `GET_FREQ` | ioctl 5 |
| 7006 `GET_ANTENNA` | ioctl 6 ("RADIO_GET_ANTENNA" in a log) |
| 7007 / 7008 `SET_FREQ` / `_SYS` | ioctl 49, only when `s_engine_seek`+24 is non-zero. That word is cleared when an auto-seek starts (7015) and set to 1 when it is broken off (7016), so **Likely** "not seeking": frequency changes are refused during a search |
| 7009 `SET_FREQ_NO_CHECK` | ioctl 57, same flag check |
| 7010 `SET_THRESHOLD` | ioctl 50 |
| 7011 `SET_BAND_MODE` | ioctl 51 |
| 7012 `SET_PLAY` | forbid standby, ioctl 52, audio-in source = FM |
| 7013 `SET_STOP` | allow standby, audio-in source = none, ioctl 53 |
| 7014 `SET_ENTER_STANDBY` | ioctl 54 |
| 7015 `SET_AUTO_SEEK` | start a full or half auto search; 60 ms timer (`_once_seek_timer_mode0/1`) |
| 7016 `SET_AUTO_SEEK_BREAK` | ioctl 56, stop timers, return to the station |
| 7018 `AUTO_SEEK_OVER` | reply with the same word (**Likely** "search finished") |
| 7019 `GET_AUTO_SEEK` | reply with the 96-byte search result |
| 7017 `EARPHONE_NOT_INSERT`, 7020 `LINEIN_INSERT` | not handled: the engine **broadcasts** them |
| 2011, 1001 | reply / quit |

### `radio.app`

**Confirmed:**
- **Settings:** `fm_band`, `fm_freq`, `fm_threshold`, `fm_record_quality`, `fm_record_gain`,
  `fm_record_path`, `fm_use_preset`, `fm_cur_preset_id`, `fm_userchannel_mode`,
  `fm_userchannel_path` (read and written); `fm_line_in_check`, `fm_use_hardware_auto_seek`,
  `fm_rise_clock_when_auto_seek` and the 11 `fm_*_visible` menu keys (read).
- **Bands (`get_band_range`):** two ranges, 76.0–90.0 MHz and 87.5–108.0 MHz. **Likely** the
  first is Japan and the others share the second, differing only in step (`get_band_step`).
- **Auto search:** software search (`_scene_software_auto_seek_timer`: step, `SET_FREQ_NO_CHECK`,
  read intensity and stereo) or hardware search (`_scene_hardware_auto_seek_timer`: 7015 and
  poll 7019/7018), chosen by `fm_use_hardware_auto_seek` (0 = software in `config.txt`).
  Software search can raise the clock (`fm_rise_clock_when_auto_seek`).
- **Presets:** stored as text in `<DIR_SYSTEM_FM>default.ini` (and other `.ini` files chosen in
  "User Channel List"), format `[FM]` / `CHnn=ffffff,name` / `[END]`. A built-in default has
  three stations (87.5, 88.8, 89.0 MHz). The parser converts the file to UTF-8.
- **Option menu:** Save / Delete Channel, Auto Search, Channel List, FM Record, Record
  Quality, Record Gain, Save Path, Sensitivity, User Channel List, Tuner Region, Mute / Play.
- **Recording scene:** loads `libmmmmr.so` and records the FM audio-in (`START`, `STOP`,
  `GET_STATUS`, `GET_DISK_INFO`).

---

## `recorder.app`

**Confirmed:**
- One scene, `recorder_scene_recording`. It loads `libmmmmr.so` and `libsound.so`;
  `start_monitor` / `stop_monitor` switch the audio-in monitor (`mmm_ai_cmd 0x4D414924`).
- **Engine use:** `set_path` → `SET_PATH` (`0x4D4D5205`, folder from `sys_get_media_dir`,
  falling back between `/mnt/external`, `/mnt/card` and `/mnt/disk0`); `set_param` →
  `SET_AUDIO_PARAM` (`0x4D4D5206`) and the input gain (`mmm_ai_cmd 0x4D414921`); then
  `START`, `PAUSE`, `RESUME`, `STOP`, `GET_STATUS`, `GET_DISK_INFO`.
- **File names:** `%04d%02d%02d%02d%02d%02d` (date and time).
- **Options** (each behind `recorder_*_visible`): Record Format (WAV / MP3 / WMA, from
  `app_support_ext_recorder`), Record Quality, Record Mode (voice / line-in), Record Gain,
  Save Path.
- **Settings:** `recorder_format`, `recorder_quality`, `recorder_mode`, `recorder_gain`,
  `recorder_path`, `recorder_line_in_support`, `app_support_ext_recorder`.

---

## Resource files

Each app has `<app>.res`, `<app>.sty` and 29 `<app>_<lang>.str` files (one per language; see [`ff_fw_resources.md`](ff_fw_resources.md)) in `s480272_style_1/`
(the video ones are named `VIDEO.*`). **Confirmed:**
- `.str`: header `RES\x19`, a count, then 16-byte entries (offset, length, type 3, name
  `STR1`…`STRn`); the strings are UTF-8.
- `.sty`: scenes and resources are named by 32-bit hashes (the apps call
  `load_scene(0x…)`, `get_scene_child(0x…)`), so string IDs cannot be tied to menu items
  without the hash names.

English string counts: music 92, video 49, photo 49, camera 64, radio 36, recorder 25,
`pl_gener` 2. Strings for features that are off or missing include music "Fade In/Out",
"drm song's licence info full", "Authorization may be disabled", "Disable on clk rollback"
(DRM), "SRS 3D"/"TruBass"/"Focus" (SRS user widget), "Line In Recordings"; camera "Face
Detection", "Sticker Photo", "Activity" (motion detection), "Please plug-in USB cable".
**Confirmed** that the strings exist; whether each is reachable is **Unknown** (hash names).

---

## Unused or odd

**Unreachable apps (Likely):**
- **`radio.app` (and so `fmengine.app`) cannot be started from the shipped home screen.** No
  launcher tile (IDs 0–29) starts it, `LCD_Applications`/`TV_Applications` are `"setting;"`,
  and no other program launches it (commonui only kills it). The FM driver is still loaded at
  boot.
- **`camera.app` likewise.** Only commonui's `_op_shortcut_camera_process` starts it, on
  `MSG_SHORTCUT_CAMERA` (102), which `msg_serv.app` never sends. Its three `.desktop` entries
  are not in the app lists.

**Dead or stub code (Confirmed: no call and no stored address, unless marked):**
- `video.app`'s Flash (`.swf`) path is a stub. `video_mmm_swf_init` and `_deinit` just return 1,
  and nothing ever writes `s_swf_handle` or the `swfdec_open/cmd/close` pointers, so
  `swf_control` always fails. The "Flash Dir List" item is also hidden
  (`video_dirlist_swf_visible = 0`, `app_support_ext_video_swf = ""`). `flash.app` plays SWF
  instead.
- `m_engine.app`: `MAKE_BOOKMARK` (5030) replies and does nothing; `SET_FADE` (5006) only
  stores a flag (whether anything reads it is **Unknown**); `nplist_del_item_by_fullpath` is
  never called. Shake-to-skip (4029) can't happen: nothing sends g-sensor messages.
- `music.app`: `music_set_fade`, `music_set_ab_auto`, `music_set_ab_prev`, `music_stop` and
  `music_set_ffb_time` are never called, so "Fade In/Out" has no menu path.
  `album_anim_process` and three `plistclass_add_*_to_np` helpers are unused.
- `music.app` "Record List": `music_list_recfile_enter` goes straight to `DIR_RECORDER`
  (`/RECORD/`). The sub-menu (Voice / FM / Line-In recordings, `music_list_recfile_init` and
  the three `_proc_item_*rec` handlers) is never built.
- `music.app` My Playlist also lists MTP playlists from the database. MTP is not shipped.
- `music.app` / `m_engine.app` carry DRM types (`MMM_ACT_DRM`, `MMM_MS_DRM`) and a licence
  record in `mengine_t`; the DRM back end (`decrypt.so`, `libmdrm.so`) is missing (see
  [`ff_fw_unused.md`](ff_fw_unused.md)).
- `camera.app`: `camera_set_funny_mouth` / `camera_set_funny_glasses` (face masks, data from
  `/mnt/diska/misc/mouth.bin` and `glasses.bin`, which are not on the hidden disk),
  `camera_set_video_monitor` (motion detection) and `camera_dsc_get_resolution_map` are never
  called. The `*_enter` functions of the 19 option sub-menus are never referenced; the option
  code calls the `*_init` functions directly.
- `recorder.app`: `set_format` is an empty function (the format is passed via
  `SET_AUDIO_PARAM`).
- `video.app`: about 60 subtitle-library functions (VobSub parsing, ASS style handling, SMI
  detection, `get_sub_lang`, `select_sub_lang`, ...) and `video_set_sound_channel`,
  `video_nplist_add_dirlist`, `video_nplist_add_file` have no callers. **Likely** library code
  linked in whole.
- `pl_gener.app`: `plist_generate_proc_sys_msg` does nothing useful.

**Menus hidden by `config.txt` (Confirmed):** camera flash LED, face detection, sticker photo
(so the three sticker PNGs in `camera/stickers/` are unused), DSC free space, DV record gain;
photo "Set as…" (Likely); video "Flash Dir List"; music "Line In Recordings" (`recorder_line_in_support
= 0`).

**Settings oddities:**
- **Keys the apps use that are not in `config.txt` (Confirmed):** `music_file_path`,
  `music_file_index`, `music_file_total`, `music_fsel_mode`, `music_tag_info`,
  `music_usereq_param`, `music_srseq_param`, `music_nowplaying`, `video_nowplaying`,
  `video_np_*`, `video_play_param`, `video_fsel_mode`, `photo_nowplaying`,
  `photo_nowplaypath`, `photo_current_index`, `photo_enter_type`, `photo_path_type`,
  `fm_use_preset`, `fm_cur_preset_id`, `fm_userchannel_mode`, `fm_userchannel_path`,
  `need_gen_plist`, `key_up_down_popup_voladj`. All but the last are written before they are
  read, so **Likely** `apconfig.so` adds missing keys on `set_config` (not checked in its
  code). `key_up_down_popup_voladj` is only read; its default is **Unknown**.
- **Commented-out generic keys:** `music_fade`, `music_enter_album_coverflow`,
  `music_album_ui_change`, `photo_slide_effect_mode`, `photo_enable_seteffect`,
  `photo_set_bootlogo`, `photo_set_standbylogo` are commented out; `config.txt` instead has
  `*_lcd_*` and `*_tv_*` variants. `applib.so` holds a table of (generic, LCD, TV) key
  triples, so **Likely** applib copies the LCD or TV value into the generic key when the
  display changes, and the apps read the generic key. `music_fade` has no such triple.
- **Keys in `config.txt` that no media app reads (Confirmed by string search):**
  `dsc_shutter_volume`, `dv_activity_detect`, `dv_visible_activity_detect`,
  `dv_playback_root`, `dv_playback_fullname`.
- `music_keymap_control` sends `MSG_SET_KEY_MAPPING_SYNC` (4018), which `msg_serv.app` never
  replies to (see [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md)), so **Likely** music
  waits for applib's timeout each time the category view opens or closes.
- The video now-playing table is spelled `vide_nplist` in both `video.app` and `pl_gener.app`.

## Not done yet

- Exact meaning of the `/dev/fm` ioctl numbers (needs `fm.ko`).
- Whether `apconfig.so` creates keys on `set_config`, and the built-in defaults for missing keys.
- Mapping `.sty` hashes to scene/menu names, and so which `.str` strings are really shown.
- `m_engine` intro mode length, `extramusiclib` purpose, and use of the `music_fade` flag.
- `photo.app` thumbnail cache location and header format (`_pic_thumbnailfile_header`).
- Camera option-menu flow in detail (`_proc_item_levelone`), and the DV/DSC scene key maps.
- `playlist.so` internals (`plist_generate_medialib`, the fixed `/mnt/diska/actplaylist.db`).

## Sources

[1] SQLite release log, "SQLite Release 3.5.9 On 2008-05-14":
https://www.sqlite.org/releaselog/3_5_9.html

[2] libass public header `ass.h` (declares `ass_new_track`, `ass_read_styles`,
`ass_process_data`, `ass_step_sub`, `ass_set_style_overrides`, ...):
https://github.com/libass/libass/blob/master/libass/ass.h

[3] MPlayer `sub/vobsub.c` (defines `vobsub_set_lang`, `packet_queue_ensure`,
`vobsub_add_timestamp`; GPL v2 or later): https://github.com/pigoz/mplayer-svn/blob/master/sub/vobsub.c
