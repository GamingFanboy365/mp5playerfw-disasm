# ff.fw: the launcher (home screen)

The home screen is two files on the hidden disk:

| File | Load address | Role |
|---|---|---|
| `apps/launcher/launcher.app` | `0x66400000` | the program `manager.app` starts: builds the app list, loads the theme's desktop, starts the chosen app |
| `apps/launcher/s480272_style_1/desktop.so` | `0x47C00000` | the theme's desktop: draws the 800×480 tile screen and reads the keys |

Both keep full DWARF debug info and symbol tables (91 and 140 functions). They were built
from `launcher_main.c`, `launcher_scene_launch.c` and `desktop_appinfo.c`, and from
`Launcher_desktop_ui.c`, `launcher_scene_desktop.c` and `desktop_api.c`.
`launcher_flashgame.app` is a byte-for-byte copy of `launcher.app`; the five other
`launcher_*.app` builds are listed in [`ff_fw_unused.md`](ff_fw_unused.md).

How sure each statement is:
- **Confirmed:** read from debug info, symbols, strings or the code.
- **Likely:** a reasonable reading of the code.
- **Unknown:** written as such.

## What the home screen looks like

**Confirmed** from `desktop.so`: the screen is **3 pages of 10 round tiles**, laid out in
rows of 3, 4 and 3. The tile positions are the tables `desktop_app_id_x` and
`desktop_app_id_y`. The icons are pictures 2–31 of the theme's `launcher.res`, one per
tile, in tile order. Picture 1 is the wallpaper. Pictures 32 and 33 are the three page
dots, drawn down the left edge by `draw_page`, and picture 34 is the selection ring.

![The three home-screen pages, rebuilt from the theme files](../wiki/ATJ2279B_ff_launcher_pages.png)

*Rebuilt from the theme's pictures and `desktop.so`'s position tables. The "ID" labels are
added here. The real screen draws each tile's name from the language file instead, at
`desktop_app_name_x` / `_y`. Which of pictures 32 and 33 is the current-page dot is a
guess.*

The tile you pick is stored in the `CUR_APP_ID` setting (`save_launcher_parameter`),
the desktop closes, and `launcher.app` starts what that ID stands for. The current
wallpaper number is kept in `CUR_BG_ID` the same way.

## What each tile starts

**Confirmed:** `launcher_scene_launch` switches on `CUR_APP_ID` and builds a command line
for `manager.app` (sent with `send_sync_msg`):

| ID | Tile | Starts |
|---|---|---|
| 0 | video | `video.app` |
| 1 | music | `music.app` |
| 2 | photo | `photo.app` |
| 3 | e-book | `ebook.app` |
| 4 | browser | `browser.app` |
| 5 | calculator | `calculat.app` |
| 6 | clock | `watch.app` |
| 7 | calendar | `calendar.app` |
| 8 | recorder | `recorder.app` |
| 9 | settings | `setting.app` |
| 10–19 | game shortcuts | `emulator.app playing /mnt/diska/res_diska/launcher/<file>` |
| 20 | SNES pad icon | `emulator.app` (the game file list) |
| 21 | "GBA" icon | `emulator.app built_in_gba` |
| 22 | arcade stick icon | `emulator.app built_in_128bit_game` |
| 23–29 | game shortcuts | `emulator.app playing /mnt/diska/res_diska/launcher/<file>` |

The 17 game shortcuts, with what the icon shows:

| ID | File | Icon |
|---|---|---|
| 10 | `wof.zip` | "三國志" (*Warriors of Fate*, CPS1) |
| 11 | `sf2.zip` | *Street Fighter* |
| 12 | `The_King_of_Fighters.gba` | *The King of Fighters* |
| 13 | `Metal_Slug.gba` | *Metal Slug* |
| 14 | `fatfury2.zip` | *Fatal Fury* ("餓狼伝説") |
| 15 | `progear.zip` | *Progear* |
| 16 | `samsho4.zip` | *Samurai Shodown* |
| 17 | `punisher.zip` | *The Punisher* |
| 18 | `ffight.zip` | *Final Fight* |
| 19 | `dino.zip` | *Cadillacs and Dinosaurs* (Likely, from the art) |
| 23 | `Battle_City.NES` | a tank |
| 24 | `Super_Mario.nes` | Mario |
| 25 | `captcomm.zip` | *Captain Commando* (Likely, from the art) |
| 26 | `3wonders.zip` | *Three Wonders* (Likely, from the art) |
| 27 | `Contra.nes` | *Contra* |
| 28 | `knights.zip` | *Knights of the Round* (Likely, from the art) |
| 29 | `Dragon_Ball.gba` | *Dragon Ball* |

