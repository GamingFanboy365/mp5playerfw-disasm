# ff.fw: the small apps and the alternative launchers

This page covers the small programs on the hidden disk:
- `anim_on.app` and `anim_off.app` (power-on and power-off animations);
- `calibrat.app` (touch calibration);
- `tvoffset.app` (TV-out picture position);
- `watch.app` (stopwatch);
- `calendar.app`;
- `calculat.app` (calculator);
- the six spare `launcher_*.app` builds in `apps/launcher/`.

The main launcher (`launcher.app` + `desktop.so`) is in [`ff_fw_launcher.md`](ff_fw_launcher.md). How boot starts the
animations and calibration is in [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md). The leftover 480×272 artwork
is in [`ff_fw_unused.md`](ff_fw_unused.md). None of that is repeated here.

How sure each statement is:
- **Confirmed:** read from DWARF, symbols, strings, layout files or the code.
- **Likely:** a reasonable reading of the code.
- **Unknown:** written as such.

All modules here keep their symbol tables and full DWARF. That's why no symbol TSV is needed. The labelled
listings are `disasm/ff_fw/hidden_disk/apps_<dir>_<file>.S`.

## Overview

| File | Size | Load address | Functions / data symbols | Source files (DWARF) |
|---|---|---|---|---|
| `anim_on/anim_on.app` | 64,076 | `0x60C00000` | 103 / 39 | `animation_config.c`, `animation_decoder_scene.c`, `animation_poweron_main.c`, `animation_res_scene.c` |
| `anim_off/anim_off.app` | 63,380 | `0x60C00000` | 99 / 39 | the same, with `animation_poweroff_main.c` |
| `calibrat/calibrat.app` | 52,592 | `0x64C00000` | 101 / 28 | `calibration_main.c`, `calibration_scene.c`, `drv_op_calibration.c` |
| `tvoffset/tvoffset.app` | 53,420 | `0x68800000` | 90 / 24 | `tvoffset_main.c`, `tvoffset_scene.c`, `tvoffset_ui.c` |
| `watch/watch.app` | 82,328 | `0x66000000` | 168 / 27 | `stopwatch_ctl.c`, `stopwatch_main.c`, `stopwatch_scene.c`, `stopwatch_ui.c` |
| `calendar/calendar.app` | 111,308 | `0x65C00000` | 179 / 128 | `calendar_main.c`, `calendar_play.c`, `calendar_scene.c`, `calendar_ui.c`, `date.c`, `getHoliday.c`, `solar2lunar.c` |
| `calculat/calculat.app` | 114,040 | `0x65800000` | 206 / 33 | `BigInteger.c`, `calc_expr.c`, `calculErrProcess.c`, `calcul_main.c`, `calcul_play.c`, `calcul_scene.c`, `calcul_ui.c`, `float_simlib.c` |
| `launcher/launcher_*.app` (6 files) | see below | `0x66400000` | 79–102 / 31–35 | `launcher_main.c`, `launcher_scene_launch.c`, `desktop_appinfo.c` |

**Confirmed:** the function counts include the C runtime (`crt*`) and the syscall stubs. Each app's own code is
only a few dozen functions.

### The common app skeleton

**Confirmed** for watch, calendar, calculator, tvoffset and calibrat. Each app does the same steps:
1. `dlopen` `applib.so`, `commonui.so`, `gui.so`, `style.so`, `apconfig.so`. Watch, calendar and calculator also load `fusion.so`.
2. `applib_init`.
3. Pin a clock domain (`sys_pm_set_clk_domain`).
4. Open `commonui.sty` and `<app>.sty`.
5. Run one scene: load scenes from the `.sty`, open `<app>.res`, and open `<app>_<lang>.str` (calibrat and tvoffset have no `.str`).
6. Create a window, then run `get_msg`/`dispatch_msg` until `exit_msg_loop`.

