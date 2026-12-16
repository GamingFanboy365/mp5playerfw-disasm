# ff.fw: emulator front end

The emulator is three layers, each its own file:

| Layer | File | Role |
|---|---|---|
| App | `apps/emulator/emulator.app` on the hidden disk (`0x68800000`) | menus, file list, settings, save slots, key maps; sends commands |
| Engine | `/mnt/sdisk/libemu.so` (`0x50800000`, source folder `mmm_emu/simcommon`) | runs the game loop: keys in, frames out, commands to the core |
| Core | one of `libsfc`, `libp1`, `libg1`, `libgb1`, `libf1`, `libm1`, `libsg1-3` (`0x51400000`) | the console itself; see [`ff_fw_emulators.md`](ff_fw_emulators.md) |

How sure each statement is:
- **Confirmed:** read from debug info, symbols, strings or the code.
- **Likely:** a reasonable reading of the code.
- **Unknown:** written as such.

The labelled listings are `disasm/ff_fw/hidden_disk/apps_emulator_emulator.app.S` and
`disasm/ff_fw/libemu.so.S`.

## `emulator.app`

**Confirmed:** it ships with full DWARF debug info and a symbol table (413 functions).
It was built with GCC 3.4.4 (mipssde) from 15 source files in
`…/usdk227c/case_tp/apps/desktop/emulator/`. The build path shows an ATJ2273B project
folder, the same leftover as elsewhere in this firmware.

| Source file | Functions | What it does |
|---|---|---|
| `emulator_main.c` | 4 | `main`: loads the UI libraries, reads the game-box and game-lock settings, updates cores, parses arguments |
| `emulator_scene.c` | 20 | the scene: header bar, volume bar, menu view, theme |
| `emulator_play.c` | 64 | everything that talks to the engine (below), frame-buffer switching, clocks, core versions and updates, the Flash player path |
| `emulator_sys_dep.c` | 8 | message queues and `dlopen` wrappers (`emutest_mq_*`, `emutest_lib_load`) |
| `em_first_level_menu.c` | 5 | the game file list |
| `em_second_level_menu.c` | 16 | the in-game menu: continue, save, load, restart, settings, change disc, quit |
| `em_third_level_menu.c` | 18 | save slots with thumbnails and play time, sound, display mode, key map, version |
| `em_fourth_level_menu.c` | 20 | key mapping, per console |
| `em_recent_*_menu.c`, `em_handle_list_menu.c`, `em_info_menu.c`, `em_display_mode_menu.c` | 26 (17, 5, 2, 2) | recent games, gamepad list, game info, display mode |
| `emug1_checkBinfile.c` | 1 | `checkBinFile`: tells a Mega Drive `.bin` ROM from a PlayStation `.bin` image |
| `em_engine.c` | 2 | mounts and unmounts the drivers the emulator needs |

### Arguments

The launcher's `.desktop` files start it as `emulator.app`, `emulator.app GBC`, `MD`,
`NES`, `SFC` or `built_in`. **Confirmed** from `main`, it also takes:
- `playing` *rom*: start that ROM straight away (copied into `romFullPath`);
- `resume`: start the game saved in the `emu_playback_param` setting;
- `list` *n*: open the file list at entry *n*;
- `built_in_gba` and `built_in_128bit_game`: open the built-in game folders
  `/mnt/diska/res_diska/game_gba` and `/mnt/diska/res_diska/game_128bit_game`.

**Neither built-in folder is on the hidden disk image**, which has only `apps/` and `lib/`.

### Built-in game shortcuts in the launcher

**Confirmed:** `launcher.app` (and `launcher_flashgame.app`) has a fixed list of what to
start for each `CUR_APP_ID`, a setting the 800×480 desktop (`s480272_style_1/desktop.so`)
writes when a tile is chosen. That desktop's tiles are `Gvideo`, `music`, `photo`, `ebook`,
`browser`, `calculator`, `watch`, `calendar`, `recorder`, `setting` and `game1`–`game17`.

| `CUR_APP_ID` | Starts |
|---|---|
| 0–9 | the video, music, photo, e-book, browser, calculator, clock, calendar, recorder and settings apps |
| 20 | `emulator.app` (file list) |
| 21, 22 | `emulator.app built_in_gba`, `emulator.app built_in_128bit_game` |
| 10–19, 23–29 | `emulator.app playing /mnt/diska/res_diska/launcher/<game>` |

