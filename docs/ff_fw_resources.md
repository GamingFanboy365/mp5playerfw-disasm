# `ff.fw`: UI layouts (`.sty`), strings (`.str`) and unused resources

The hidden-disk apps draw their screens from a theme folder, `s480272_style_1/`, with three
kinds of file per app (and one set for `commonui`):

| File | What it is | Decoder |
|---|---|---|
| `<app>.sty` (23 files) | layout: scenes and the pictures, strings and groups placed on them | [`tools/actions_sty.py`](../tools/actions_sty.py) |
| `<app>.res` (23 files) | pictures (format in [`ff_fw.md`](ff_fw.md#graphics)) | [`tools/actions_pic.py`](../tools/actions_pic.py) |
| `<app>_<lang>.str` (551 files) | translated strings | [`tools/actions_str.py`](../tools/actions_str.py) |

How the apps open these files is in [`ff_fw_apps_media.md`](ff_fw_apps_media.md#common-structure)
and [`ff_fw_apps_small.md`](ff_fw_apps_small.md). The library APIs (`style.so`, `applib.so`'s
`sty_*`, `gui.so`) are in [`ff_fw_syslibs.md`](ff_fw_syslibs.md).

Marks: **Confirmed** (read from code, data or DWARF), **Likely**, **Unknown**.

Both tools parse all 23 `.sty` files and 550 of the 551 `.str` files. The one failure is real:
`commonui_zh_TW.str` is 1,168 zero bytes (see [Odd](#unused-or-odd)).

## The `.sty` format

All values little-endian. Field names come from `style.so`'s DWARF (`style_head_t`, `scene_t`,
`resource_t`, `picregion_resource_t`, `picregion_frame_t`, `resgroup_resource_t`) and
`commonui.so`'s DWARF (`picture_resource_t`, `string_resource_t`). **Confirmed**, except where a
row says otherwise.

### Header and scene index

| Offset | Type | Field | Notes |
|---|---|---|---|
| 0 | u32 | `magic` | 0x18 in every file. `open_style_file` does not check it |
| 4 | u32 | `scene_sum` | number of scenes; `open_style_file` asserts it is not −1 |
| 8 | u16, u16 | (`reserve`) | design width and height: 800×480, except `calibrat.sty` (480×272). Meaning **Likely** (not read by `style.so`) |
| 12 | u32 | (`reserve`) | 1 in every file. **Unknown** |
| 16 | 12 × n | scene index | `{u32 id, u32 file offset, u32 size}` per scene |

`open_style_file` reads the index into memory. `load_scene(style, id)` searches it for `id`,
then reads the whole scene (`size` bytes) into one `malloc` block; `free_scene` frees it.

### Scene (`scene_t`, 41 bytes)

| Offset | Type | Field | Notes |
|---|---|---|---|
| 0 | s16 ×4 | `x`, `y`, `width`, `height` | 800×480 mostly; portrait scenes are 240×400, 272×400 or 480×800 |
| 8 | u32 | `background` | colour, `0x00RRGGBB` **Likely** (0xC8C8C8 or 0) |
| 12 | u8 | `visible` | |
| 13 | u8 | `opaque` | |
| 14 | u16 | `transparence` | 255 everywhere |
| 16 | u32 | `resource_sum` | number of children |
| 20 | u32 | `child_offset` | from the scene start; always 41 |
| 24 | u8 | `direction` | 0 or 1. Meaning **Unknown** |
| 25 | u8[16] | `keys` | usually 1…16. Meaning **Unknown** |

### Resource records

Every child starts with `resource_t` (9 bytes): `u8 type`, `u32 id`, `u32 offset`. The third
field is the distance to the next sibling, and 0 for the last child of a list. `get_scene_child`
and `get_resgroup_child` walk the list with it and return the **first** child whose `id`
matches. No parent in the shipped files has two children with the same id. **Confirmed**.

| Type | Struct | Size | Fields after the 9-byte header (offset: field) |
|---|---|---|---|
| 1 | `picregion_resource_t` | 24 + 2 × frames | 9: s16 `x`, `y`, `width`, `height`; 17: u8 `visible`; 18: u16 `frames`; 20: u32 `pic_offset` (from the record start) to `frames` × u16 picture ids |
| 2 | `string_resource_t` | 37 | 9: s16 `x`, `y`, `width`, `height`; 17: u32 `foreground`; 21: u32 `background`; 25: u8 `visible`, `text_align`, `mode`, `font_height`; 29: u16 `str_id`; 31: u8 `scroll`; 32: s8 `direction`; 33: u16 `space`; 35: u16 `pixel` |
| 3 | `resgroup_resource_t` | 37 + children | 9: s16 `absolute_x`, `absolute_y`, `x`, `y`, `width`, `height`; 21: u32 `background`; 25: u8 `visible`, `opaque`; 27: u16 `transparence`; 29: u32 `resource_sum`; 33: u32 `child_offset` (from the record start, always 37) |
| 4 | `picture_resource_t` | 20 | 9: s16 `x`, `y`, `width`, `height`; 17: u8 `visible`; 18: u16 `pic_id` |

There are no other types. Resource groups nest: records sit up to three levels below the scene (two levels of
groups, in `commonui.sty`). `get_picregion_frame(region, n, out)` fills a `picregion_frame_t`
`{u32 id, u16 frame, s16 x, y, w, h, u16 pic_id}` from the region's box and the n-th id of its
list. The record meanings of `text_align`, `mode`, `scroll`, `space` and `pixel` are
**Unknown** (common values: align 0x0C or 0x0E, mode 2, space 100, pixel 1).

Totals over the 23 files: 44 scenes, 939 pictures, 873 strings, 191 groups, 132 picture regions.

### Picture and string ids

`pic_id` and `str_id` are 1-based entry numbers in `<app>.res` and `<app>_<lang>.str`. Ids
above 10000 mean the common files (`commonui.res`, `commonui_<lang>.str`): `gui.so` checks
`id < 10001` and otherwise subtracts 10000 and uses the common file (five places in `gui.so`,
for pictures and strings). **Confirmed**. Only `commonui.sty` uses ids above 10000.

Every picture id 1…n of every `.res` file, and every string id 1…n of every `.str` file, is
used by at least one `.sty` record. **Confirmed** (checked by `actions_sty.py --unused`). So
"unused" has to be decided one level up, from which records the code looks up (below).

## The hash function

Scenes and resources are named by a 32-bit hash of an upper-case name. It is **FNV-1 with
offset basis 0** (the old "FNV-0" variant): `h = 0; for each byte c: h = (h × 16777619) mod 2³² XOR c` [1].

- `style.so` never computes it. It only compares the 32-bit ids. The hash is made by the PC
  layout tool when the `.sty` and the apps' header files are built. **Likely**.
- How it was found: ids that differ only in the last name character differ by an XOR of the
  characters (for example `0x17063c8d`, `…8e`, `…8f`, `…88`), which means the last step is
  `XOR c`. Solving `y XOR c = x × P` over all pairs of ids in all files gives P = 16777619 as
  the clear winner (105 pairs; the next value 20). With P fixed, offset basis 0 matches.
- Check: 369 identifiers found in the hidden-disk binaries hash to ids in the `.sty` files, for
  example `PIC_BG` = `0xd34492b2`, `LIST_SCENE` = `0x71b10731`, `HEADBAR_RESGROUP`,
  `MSGBOX_RESGROUP`, `REG_BATTERY`, `STR_TITLE`. Most come from DWARF member names
  (`pic_bg`, `str_title`, `headbar_resgroup`): the programmers named the pointer after the
  resource. A few appear in upper case (`REG_ADVANCED`, `CAMERA_DSC_SCENE`). About 72,000
  candidates were tried, so a chance match would be expected about 0.03 times. **Confirmed**.
- Names are `PIC_*`, `STR_*`, `REG_*`/`PICREG_*`/`PICREGION_*` (picture regions and groups),
  `*_RESGROUP` and `*_SCENE`.

`actions_sty.py --hash NAME` prints a hash. `--scan BIN` resolves names from identifiers found
in a binary. `--names FILE` takes a list (lines `NAME` or `hash<TAB>name<TAB>source`).

A token search added about 640 more names (from DWARF member names, identifiers and the English
strings, joined as `PREFIX_TOKEN[_TOKEN][digit]`). Run against shifted target sets, the same
search gives about 60 chance matches. So about 6 % of those guessed names are wrong. In all,
1,010 of the 1,490 distinct ids had a name after that search; dumps mark guessed names with `?`.

### Exhaustive search of short names

`tools/sty_hash_search.py` then tried **every** name whose unknown part is 1–7 characters long
(A–Z, 0–9, `_`), for each record type's naming patterns (`PIC_…`, `STR_…`, `REG_…`, `PICREG_…`,
`PICREGION_…`, `…_RESGROUP`, `…_SCENE`). That's about 95 billion strings per pattern. Because each
FNV-0 step can be undone, it runs as a meet-in-the-middle search (4 characters forwards from the
prefix, the rest backwards from the target) and takes about 5 seconds.

Test: with `PIC_BG` removed from the known names, the search finds it again as the only candidate.

What the hits mean depends on length, because a 32-bit hash has only 2³² values:
- **Up to 5 characters:** chance hits are rare, about 0.016 per target and pattern. Expected by
  chance across all 480 unnamed ids: about 11. Found: 46. The 5 unreadable ones (`52YG6_SCENE`,
  `R1RS3_RESGROUP`, `PICREGION_OZCU3`, `REG_I3OUS`, `REG_MII6`) were rejected as chance; the other
  41 are readable and fit their layout, so they were accepted as **Likely**.
- **6–7 characters:** every target gets about 22 chance hits, so a hit alone means nothing. The
  only accepted ones are `SRS_EQ1_RESGROUP` to `SRS_EQ7_RESGROUP` in `music.sty`: seven ids
  matching one series independently (the `_RESGROUP` suffix mixes each digit through 9 more steps),
  which chance would not produce. **Likely**.
- **8 characters** (`--max 8`, 85 seconds, run once to check): every one of the 432 still-unnamed
  ids got between 742 and 3,363 matches (median 827, against about 820 expected by chance), 485,209
  in all. 257 of them are made only of vocabulary words plus digits, against about 270 expected by
  chance (for example `PIC_XFN50376`, `REG_PXP_N_T7`, `PIC_TIT960_A`). A stricter test, middles
  made only of words from names confirmed in the binaries and no digits, would expect about 0.004
  chance hits; it found none. **No names accepted.** The run doesn't rule anything out: the real
  name is probably among the ~827 matches for its id, but nothing tells which one.

| Layout | Names found |
|---|---|
| `emulator.sty` | PlayStation buttons `PIC_CIR`/`PIC_CIRH`, `PIC_CRO`/`PIC_CROH`, `PIC_SQH`, `PIC_TRIH`, `PIC_L1H`, `PIC_L2H`, `PIC_R1H`, `PIC_R2H`, `PIC_R3H`; right stick `PIC_RUP`/`PIC_RUPH`, `PIC_RDOWN`/`PIC_RDOWH`, `PIC_RLEFT`, `PIC_RRIGH`; d-pad `PIC_UPH`, `PIC_DOWNH`, `PIC_LEFTH`, `PIC_RIGH`; `PIC_HOMEH`, `PIC_SELH`, `PIC_STARH`, `PIC_MUTI`/`PIC_MUTIH`, `PIC_NA`/`PIC_NAH` (the trailing `H` is the highlighted version) |
| `browser.sty` | highlighted file-type icons `PIC_FILEH`, `PIC_FOLDH`, `PIC_GAMEH`, `PIC_TXTH`, `PIC_FLAH` |
| `calculat.sty` | `PIC_MADD`, `PIC_MSUB` (M+ and M−) |
| `commonui.sty` | keyboard pictures `PIC_CKB_E`, `PIC_CKB_O`, `PIC_EKB_E`, `PIC_EKB_O`; region `PIC_AD_NO` |
| `ebook.sty` | region `REG_VOL` |
| `music.sty` | `SRS_EQ1_RESGROUP` … `SRS_EQ7_RESGROUP` |

Names that differ only in their last character (such as `PIC_CKB_E`/`PIC_CKB_O`) are not
independent evidence: if one matches, the other follows from the hash. Pairs that differ by an
added character (`PIC_CIR`/`PIC_CIRH`) are independent.

In all, **1,058 of the 1,490 ids** have a name. The remaining 432 have no short name in these
patterns; their names are longer and don't appear in the firmware, so they can't be told apart
from chance matches. The full list is [`ff_fw_sty_names.tsv`](ff_fw_sty_names.tsv)
(hash, name, source: `binary`, `guess` or `search`).

## How apps look up resources

**Confirmed** from the app and library code:

1. The app opens `commonui.sty` (path from `sys_get_common_theme_res_dir`) and `<app>.sty`
   (`sys_get_app_theme_res_dir`), then `load_scene(style, SCENE_HASH)`. The common scene is
   registered with `sty_set_common_scene`, the app scene with `sty_set_app_scene`.
2. Pictures: `sty_open_app_pic_res(<app>.res)` → `gui_open_ui_res`; `sty_open_common_pic_res`
   → `gui_set_common_ui_res`.
3. Strings: the app builds `"%s/%s_%s.str"` from `sys_get_app_string_res_dir()`, its name and
   `sys_get_cur_language_codes()`, then calls `sty_open_app_str_res` → `gui_open_string_res`.
   The common file is opened through `sty_open_common_str_res` → `gui_set_common_string_res`.
   The theme folder is `/mnt/diska/apps/<app>/<theme>` or `/mnt/diska/lib/commonui/<theme>`
   (`applib.so`, `sys_resource.c`), with the theme from `CUR_LCD_THEME` / `CUR_TV_THEME`
   (both `s480272_style_1` in `config.txt`).
4. Records are fetched by hash: `get_scene_child(scene, HASH)` and
   `get_resgroup_child(group, HASH)`, with the hash either as an instruction constant
   (`lui`/`ori`) or in a table in read-only data. Tables are used, for example, by
   `commonui`'s `load_key_table_resource` and `_load_str_res`, and by the launcher. The index
   versions (`get_scene_index_child`, `get_resgroup_index_child`) are never called outside
   `style.so`.
5. Drawing takes the ids from the records: `sty_draw_picture_res`, `sty_draw_picregion_res`,
   `sty_draw_string_res(_ext)`, or `pic_id` / `str_id` read from a record and passed to
   `sty_create_bitmap`, `sty_draw_picture_id`, `sty_get_string` (→ `gui_get_string_by_id`).
   Across all 264 call sites of the functions that take a numeric picture or string id, none
   passes a constant: the id always comes from a record, a table or a variable.

### Reading a string (`gui.so`)

For id `n` (after the 10000 split), `gui.so` reads the 16-byte header, seeks to `n × 16`, reads
the entry, requires type 2 or 3 and a length that fits its buffer, then reads `length` bytes.
On a failed check it prints an error and returns an empty string. **Confirmed**.

## The `.str` format

The same `RES` container as `.res`:

| Offset | Type | Field | Notes |
|---|---|---|---|
| 0 | char[3] | magic | `RES` |
| 3 | u8 | version | 0x19 |
| 4 | u16 | count | number of strings |
| 6 | u16 | flags | 0xC000 in every file. **Unknown** |
| 8 | u8 | — | 0 |
| 9 | u8 | encoding | 2 in every file. `gui.so` maps it to an encoding code (0→0, 1→2, other→1). The text is UTF-8. Meaning of the codes **Likely** |
| 10 | 6 bytes | — | 0 |
| 16 | 16 × count | entries | `{u32 offset, u16 length, u8 type, char name[9]}`; type 3 (string) in all 17,478 entries; names `STR1`…`STRn` |

Each string is NUL-terminated, and `length` includes the NUL. Entry `i` (0-based) is string id
`i + 1`. Several strings use `\t` (shown as `\t` by the tool) where the UI wraps the line.
**Confirmed**.

String counts per app (the same in every language): browser 31, calculat 3, calendar 4,
camera 64, commonui 38, dict 2, ebook 38, emulator 46, flash 18, launcher 30, music 92,
photo 49, pl_gener 2, radio 36, recorder 25, setting 68, usb 5, VIDEO 49, watch 4.
`anim_on`, `anim_off`, `calibrat` and `tvoffset` have no `.str` files. That makes 604 strings
per language. (An earlier note in [`ff_fw_apps_media.md`](ff_fw_apps_media.md#resource-files)
says 31 `.str` files per app; there are 29.)

### Languages

The file suffix is the language code. 29 codes ship for every app, matching `LANG_CODES_ALL` in
`config.txt` and the names in `apps/launcher/lang.desktop`. The default is `LANG_CODES = "en_GB"`.
`applib.so` has a larger table of about 125 locale codes (`sys_get_language_id`). **Confirmed**.

| Code | Language | Note |
|---|---|---|
| `zh_CN`, `zh_TW` | Chinese (Simplified, Traditional) | `commonui_zh_TW.str` is blank |
| `en_GB`, `fr_FR`, `it_IT`, `nl_NL`, `pt_PT`, `sv_SE`, `cs_CZ`, `da_DK`, `pl_PL`, `ru_RU`, `tr_TR`, `he_IL`, `th_TH`, `hu_HU`, `ro_RO`, `id_ID`, `ms_MY`, `no_NO`, `ja_JP` | as the code says | |
| `ar` | Arabic | no region part |
| `de_GE` | German | region GE is Georgia [3] |
| `el_EG` | Greek | region EG is Egypt [3] |
| `es_PE` | Spanish | region Peru |
| `ko_KP` | Korean | region KP is North Korea [3] |
| `hi_HI` | Hindi | HI is not a country code |
| `vi_VI` | Vietnamese | region VI is the US Virgin Islands [3]. Its `lang.desktop` name is a Vietnamese phrase for "simplified Chinese characters", not "Vietnamese" |
| `se_FI` | Finnish | named "Suomi" (Finnish), but `se` is Northern Sami; Finnish is `fi` [2] |

The odd region codes only matter as file names; `applib.so`'s table uses the same strings.
About 35–120 strings per language are the same as the English text (120 in `id_ID`, 93 in
`ms_MY`), which is normal for short labels and names.

## Unused pictures and strings

### Method

1. Decode every record of every `.sty` with its picture and string ids.
2. For each `.sty`, collect every 32-bit constant the code that uses it can load: `lui` +
   `ori`/`addiu` pairs up to 256 instructions apart, and every aligned word of the loaded
   sections (read-only data sits inside `.text` in these files). The code searched is
   `<app>.app` + `commonui.so` + `applib.so` for an app's `.sty` (`launcher.app` also gets
   `desktop.so`), and every hidden-disk app and library for `commonui.sty`.
3. A record is **looked up** if its hash is among those constants and its scene and all parent
   groups are looked up too.
4. A picture or string is **unused** if every record that uses it is not looked up.

`actions_sty.py --refs <ELF> … --unused <sty>` does steps 2–4 and marks each record `[L]`,
`[-]` (hash not in the code) or `[p]` (hash in the code, parent not looked up).

Limits:
- Over-approximation is on the safe side: a hash constant counts even if its code is dead.
  So "used" means "can be looked up", not "is shown". Strings of hidden menu items (Settings
  items with `*_visible = 0`, e-book TTS) count as used. See [Hidden features](#strings-that-reveal-hidden-features).
- Names are shared: `PIC_BG` has the same hash in every app, so the search is per `.sty`
  with that app's own code only.
- Every remaining unused record was checked by hand in the listings (both halves of the hash
  across all `disasm/ff_fw/**.S`). The only matches are other apps' own records with the same
  name.
- Code outside the hidden disk (`FWIM` modules) does not open `.sty` files. **Likely**.

Result: 2,179 records, of which 2,094 are looked up, 60 have a hash the code never uses, and 25
sit under a group or scene that is never looked up. That leaves **42 of 905 pictures** and
**22 of 604 strings** (per language) unused. All are listed in `unused_resources.tsv` (kept
outside the repository; one row per resource with the record names and evidence).
**Confirmed** for "no code looks them up".

### Unused pictures (42)

| File | Pictures | What they are |
|---|---|---|
| `commonui.res` | `PIC19`–`PIC26` | A 480-pixel-wide header bar (group **Likely** named `HEADBAR_YUV`, inside `HEADBAR_RESGROUP`): 480×38 background, a 6-frame 23×13 battery, a 50×29 return button. The small music/key-lock/card/USB icons it also uses are shared with the live `HEADBAR_DICT` bar. Another 480×272-era leftover |
| `commonui.res` | `PIC266`–`PIC274` | A game-list layout (group **Likely** `PICLIST_GAME`, in `MENUVIEW_RESGROUP`): 460×220 background, selected/unselected 320×59 lines, icon frames, "son" arrows. The other list layouts (video, picture, e-book, music, info) are used |
| `ebook.res` | `PIC6`, `PIC7` | 31×31 speaker on/off icons in the reading screen's bottom bar: the TTS indicator. Fits the unreachable TTS feature ([`ff_fw_apps_tools.md`](ff_fw_apps_tools.md)) |
| `emulator.res` | `PIC17`–`PIC20` | "L3" and "R3" button labels (normal and highlighted) on the controller-mapping diagram. L1 and L2 next to them are used. **Likely** meant for a PlayStation-style pad |
| `flash.res` | `PIC4`–`PIC20` | The Flash player's key-mapping screen: 17 52×24 buttons (prev, next, volume ±, play, arrows, space, enter, tab, "qtab", control, F1–F3). Fits "Flash app menus and settings dead" in [`ff_fw_unused.md`](ff_fw_unused.md) |
| `usb.res` | `PIC11`, `PIC12` | A 200×8 progress bar and its 2×6 fill, in a separate "upgrade" scene (`0x16e9c80d`) that `usb.app` never loads. The "Firmware Upgrade" text is drawn from the U-disk scene instead |

### Unused strings (22 per language)

| File | Ids | English text (short) | Notes |
|---|---|---|---|
| `camera_*.str` | 1 | "Activity" | camera option, next to Record Gain; motion detection is never called ([`ff_fw_unused.md`](ff_fw_unused.md)) |
| `commonui_*.str` | 9, 37 | "PC Camera", "U-disk" | message-box labels. The USB select box uses "Power & Data", "Charge", "Charge & Play" and "MTP Device" instead |
| `dict_*.str` | 1, 2 | "Dictionary", "NULL" | `dict.app` loads none of its own records; it is unreachable anyway |
| `emulator_*.str` | 36 | "Please shut off TVOUT!" | the emulator's copy; flash and camera use theirs |
| `flash_*.str` | 4, 6, 10, 13, 17, 18 | "Keyboard Mapping", "Setting", "Off", "On", "Reset Default Settings", "Save Changes" | the dead Flash settings and key-map screen |
| `music_*.str` | 10 | "Fade In/Out" | the engine stores the fade setting but nothing offers it |
| `music_*.str` | 33 | "Effect 3" | the display-mode list loads Spectrum, Lyric, Effect 1 and Effect 2 only |
| `music_*.str` | 66 | "Search" | label record never looked up |
| `music_*.str` | 75–81 | "SRS 3D", "Center", "Definition", "focus", "Limiter", "Speaker", "TruBass" | the SRS user-mode labels (a group never looked up). The SRS user EQ panel itself is loaded |

## Strings that reveal hidden features

All looked up by the code unless marked. Cross-checked with the app notes.

| App | Strings (English) | Matches / contradicts |
|---|---|---|
| commonui | "Time is up, confirm to record TV?" | an alarm for TV-in recording. Matches the missing `tvin.app` ([`ff_fw_unused.md`](ff_fw_unused.md)) |
| commonui | "MTP Device" (USB select box), "PC Camera" (unused) | MTP: `amtp.ko` missing. PC camera: `udc4uvc.ko` missing. Matches |
| commonui | "Please insert earphone as antenna" | FM radio, which no tile starts. Matches |
| setting | "Check System", "Self-checking…", "Clear DRM HDS", "DRM Time", "G-sensor Shake Support", "Calibrate", "Set H/V Screen", "Horizontal/Vertical Display", "Desktop Theme", "Blue 3D Style", "adjust screen offset", "Set User Name", "Sync media playlist", "MTP Device" | all are hidden Settings items listed in [`ff_fw_apps_tools.md`](ff_fw_apps_tools.md). Matches. Only one theme has a name ("Blue 3D Style"); two more theme records show "NULL" |
| music | "drm song's licence info full", "Authorization may be disabled", "Disable on clk rollback" | DRM, with `decrypt.so` missing. Matches |
| music | "Record List", "FM Recordings", "Line In Recordings", "Voice Recording File" | the records are looked up, but [`ff_fw_unused.md`](ff_fw_unused.md) says the Record List sub-menu is never built. No contradiction: a loaded label is not a shown one |
| music | "Effect 3", "Fade In/Out", SRS user labels | unused (above). **Contradiction:** [`ff_fw_apps_media.md`](ff_fw_apps_media.md) lists "effects 1–3" as display modes; the layout code only loads labels for effects 1 and 2. **Likely** only two effects are offered |
| music | "Search" | unused label, while [`ff_fw_apps_media.md`](ff_fw_apps_media.md) describes a search with the soft keyboard. Where its menu label comes from is **Unknown** |
| camera | "Face Detection", "Sticker Photo", "Activity", "Please plug-in USB cable" | face masks and motion detection are never called; "Activity" is not even looked up. Whether the other menu items show is **Unknown** |
| ebook | "TTS", "English", "Chinese", "Language" | the TTS menu (never visible). Its speaker icons are unused. Matches |
| emulator | "Controller 1/2", "Controler not connect", "change disk", "Game Guide", L3/R3 pictures (unused) | two-gamepad support (the key driver's two-pad path is never set up) and **Likely** disc swapping for disc-based cores. Matches [`ff_fw_drivers_io.md`](ff_fw_drivers_io.md) for the gamepads |
| video | "Flash Dir List" | Flash in `video.app` is a stub. Matches |
| usb | "Firmware Upgrade", "No disconnection!", "Battery disconnected" | the upgrade hand-off. Its own scene with a progress bar is never loaded |
| launcher | "3D_Arcade Game", "GBA" and 17 game titles | home-screen tiles whose ROMs are missing ([`ff_fw_launcher.md`](ff_fw_launcher.md)). Matches |

### Corrections to [`ff_fw_unused.md`](ff_fw_unused.md) "Other 480×272 pictures"

These are looked up by the code. They are not full-screen leftovers:

| Resource | What it is |
|---|---|
| `music.res` `PIC57`, `PIC78` | `PIC_BG` of the User EQ and SRS EQ panels (groups at 160,104 of size 480×272: a dialog centred on the 800×480 screen) |
| `calculat.res` `PIC1` | `PIC_BG` of the calculator's portrait scene (`0xc0ffeebc`, 240×400). **Likely** shown only in portrait screen mode, which Settings hides |
| `commonui.res` `PIC227` | `PIC_BG` of the "Searching…" loading box |

## Unused or odd

- **`commonui_zh_TW.str` is blank (Confirmed).** 1,168 zero bytes, no header. The size is
  right for 38 strings, so the file was probably zeroed or never written. `gui.so` does not
  check the header: every common string (dialogs, "Low power", "No disk!", "Please wait", the
  USB box) reads as entry type 0, fails the type check and comes back empty. In Traditional
  Chinese those texts would be blank. The app-specific `zh_TW` files are fine.
- **Placeholder text in the layouts (Confirmed).** The common list layouts use `commonui`
  strings 20–22 as sample texts: "39878.000000", "26.7M" and "Select EQ". The code replaces
  them at run time. "39878.000000" is a spreadsheet date serial (6 March 2009), left over from
  the string table export. Many apps also have a string "NULL" for text drawn at run time, and
  the calendar has "Friday".
- **`calibrat.sty`** is the only 480×272 layout (also in [`ff_fw_apps_small.md`](ff_fw_apps_small.md)).
  Its second scene `0x116bebe1` is empty.
- **Duplicate group name:** `commonui.sty`'s `HEADBAR_RESGROUP` contains a group with the same
  hash. That works because lookups stay inside one parent.
- **Typos kept in all builds:** "Controler not connect", "MTP apprat" (Swedish). Minor.

## Tool usage

```bash
# dump one layout with names found in the app binary
tools/actions_sty.py --scan apps/watch/watch.app apps/watch/s480272_style_1/watch.sty
# mark look-ups and list unused ids
tools/actions_sty.py --refs apps/watch/watch.app --refs lib/commonui/commonui.so \
    --refs lib/applib.so --unused apps/watch/s480272_style_1/watch.sty
# TSV of all records; parse check
tools/actions_sty.py --tsv records.tsv apps/*/s480272_style_1/*.sty
tools/actions_str.py --check apps/*/s480272_style_1/*.str lib/commonui/*/*.str
tools/actions_str.py --id 38 lib/commonui/s480272_style_1/commonui_*.str
```

## Not done yet

- Meaning of `direction` and `keys[16]` in scenes, and of `text_align`, `mode`, `scroll`,
  `space`, `pixel` in string records.
- About 480 of the 1,490 hashes have no name. About 6 % of the guessed names are wrong. The
  name list is not in the repository.
- "Used" means "looked up". Strings for hidden menu items are not counted as unused. Following
  each looked-up record to whether it can be drawn would need per-app control-flow work.
- The `.res` header fields (same layout as `.str`) and the picture types other than 7 and 8.

## Sources

1. Landon Curt Noll, "FNV Hash", <http://www.isthe.com/chongo/tech/comp/fnv/index.html>: FNV-1
   step `hash × FNV_prime XOR octet`, 32-bit prime 16777619, FNV-0 has offset basis 0.
2. Library of Congress, ISO 639-2 code list, <https://www.loc.gov/standards/iso639-2/php/code_list.php>:
   `se` Northern Sami, `fi` Finnish, `hi` Hindi, `vi` Vietnamese, `el` Greek, `ko` Korean.
3. CIA World Factbook, "Country Data Codes", <https://www.cia.gov/the-world-factbook/references/country-data-codes>:
   GE Georgia, EG Egypt, KP North Korea, VI US Virgin Islands.