Window message 12 is a touch event and 13 is a key event. A key event's value is
`key | type` (the `KEY_*` and `KEY_TYPE_*` enums are in every app's DWARF; see [`ff_fw_keys.md`](ff_fw_keys.md)).
Apps quit by sending `MSG_APP_QUIT` (1001) to their own name, for example `send_async_msg("watch.app", 1001)`.

The user wallpaper comes from `get_user_bg_pic("bg_<app>.bin")`:
- watch uses `bg_stopwatch.bin`;
- calendar uses `bg_calendar.bin`;
- the calculator uses `bg_calculator.bin`.

## Power-on and power-off animations (`anim_on`, `anim_off`)

`config.app` starts them (stage 1 and stage 6 of its stage machine; see
[`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md)). The two programs are the same code built twice. They
differ only in their key names, their file names, and the details listed below.

### Two modes

**Confirmed** (`animation_cfg_read_start_mode`, enum `ANIMATION_START_MODE_RES` = 0 / `_DECODER` = 1):

| Mode | Scene function | What it shows |
|---|---|---|
| 0, "res" | `animation_res_scene` | Frames from `<theme dir>/anim_on.res` (or `anim_off.res`), copied straight into the frame buffer |
| 1, "decoder" | `animation_decoder_scene` | An animated GIF (or another picture) decoded with `libmmmid.so` and scaled with `ipp.so` |

**Confirmed:** the mode is read from the key `poweron_start_mode` (or `poweroff_start_mode`). In `config.txt`
that key is commented out. `applib.so` fills it in instead: its table `s_displayer_configs` copies
`poweron_lcd_start_mode` or `poweron_tv_start_mode` into `poweron_start_mode`, depending on which display is
active (`_load_lcd_configs` / `_load_tv_configs`). The same applies to `poweroff_*`. All four are 0 in
`config.txt`. **Likely** result: both animations always use the `.res` frames, and the GIF files are never
opened.

### Mode 0: `.res` frames

**Confirmed** from `res_load_style` and `animation_res_scene`:
1. Pick a scene by the screen rotation (`sty_get_view_rotation`). Rotation 0 or 180 picks the landscape scene.
   Rotation 90 or 270 picks the portrait one.
2. Take the picture region `0x69CB95EE` from that scene. Its frame count is the 16-bit value at byte 18 of the
   region record.
3. Open `/dev/fb` and get the frame-buffer address with ioctl `0x4663`.
4. For each frame: `get_picregion_frame`, then `gui_load_bitmap_into_buffer` straight into the frame buffer,
   then ioctl `0x4666` (**Likely** "show the buffer").
5. Sleep between frames, then fall into an empty message loop. `proc_sys_msg` only clears the message.

Decoded from the `.sty` files (format as in [`ff_fw_unused.md`](ff_fw_unused.md#not-yet-checked); the scene
size is at bytes 4–7 of the scene record):

| File | Scene | Scene size | Region size | Frames listed |
|---|---|---|---|---|
| `anim_on.sty` | `0x906CA0B4` (landscape) | 800×480 | 800×480 | 17: `PIC18`–`PIC34` |
| `anim_on.sty` | `0xEE295EC8` (portrait) | 240×400 | 480×272 | 17: `PIC1`–`PIC17` |
| `anim_off.sty` | `0x2DD71C48` (landscape) | 800×480 | 800×480 | 1: `PIC15` |
| `anim_off.sty` | `0xFFA7258C` (portrait) | 272×400 | 480×272 | 15: `PIC1`–`PIC14`, then `PIC10` again |

So the stock 480×272 "welcome" and "goodbye" tiles that [`ff_fw_unused.md`](ff_fw_unused.md) lists as
leftovers *are* referenced, but only by the portrait scenes. **Likely** they never show: this panel is used in
landscape, and a 480×272 picture doesn't fit a 240×400 or 272×400 scene anyway.

**Timing (Confirmed):** both apps aim for 50 ms per frame, minus the time the frame took to load. They clamp
it differently:
- `anim_off` sleeps at least 20 ms.
- `anim_on` sleeps 80 ms whenever the result is under 80 ms, which is always. So the 50 ms target never takes effect.

**Likely:** the 17 power-on frames take about 1.4 s plus load time. The single "Bye Bye" frame is shown, then
the app returns, and `config.app` powers off.

### Mode 1: decoder

**Confirmed** from `decoder_load_style` and `animation_decoder_scene`:
1. Pick the file name by rotation. Rotation 0/180 uses `poweron_pic_sidelong_name`; otherwise
   `poweron_pic_upright_name`.
2. Open `<theme dir>/<name>`. If it can't be opened, use `def_poweron_pic_*_name` instead.
3. `dlopen` `libmmmid.so` and `ipp.so`. Set the file, read its info, and treat `"gif"` specially (`s_is_gif`).
4. Decode frames in `_decode_cb`, scale them (`_post_process`, "zoom failed"), and paint them from a single-shot timer (`_proc_timer_paint`).

**Confirmed:** the GIFs ship in the theme folders:

| File | Size (px) | Frames (graphic-control blocks) |
|---|---|---|
| `poweron_sidelong.gif` | 400×240 | 17 |
| `poweron_upright.gif` | 240×400 | 17 |
| `poweroff_sidelong.gif` | 400×240 | 15 |
| `poweroff_upright.gif` | 240×400 | 15 |

The `config.txt` comment for `poweroff_start_mode` says mode 1 reads "the gif, or the picture set in Photo". That
fits the `photo_*_set_bootlogo` keys in `applib.so`. Whether `photo.app` ever rewrites these names is
**Unknown**.

### Other details

- **Confirmed:** both apps call `sys_forbid_screensaver` and `sys_forbid_auto_standby` around the scene.
- **Confirmed:** `anim_on` lowers its own thread priority by 2 (`pthread_setschedparam`, priority value + 2). `anim_off` doesn't.
- **Confirmed:** `anim_off`'s `res_load_style` never calls `sty_set_screen_size`. `anim_on`'s does.
- **Confirmed:** the error message "poweron init error!" in `calibrat.app` is copied from `anim_on`.

## Touch calibration (`calibrat`) and the touch panel

### What the app does

**Confirmed** from `calibration_scene`, `_scene_callback` and `drv_op_calibration.c`:
- It opens `/dev/tp` (`calibration_open`; "Open touch pannel fail!").
- It shows three 35×35 targets, all the same picture (`calibrat.res` `PIC1`), at (30, 9), (222, 227) and (415, 121).
- It waits for a touch-down (message 12, `TP_TYPE_DOWN`) within 25 pixels of the current target (`_calibration_check`).
- It reads the raw position with ioctl `0x10170004` ("Get absolute coordinate fail!").
- It stores {target x, target y, raw x, raw y} as reference point 1, 2 or 3.
- After the third point, `calibration_start` sends the 48-byte `ref_point` with ioctl `0x10170003` (`TPIO_SET_REF_POINT`).
- It then saves an 80-byte block starting with the text `magic_calibration_check` as `TP_CALIBRATION_INFO` (112 bytes).
- It sets `TP_CALIBRATION_FLAG = 1` and calls `sync_config`.

The only key it handles is B (short, `0x04000800`), which leaves without calibrating. `calibration_control`, a
dispatcher for the five driver calls, is never called.

**Confirmed:** the error and return codes are −900 (open), −901 (read), −902 (no panel) and −903 (set points).

### How it can be started

**Confirmed:** three places name `/mnt/diska/apps/calibrat/calibrat.app`.

| Caller | Condition | Shipped setting |
|---|---|---|
| `config.app` at boot | `CALIBRATION_WHEN_USB_IN = 1` and `TP_CALIBRATION_FLAG` ≠ 1 | 0 and 1, so not started |
| `setting.app` `_tp_calibrat_cb` | menu item shown if `setting_menu_advanced_tp_calibrat_visible` (from the `_lcd_`/`_tv_` keys) | both 0, so the item is hidden |
| `usb.app` (`_invoke_calibration`, a function-name string; the binary is stripped) | `CALIBRATION_WHEN_USB_IN` / `TP_CALIBRATION_FLAG` | **Likely** the same test as `config.app`, so not started |

### Is there a touch screen?

**Confirmed** facts:
- **The driver exists.** `tp.ko` (450,272 bytes, with symbols and debug info) is a driver for a Silead **GSL1680**
  capacitive touch controller. It talks bit-banged I²C (`gslx680_i2c_comm_gpio.c`, `GSLX680_I2C_Read/Write`).
  It also carries the chip's firmware (`GSLX680_FW`) to load into it: nine identical copies, one per C file
  that includes the header (see [`ff_fw_drivers_av.md`](ff_fw_drivers_av.md)).
- **It was built for a 7-inch 800×480 panel.** Its source folder is `tp_lib/7_inch_800_480_GSL1680_TP/`.
- **It has extras.** There is resistive-style 3-point calibration (`tp_calibration.c`: `_3points_to`, `set_calibration_points`,
  `adc_to_coordinate`), a handwriting queue, and jitter filtering.
- **The ioctl switch matches calibrat.** `tp_ioctl_inner` has 13 cases, including `_set_rotate`, `_set_work_mode`, `set_calibration_points`,
  `_get_calibration_coordinate` and `_read_handwriting`. **Likely** cases 3 and 4 are calibrat's `0x10170003` and `0x10170004`.
- **Nothing loads `tp.ko`.** `config.app`'s driver list has no `tp.ko` and no `mknod /dev/tp`. No file on the hidden disk or
  in the package has the string `tp.ko`, except `tp.ko` itself and the upgrade tool's replace list (`FMTool.cfg` `REPLACE`).
  - Two other files only *contain* those letters: `init.exe` and `usb.app` have `amtp.ko`.
  - `usb.app` only ever points at the start of `amtp.ko`, never at its `tp.ko` tail (checked every `lui`/`addiu` pair).
- **Only two programs name `/dev/tp`:** `calibrat.app` and `libmmmfp.so` (the Flash player).
- **The setting assumes no panel.** The `config.txt` comment for `TP_CALIBRATION_FLAG = 1` says "1: the TP needs no calibration or is
  already calibrated (for non-TP designs)".
- **`msg_serv.app` ignores touch.** It doesn't read touch input (see [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md)).

**Likely:** this device has no touch panel, or has one the firmware never switches on. The SDK project is a
touch-panel case (`case_tp` in the build paths), so every app keeps touch handlers, and `tp.ko` ships because
the upgrade tool treats it as a board-specific file.

**Correction:** [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md) says `usb.app` loads `tp.ko`. The string
in `usb.app` is `amtp.ko` (MTP), which doesn't ship.

**Odd (Confirmed):** `calibrat.sty` is the only app layout with a 480×272 header and 480×272 scenes. Every other
app's `.sty` is 800×480. The target positions above are in 480×272 coordinates. If calibration ever ran on the
800×480 panel, the targets would sit in the top-left part of the screen. Whether the GUI scales the layout is
**Unknown**.

## TV-out position (`tvoffset`)

**Confirmed:**
- **Started by** `setting.app` `_adjust_screen_size_cb`, which sends `/mnt/diska/apps/tvoffset/tvoffset.app` to `manager.app`.
- **When it's shown.** The menu item is visible when `setting_menu_adjust_screen_size_visible` is on. That comes from
  `setting_tv_menu_adjust_screen_size_visible = 1` and `setting_lcd_… = 0`, so only on the TV display.
- **State:** `s_xoffset` and `s_yoffset` start at 5 and 5 in `.data`. They are then read with `sys_get_displayer_offset`.
  `s_mode` starts at 1 and picks the axis.
- **Keys** (from `_callback`):

| Key value | Key | Action |
|---|---|---|
| `0x04000400` / `0x02000400` | A short / long release | next axis (`s_mode++`; odd = vertical) |
| `0x20000100` | L pressed | current axis offset + 1 (up to 16) |
| `0x20000200` | R pressed | current axis offset − 1 (down to 0) |
| `0x04000800`, `0x01000800`, `0x04004000` | B short / B hold release / HOME short | exit |

- **Saving:** each change calls `applib`'s `sys_set_displayer_offset(x, y)`. That sends an ioctl to `/dev/fb`, then saves
  `TVOUT_HDMI_OFFSET_W/H`, `TVOUT_YPBPR_OFFSET_W/H` or `TVOUT_CVBS_OFFSET_W/H` for the current output. None of these keys
  are in `config.txt`. On failure it prints "displayer offset adjusting failed!".
- **Touch:** there are also hit tests for touch (`_scene_proc_tp`). They are long chains of hard-coded rectangles that set an offset
  to 0–16 directly, like tick marks on two sliders.
- **Layout:** `tvoffset.sty` is one 800×480 scene: a 152×9 and a 9×152 bar, 22×22 knobs, four 30×30 arrows at the screen edges,
  and two 60×52 buttons in the bottom corners.

**Odd (Confirmed):**
- `tvoffset.desktop` is named "Stopwatch" in all 29 languages (already noted in [`ff_fw_unused.md`](ff_fw_unused.md)).
- `main` prints "plist generate init error!" on failure, a message copied from the playlist builder.
- The touch rectangles (for example x < 450 with y between 121 and 152) don't obviously match the 800×480 layout. **Likely** they were written for an older layout.

## Stopwatch (`watch`)

**Confirmed:**
- **Laps:** `watchs` holds 6 laps of `watchvalue_t {hour, minutes, seconds, hundredSeconds}`. `curwatchvalue` is the running
  value and `startTicks` (a `timeval`) the start time.
- **Display:** time is shown as `"%02d : %02d : %02d.%02d"` (`timeTostr`).
- **Timer:** `stopwatch_scene` starts `set_timer(1, onTimer)`, a 1 ms timeout, so in practice once per message-loop
  turn. `onTimer` reads `do_gettimeofday` and redraws.
- **Keys** (key-down type `0x2000xxxx`):

| Key | Action |
|---|---|
| A | start/stop (`startCurWatch`). While running it calls `sys_forbid_auto_standby` / `sys_forbid_screensaver` |
| R | lap (`startNextWatch`) |
| X | "restart?" dialog (`watch_menu`, `_watch_restart_dlg_cb` clears all laps) |
| HOME | exit |
| Volume + / − | volume bar |
| B (short, long or hold release) | quit (`MSG_APP_QUIT` to `watch.app`) |

- **Touch:** touch (message 12) is handled with button hit tests too.
- **Rotation:** `_proc_sys_msg` handles screen rotation (`paint_when_rotate`, `is_upright_disp`) and the fusion transition effect.
- **Files:** `watch.sty` has one 800×480 scene. `watch.res` has 21 pictures: an 800×480 wallpaper, an 800×430 panel,
  digit strips, buttons and lap rows.
- **Config keys read:** none of its own.

## Calendar (`calendar`)

**Confirmed:**
- **Today's date:** `calendar_load` opens `/dev/rtc` and reads it with ioctl 2 (**Likely** "get date"). It then draws the month
  table, date bar, info bar and the current day.
- **Range:** years wrap between 1970 and 2100 (`_onKeyNextDay`, `_onKeyPrevDay`, `calendar_key_mamage`). The arrows and L/R,
  with the down, long and hold key types, move by day, week, month or year (**Likely** from the shape of the code).
- **Grid:** 6×7 day cells (`ui_array[6][7]`, `dateTabX[7]`, `dateTabY[6]`).
- **Touch:** `calendar_tp_mamage` turns touches on the grid into key messages (`gui_wm_send_key_message`).
- **Lunar dates (`solar2lunar.c`):**
  - It works from tables based on 1901-01-01 (`baseYear` 1901, `baseChineseYear` 4597, month 11, day 11).
  - It has a 20-entry `bigLeapMonthYears` list and solar-term maps.
  - It names stems, branches, animals, months and the 24 solar terms in GBK, with `_F` copies in Big5 for
    traditional Chinese (`get_language_mode`).
  - The variable names and constants match a well-known public Chinese-calendar algorithm for 1901–2100
    (see Sources). That's a match by names and constants only; the code wasn't compared.
- **Holidays (`getHolidayStr`):**
  - Fixed-date holidays come in English ("New Year's Day", "Valentine's Day", "Fool's Day", "Halloween Eve",
    "Christmas Day") and in GBK and Big5 Chinese.
  - The Chinese list includes Spring Festival, Dragon Boat, Qixi, Mid-Autumn, Double Ninth and
    National Day, plus several commemorative days.
  - Mother's Day and Father's Day are computed (`isMother_Day`, `isFather_Day` via `dayOfWeek`).
- **Files:** `calendar.sty` has one 800×480 scene. `calendar.res` has 29 pictures, including 20 small 21×30 digit pictures.

**Odd (Confirmed):** "valentine's day" is stored twice, once in lower case. The function names keep the typo
`_mamage` ("manage").

## Calculator (`calculat`)

**Confirmed:**
- **Number type:** it doesn't use the FPU or soft-float. `float_simlib.c` and `BigInteger.c` implement decimal numbers as
  `float_type {BigInteger bInteger; int declen}`. A `BigInteger` is an 80-byte digit array plus a sign bit.
- **Operations:** add, subtract, multiply, divide, compare, modulo, reciprocal (`float_reverse`) and square root. `float_sqrt`
  is an iterative method with fixed limits: "9999999.9999999", "0.0001", "0.0005".
- **Parsing:** `calc_expr.c` parses infix with an operator stack and a 7×7 precedence table (`priotbl`). It has a
  100-entry operand stack and 640-byte input and display buffers.
- **Error strings** (`s_errStr`, English only, not translated): "Divided by zero", "Out of range",
  "Cannot apply SQRT to negative", "Expression too long".
- **Memory register:** `s_mValue` plus an "M" indicator (`calcul_draw_mflag` / `calcul_wipe_mflag`).
- **Percent:** handled by appending `"/100"` to the expression.
- **Keys:** the key grid is moved with the arrow keys and pressed with OK (`calcul_key_manage`, `_calcul_key_ok`). The callback
  has the same key template as the calendar. How touch input maps to keys wasn't traced.
- **Files:** `calculat.sty` has a 240×400 portrait scene and an 800×480 scene. `calculat.res` has 32 pictures,
  mostly 140×48 keys. `PIC1` is the 480×272 wallpaper left over from the old layout (see [`ff_fw_unused.md`](ff_fw_unused.md)).

**Odd (Confirmed):** `dealInputError` is an empty 8-byte function that is still called from three places.

## The alternative launchers

### Which one runs

**Confirmed:** nothing in `config.txt` picks a launcher. `manager.app`, `config.app` and `commonui.so` all
hard-code `/mnt/diska/apps/launcher/launcher.app`. The spare builds also hard-code that path to find their theme
folder (`dirname` of it). No file names any of them. So only `launcher.app` runs, and the six others are
unused.

The `config.txt` launcher section is wrapped in `//#ifdef LAUNCHER_800_480` comments. **Likely** it was edited
by hand for the 800×480 tile launcher.

**Confirmed:** every launcher build loads `<launcher folder>/<current theme>/desktop.so`, so they would all load
the same `s480272_style_1/desktop.so`. That is the only desktop that ships, and it was built together with `launcher.app`. Its
`scene_desktop_s` (544 bytes, tile fields such as `app_icon_canvas_id`, `page_sel_res`, `cur_app_id_bak`)
matches only `launcher.app`'s. Each spare build has its own, different `scene_desktop_s`. **Likely** any of
them would pass a struct the shipped `desktop.so` doesn't expect, and fail or crash. None has its own theme folder or
desktop.

None of the launchers contains a screen size. The layout and resolution live in `desktop.so` and the `.sty`.

### How they differ

All are built with GCC 3.4.4 (mipssde-6.06.01). Their DWARF source folders differ (`apps/desktop/<name>`).

| File | Same as | Desktop struct (`scene_desktop_s`) | Launch logic | Notes |
|---|---|---|---|---|
| `launcher_flashgame.app` | byte-identical to `launcher.app` | 544 bytes (tiles) | `CUR_APP_ID` tiles, `.desktop` types, flash games | The main launcher's source folder is itself named `launcher_flashgame` |
| `launcher_F15.app` | — | 1,324 bytes: `head_page_1`–`4`, `music_bar`, `photo`, `video_bar_addr`, `ebook_bar_addr`, `np_fullpath` | Special cases for `Video`, `EBook`, `Photo`: resumes the last file with keys `video_np_fullpath`, `ebook_file_full_path`, `photo_file_path_from_launcher`, `photo_current_index`, `start_*_from_widget` | A home screen with media "widgets" and four header pages. It also loads `mnavi.so`, and `app_data` has an extra `mnavi_lib` field. A local copy of `"launcher/s480272_style_1/launcher.res"` is never used. None of its keys are in `config.txt` |
| `launcher_RK.app` | — | 148 bytes: `window_start_x`, `window_pot_x_max`, `first_icon_pot_y`, `bg_yuv_buffer` | Plain: `<Path>/<Exec>` via `manager.app` | **Likely** a scrolling icon strip. "RK" is **Unknown** |
| `launcher_nor.app` | — | 96 bytes: only menu/menuview, `display_mode`, `focus_app_id` | Plain | Rebuilds the list when the display changes (`sys_get_default_displayer`, `s_last_displayer`). **Likely** "nor" means a plain list menu, or the NOR-flash variant (`config.txt` has `NANDBASE`, "otherwise a NOR design"). Unknown which |
| `launcher_s480272.app` | same `.text`, `.data`, `.init`, `.fini` as `launcher_nor.app` | 96 bytes | Plain | Only the debug info differs (source folder `launcher` against `launcher_nor`). Despite the name, it holds no 480×272 code |
| `launcher_style_59.app` | — | 384 bytes: `max_screen_num`, `now_screen`, `canvas_id_dot`, `null_icon_num` | `Type=Dict`, `EmulatorGame`, `FlashGame`, `usb` ("udisk"), `tools` | See below |

`launcher_style_59.app` in more detail:
- **Layout:** a multi-screen icon grid with page dots. It reads `bigicon_line_num`, `bigicon_per_line_icon_num`,
  `first_screen_line_num` and `first_screen_per_line_icon_num`, none of which are in `config.txt`.
- **Test override:** if `/mnt/disk0/sjgtest/Applications.sjg` exists, it reads the app list from that file and prints "exist file: Applications.sjg".
- **Tools:** `Type=tools` entries start one of `tools_name` = {`calculat`, `calendar`, `watch`}.
- **USB:** a `usb` entry starts `usb.app udisk`.

**Confirmed:**
- **App list:** the plain builds read only `Applications` and `DESKTOP_PATH`. `applib` fills `Applications` from
  `LCD_Applications` = `"setting;"`, so they would show a single Settings entry.
- **Removed from four builds:** F15, RK, nor and s480272 lack `GameApplications`, `FLASHGAME_PATH`, `CUR_APP_ID` and the
  `res_diska` game shortcuts. Only `launcher.app` (and its copy) has the 30-tile ID table.
- **Common parts:** all keep `FOCUS_APPID`, `need_gen_plist` (which starts `pl_gener.app`) and the `.desktop` parser.

The `.desktop` sets in `apps/launcher/` that only these builds could use are also unused:
- `tools*.desktop`: `Type=Directory` folders of recorder, watch, calculator, calendar, camera and Flash;
- `dict*.desktop`, `flash*.desktop`, `game*.desktop`.

## Unused or odd

| Item | Status |
|---|---|
| GIF animations (`poweron_*.gif`, `poweroff_*.gif`) | **Likely unused.** The shipped start mode is 0 (`.res` frames) |
| 480×272 "welcome"/"goodbye" frames | Referenced only by the portrait scenes (240×400 / 272×400). **Likely never shown** |
| `anim_off` portrait list repeats `PIC10` as its 15th frame | **Confirmed** odd |
| `anim_on` sleep clamp | **Confirmed:** always at least 80 ms, so its 50 ms target never applies (`anim_off` uses a 20 ms minimum) |
| `calibrat.app` | **Confirmed** not started with the shipped settings, and `/dev/tp` is never created, so it would fail with "Open touch pannel fail!" |
| `calibrat.sty` is 480×272 | **Confirmed.** The only app layout not made for 800×480 |
| `calibration_control` | **Confirmed** never called |
| `tp.ko` (GSL1680, 7" 800×480) | **Confirmed** never loaded by any program |
| Touch handlers in watch, calendar, calculator, tvoffset | Present, but **Likely** dead: no touch events reach them |
| `tvoffset.desktop` named "Stopwatch"; "plist generate init error!" in tvoffset | **Confirmed** copy-paste leftovers |
| `TVOUT_*_OFFSET_W/H` | Written by `applib`, not in `config.txt` |
| `calculat` `dealInputError` | **Confirmed** empty stub |
| `calculat` 240×400 portrait scene and 480×272 `PIC1` | Leftovers |
| `launcher_F15`, `_RK`, `_nor`, `_s480272`, `_style_59`, `_flashgame` | **Confirmed** never started. All but `_flashgame` don't match the shipped `desktop.so` |
| `launcher_nor` = `launcher_s480272` | **Confirmed** identical code and data |
| `/mnt/disk0/sjgtest/Applications.sjg` in `launcher_style_59` | **Confirmed** a test override file path |
| Config keys only the spare launchers read (`bigicon_*`, `first_screen_*`, `start_*_from_widget`, …) | **Confirmed** absent from `config.txt` |
| `usb.app` "loads `tp.ko`" in [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md) | **Confirmed** wrong: the string is `amtp.ko` (that page is now corrected) |

## Not done yet

- The meaning of `/dev/fb` ioctls `0x4663` and `0x4666`, and of the `/dev/rtc` ioctl 2, in the drivers.
- Map the 13 `tp_ioctl_inner` cases to exact command numbers. Check how `tp.ko` would be loaded if a board used it.
- Full key maps for the calendar and calculator (only the overall shape was read).
- Check whether `photo.app` rewrites the `poweron_pic_*` names (start mode 1).
- Draw the calendar, calculator, watch and tvoffset screens from their `.res` and `.sty` files.
- The exact layout of the scenes inside `desktop.so` that the spare launchers expect. Only their own struct sizes were compared.
- `usb.app` is stripped, so its `_invoke_calibration` condition is only Likely.

## Sources

- Silead GSL1680 capacitive touch controller: datasheet copies at
  <https://www.cl.cam.ac.uk/teaching/1617/ECAD+Arch/files/pcb/lcd/GSL1680.pdf> and
  <https://download.gigadevice.com/Datasheet/DS-GSL1680-Datasheet-CN-Rev3.2.pdf>. Linux binding (I²C address
  0x40): <https://www.kernel.org/doc/Documentation/devicetree/bindings/input/touchscreen/silead_gsl1680.txt>.
- Chinese calendar algorithm for 1901–2100 with `baseChineseYear` 4597, `bigLeapMonthYears` and term maps:
  <https://herongyang.com/Year/Program-Chinese-Calendar-Program-in-Java.html> and
  <https://herongyang.com/Year/Program-Chinese-Calendar-Algorithm.html>.