The 17 fixed games (by file name, ID order): `wof.zip`, `sf2.zip`,
`The_King_of_Fighters.gba` (ID 12, **Likely**), `Metal_Slug.gba`, `fatfury2.zip`,
`progear.zip`, `samsho4.zip`, `punisher.zip`, `ffight.zip`, `dino.zip`,
`Battle_City.NES`, `Super_Mario.nes`, `captcomm.zip`, `3wonders.zip`, `Contra.nes`,
`knights.zip`, `Dragon_Ball.gba`.

**None of these ROMs, and no `res_diska` folder, ship in this firmware.** So the
shortcuts would open nothing, unless the factory copies the games onto the hidden disk
separately. Whether the `game1`–`game17` tiles are drawn on screen with this theme isn't
checked.

### Which core a file goes to

`judge_gametype_byname` looks at the extension. `.bin` and `.img` files are opened
and checked by `checkBinFile`, because `.bin` is both a Mega Drive ROM and a
PlayStation disc image. The extension lists in `config.txt` agree:

| Extensions | Core |
|---|---|
| `gba` | `libg1.so` (GBA) |
| `sfc`, `smc` | `libsfc.so` (SNES) |
| `zip`, `fba` | `libsg1-3.so` (arcade) |
| `img`, `bin`, `iso`, `mdf` | `libp1.so` (PlayStation) |
| `nes` | `libf1.so` (NES) |
| `smd`, `bin`, `mdx` | `libm1.so` (Mega Drive) |
| `gb`, `gbc` | `libgb1.so` (Game Boy / Color) |
| `swf` | the Flash player path; **turned off** in `config.txt` (`//app_support_ext_emulator_flash="swf"`) |

### Loading and updating cores

**Confirmed** from `emu_setdrvmode` and `version_update_bytype`:
- Each core has a load mode (`emu_loadmode_g1`, `_sfc`, `_gb1`, `_m1`, `_f1`, `_cp1`,
  `_p1`): **0** loads `/mnt/sdisk/libX.so` (the shipped core), **1** loads
  `/mnt/sdisk/libX+.so`, and anything else loads `/mnt/disk0/libX.so`.
- At start-up `version_update` checks `emu_update_path` (`/mnt/disk0/` in
  `config.txt`). If a core there has a higher version number (its `*_SO_VERSION` string, such as
  `GB1_SO_VERSION`, read by `_get_emu_version_bypath` and compared with `atoi`), it's copied to `/mnt/sdisk/libX+.so`. `libsg2.so` and
  `libsg3.so` are copied to `libsg2+.so` and `libsg3+.so`; no version check was seen
  for those two (**Likely**).

### Encrypted games and key files