**None of these ROMs ship in the firmware.** The hidden disk image holds only `apps/` and
`lib/`; there is no `res_diska` folder. So, as shipped, more than half the home screen
points at files that aren't there. They were probably copied onto the hidden disk at the
factory, or the firmware relies on an earlier install having left them. Which of those
is true is **Unknown**. Game names are given here only as file names and icon art;
none of the games are in this repository.

## Starting an app

**Confirmed** from `launcher_scene_launch`, in this order:
1. A `.desktop` entry of `Type=Dict` starts `dict.app playing <Path><Exec>`. Only the
   unused `launcher.ui1` set has such entries.
2. `Type=EmulatorGame` starts `emulator.app playing <Path><Exec>`.
3. `Type=FlashGame` starts `flash.app playing <Path><Exec>`.
4. Otherwise the `CUR_APP_ID` table above is used.
5. For an ID outside 0–29, the entry's own `Path` and `Exec` are used, after checking
   that the file exists.

`launcher.app` also starts `pl_gener.app` (the playlist builder) when the setting
`need_gen_plist` is set (`_scene_launch_proc_sys`).

## The app list (`.desktop` files)

**Confirmed** from `desktop_appinfo.c`: besides the tiles, `launcher.app` builds a list of
`.desktop` entries (`appinfo_list_tp_create`). It reads them from `DESKTOP_PATH`
(`/mnt/diska/apps/`) in the order given by the settings `Applications` and
`GameApplications`. It also adds one entry per `.swf` file in `FLASHGAME_PATH` that has a
`.png` of the same name. Each entry keeps 9 keys (`appinfo_list.value[9]`, in the order of the table
`desktop_key`: `Comment`, `Path`, `Type`, `Child`, `Exec`, `Name`, `Name[xx]`, `Icon`,
`Icon_id`). A `Type=Directory` entry has children listed in `Child=`.

**Likely:** this list is what `desktop.so` shows in its plain menu view
(`menuview_create`). That's used when the screen isn't the built-in LCD, or inside a
folder entry. The tile screen (`enter_simple_launcher_sence`) is used otherwise.

The shipped `config.txt` leaves this list nearly empty:

| Setting | Value |
|---|---|
| `GameApplications` | `""` |
| `LCD_Applications`, `TV_Applications` | `"setting;"` |
| `FLASHGAME_PATH` | `/mnt/diska/res/flash/` (not on the hidden disk either) |

Longer lists are left in as comments: 40 `game1`–`game40` entries, and a 15-app LCD/TV
list. So **`game1.desktop`–`game40.desktop` are not loaded**.
- **Same games:** their first 17 point to the same files as the hard-wired tiles 10–29.
- **Extra games:** the rest add 23 more, such as `18_Tekken_Advance.gba`,
  `28_Golden_Axe_III.SMD` and `kf2k3pcb.zip`, all in the same missing folder.

One more `res_diska` use: if `/mnt/diska/res_diska/game` exists, the emulator entry is
taken from `emulator_in.desktop` instead of `emulator.desktop`. That's a folder with two
entries: `game_in` (`emulator.app built_in`) and `game_ext` (plain `emulator.app`).

## `main`

**Confirmed** order:
1. Load `applib.so` and `apconfig.so`.
2. Build the app list for the current screen (`sys_get_displayer`).
3. Load `style.so`, `fusion.so` and `commonui.so`.
4. Load the theme's desktop from `<launcher folder>/<theme name>/desktop.so` and run
   `launcher_scene_desktop` until a tile is picked.
5. Run `launcher_scene_launch`.

The labelled listings are
`disasm/ff_fw/hidden_disk/apps_launcher_launcher.app.S` and
`disasm/ff_fw/hidden_disk/apps_launcher_s480272_style_1_desktop.so.S`.