`emu_get_secretkey` reads `emu_sec_mode` and `emu_path_mode`. It then picks the key
file from `emu_key_path` (one file for all) or `emu_key_path_md`, `_gb1`, `_sfc`,
`_ps`, `_gba`, `_cp1`, `_nes` (one per console). It sends the path to the engine as
command 17. `config.txt` sets `emu_path_mode = 0` (one key file for every console,
`/mnt/sdisk/key_all.txt`) and `emu_sec_mode = 1`. The `emu_loadmode_*` settings aren't in
`config.txt`, so every core loads with its default. The key format is in [`ff_fw_emulators.md`](ff_fw_emulators.md#encrypted-games).
**Confirmed:** neither the app nor `libemu.so` contains the decryption itself; each core
does that.

### Save slots

**Confirmed:** a save slot is `<rom path without extension><n>.prg`
(`get_game_progress_path`, `"%d.prg"`). The engine makes a thumbnail for each slot
(command 12). The menu shows it with the play time.

### Key maps

**Confirmed:** `keymap_load_default_cfg` reads one setting per button and console,
`emu_<console>_key_<button>`, for `sfc` (13), `cp1` (15), `ps` (15), `md` (13), `gba`
(11), `gb1` (10), `nes` (9) and `flash` (13). The DWARF enums give each console's
buttons. For example, PlayStation has `SQUARE`, `CROSS`, `CIRCLE`, `TRIANGLE`, `L1`, `R1`,
`L2` and `R2`, and Mega Drive has `A`, `B`, `C`, `X`, `Y`, `Z` and `MODE`.

## Engine commands

`emulator.app` opens `libemu.so` with `dlopen` and talks to it through three POSIX
message queues: `/tmp/emulator/.emulator_fifo` (commands), `.emualtor_syn` (replies,
spelt that way) and `.emulator_keymsg` (keys and pause). A command is an `emu_ctrl_t`:

| Offset | Field |
|---|---|
| +0 | `type` (the command number) |
| +4 | `sub_type` |
| +8 | `save_index` (a byte) |
| +12 | `msg` (a path or other data) |

`engine_cmd` posts it and waits for the engine's `sendEcho` reply. The engine's
`simcomm_dispatch` (`0x50802AF8`) switches on `type` through a 20-entry table at
`0x50805204`.

| Type | Sent by (`emulator.app`) | Engine side (`libemu.so`) |
|---|---|---|
| 0 | `emu_play`, `emu_load` (`sub_type` = load slot) | `emuOnPlay` / `emuOnSwitch`: install the core, load the ROM, start the loop |
| 1 | `emu_continue` | `emuOnContinue` |
| 2 | `emu_reset` | `emuOnReset`, `emuResetCurRom` |
| 4 | `emu_save` (`save_index`) | save state through `emu_core_control` |
| 5 | `emu_set_sound`, `open_emulator` | `emu_set_sound` |
| 6 | `emu_set_disp_mode`, `open_emulator` | `emu_set_disp_mode` |
| 7, 8, 13 | `update_emu_keyboad_cfg` | key map set-up ("Setup KeyboardMap"), return key, keyboard |
| 9 | `emu_exit` | stop the core and reply |
| 12 | `_get_progress_pic_buffer` | `emu_make_miniature`: save-slot thumbnail |
| 14 | `emu_setdrvmode` (`msg` = core path) | set which core file to load |
| 17 | `emu_get_secretkey` (`msg` = key file path) | `emu_load_secret_key` |
| 18 | `emu_changecd` | change disc (PlayStation) |
| 3, 11, 15, 16 | none found | a shared default case |
| 10, 19 | none found | reply only |

The command numbers on the app side are **Confirmed** from the constants stored into
`type` before each `engine_cmd` call. The engine-side names are **Confirmed** where the
case uses its own `__func__` string (types 0–2), and **Likely** for the rest.

**Pause** doesn't go through `engine_cmd`. **Confirmed:** `emu_pause` posts straight
to the key queue, and the game loop prints "ui_msg = pause".

## The core interface (syscall slot `0x08`)

**Confirmed:** every emulator core registers the same 3-function table in syscall slot
`0x08` when it loads. The names come from gnuboy's symbols in `libgb1.so` (table
`gbcapitbl`):

| Syscall | Name used here | gnuboy's name | Used by `libemu.so` for |
|---|---|---|---|
| `0x00080000` | `emu_core_loop` | `gbcCoreLoop` | run the emulation |
| `0x00080001` | `emu_core_enqueue_key` | `gbcEnqueueKey` | pass a key event |
| `0x00080002` | `emu_core_control` | `gbc_control` | everything else: load ROM, save/load state, sound, display, key file |

The media engines (`libmmm*.so`) register their own 3 functions in the same slot, so a
syscall number in slot `0x08` means different things in different modules.
`tools/label_listings.py` names them per module.

## `libemu.so`

**Confirmed:** stripped, but its `.pdr` section lists 113 function starts. Its log
calls pass their own `__func__` names, and its source paths name the files:
- `hw/input_device.c`: `input_init` (opens `/dev/key`), `key_buttons_read`, `input_shock`
  (rumble);
- `hw/output_device.c`: `output_init` (opens `/dev/fb`), `output_commit_buf`,
  `output_tvout_cfg`;
- `sys_dep/lib_api.c` and `sys_dep/mq_api.c`: `lib_load`, `adjust_task_priority`,
  `mq_post`, `msgqueue_create`;
- `simcomm_loop.c`: `sendEcho`, the game loop (`simcomm_game_loop`, `0x50801E40`) and
  the dispatcher;
- `simcomm_main.c`: `main`, which starts the emulator thread.

It also loads `/mnt/sdisk/oem.ko` for `get_oem_feature`. `.text` is about 58 KB, but
only about 19 KB is code (112 functions). The last 37 KB, from `0x5080501C`, is data:
the dispatch table, strings, and tables of 16-bit values whose purpose I haven't
checked. 28 functions are named in [`ff_fw_symbols.tsv`](ff_fw_symbols.tsv).

## Not done yet

- The exact return value `judge_gametype_byname` gives each extension (the mapping
  above is from the extensions and the core paths, not the numbers).
- Most of `simcomm_game_loop`'s 3,256 bytes: frame pacing, the "return to menu" key
  combination ("Use combRetKey 0x%x to return UI") and rumble.
- What `emu_core_control`'s command numbers are for each core. In gnuboy, `gbcapitbl` is
  followed by the values `0x64`, `0x73`, `0x131`, `0x0D`, `0x20`, `0x10D`…, which may be
  those codes.
