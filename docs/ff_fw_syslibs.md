# System libraries

This page covers the shared libraries that the apps are built on: the GUI, the file
and settings layers, the media library database, the language and font helpers, the
camera encoders, the OEM check library and the app framework on the hidden disk.

Calls between modules use the syscall stubs and the module table described in
[`ff_fw.md`](ff_fw.md#syscall-dispatch). "Used by" below means "has a syscall stub for
it" (from the labelled listings) or "names the library in a string" (`dlopen`).

Symbol rows for the stripped modules are in the scratch file `sym_syslibs.tsv`
(340 rows: sqlite 95, libc_fs 74, gui 63, playlist 50, mnavi 18, apconfig 9,
mlang 8, oem 8, font2 7, libminfo 2, and 2 each for ie_jpg, ve_xvid and ave_avi).
The four hidden-disk libraries keep their own symbol tables and DWARF, so they get
no rows.

## Overview

| Module | Load address | Syscall MOD | API entries | What it is |
|---|---|---|---|---|
| `libc_fs.so` | `0x40400000` | `0x06` | 73 | POSIX file and stdio layer over the kernel `sys_*` calls |
| `gui.so` | `0x40C00000` | `0x03` | 146 | Window manager, drawing contexts, fonts and resources (µC/GUI-style) |
| `apconfig.so` | `0x41400000` | `0x11` | 8 | Settings store (`get_config`/`set_config`) |
| `mnavi.so` | `0x41C00000` | `0x0a` | 17 | File selector (`fsel_*`): directory listing, filters, sorting |
| `mlang.so` | `0x42000000` | `0x0c` | 7 | Code-page conversion (Unicode, UTF-8, multibyte) |
| `sqlite.so` | `0x42400000` | `0x09` | 88 | SQLite 3.5.9 with an Actions file layer |
| `playlist.so` | `0x42800000` | `0x0b` | 49 | Media library and play lists in SQLite (`plist_*`) |
| `font2.so` | `0x44000000` | (dlsym) | 7 | Bitmap fonts (`bitmap_*`) |
| `oem.so` | `0x45800000` | (dlsym) | 1 | OEM feature check through `oem.ko` |
| `libminfo.so` | `0x51000000` | (dlsym) | 2 | Media format detection and file info |
| `ave_avi.so` | `0x52C00000` | (plugin) | 1 | AVI muxer for the recorder/camera |
| `ve_xvid.so` | `0x54400000` | (plugin) | 1 | MPEG-4 (XviD) video encoder |
| `ie_jpg.so` | `0x55000000` | (plugin) | 1 | JPEG encoder |
| `libemub1-3.so` | `0x51800000`… | none | 0 | 4 MB memory placeholders |
| `style.so` (hidden disk) | `0x47000000` | `0x0d` | 10 | Loader for `.sty` scene files |
| `applib.so` (hidden disk) | `0x47400000` | `0x12` | 196 | App framework: message loop, timers, canvases, system settings |
| `commonui.so` (hidden disk) | `0x47800000` | `0x13` | 147 | Common widgets: menus, dialogs, headbar, soft keyboard |
| `fusion.so` (hidden disk) | `0x48000000` | `0x17` | 7 | Screen transition effects |

All of these were read from the ELF headers, the `api_install` calls and the API
tables. **Confirmed**.

**New finding (Confirmed):** the four hidden-disk libraries also register syscall
modules with `api_install`, like the firmware ones. `style.so` uses slot 12 (MOD
`0x0d`), `applib.so` slot 17 (MOD `0x12`), `commonui.so` slot 18 (MOD `0x13`) and
`fusion.so` slot 22 (MOD `0x17`). The table in [`ff_fw.md`](ff_fw.md#syscall-dispatch)
listed these MODs as having unknown callers. Their tables are the local symbols
`style_apitbl`, `applib_apitbl`, `commonui_apitbl` and `fusion_apitbl`. Each table
entry points at a named function, so every number in these four modules now has an
authoritative name (see [Names from the hidden-disk API tables](#names-from-the-hidden-disk-api-tables)).

How each module was read:
- API tables: read from the address passed to `api_install`. The end of a table was
  found where the words stop pointing at code. (`playlist.so`'s table is followed by
  pointers into its string area, and `sqlite.so`'s by strings.)
- Names: existing names in [`ff_fw_syscall_names.tsv`](ff_fw_syscall_names.tsv) were
  checked against the code, and the unnamed entries were identified by reading them.

## `libc_fs.so`: file and stdio layer (MOD `0x06`)

**Purpose (Confirmed).** It turns POSIX and stdio calls into the kernel's `sys_*`
calls (MOD 1, `0x00010044`–`0x00010063`) and sets `errno` through
`libc_sys_api_24`. `init.exe` loads it first (see [`ff_fw_init.md`](ff_fw_init.md)),
and almost every program and plugin has stubs for it.

**API (73 entries).** The order is a fixed list:

| Slots | Functions |
|---|---|
| 0–19 | `open close read write lseek fcntl creat remove rename chdir fchdir fsync truncate ftruncate getcwd mkdir rmdir fstat stat utime` |
| 20–41 | `fopen fclose fdopen feof fflush fread fwrite fgetc fputc fputs fgets fileno fseek freopen ftell rewind setbuf ferror clearerr fgetpos` (40: see below) `geterror` |
| 42–51 | `opendir readdir prevdir seekdir telldir rewinddir closedir lastdir reset2parentdir statfs` |
| 52–62 | `clearerr_unlocked feof_unlocked ferror_unlocked fflush_unlocked fgetc_unlocked fgets_unlocked fileno_unlocked fputc_unlocked fputs_unlocked fread_unlocked fwrite_unlocked` (alphabetical, as in glibc) |
| 63–68 | `ioctl`, two empty functions (**Likely** `flockfile`/`funlockfile`), `__fsetlocking`, `mmap`, `munmap` |
| 69–70 | two debug print helpers (**Likely**) |
| 71–72 | `fseek64`, `ftell64` |

- **Confirmed** for each one that was read: the locked stdio calls are a single `j`
  to the matching `_unlocked` body. `creat` is `sys_open` with flags `0xe01`, and
  `__fsetlocking` takes `type < 3` and returns 1 or 2.
- Slot 40 calls `fseek(fp, n, SEEK_CUR)` and returns 0 or -1. It isn't a standard
  function; it is named `fseek_cur` (an invented name). **Likely**.
- Slots 71/72 take and return 64-bit offsets. This confirms the guess in
  [`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md) that the media engines'
  `0x00060047`/`0x00060048` are a 64-bit seek and tell. **Confirmed**.
- The directory calls `prevdir`, `lastdir` and `reset2parentdir` (and the kernel calls
  under them) are Actions extensions. `mnavi.so` uses them to walk a directory tree
  backwards and forwards. **Confirmed**.
- `fdopen` allocates a 96-byte `FILE`, a 4 KB buffer and a mutex. The `FILE` flag
  bits include `0x10` (EOF) and `0x20` (error). **Confirmed**.

## `gui.so`: GUI core (MOD `0x03`)

**Purpose (Confirmed).** The window manager, drawing contexts, text, fonts, picture
resources and screen layers. Every GUI app links it through `applib.so`, and its
source paths are under `usermodule/gui/`:

| Part | Source files |
|---|---|
| core | `core/GUIAlloc.c`, `GUILangConfig.c`, `GUI_GetTextPixBuf.c`, `GUI_OnKey.c`, `GUI_RevertString.c`, `gui_api.c` |
| fonts | `Font/FONT_GetGlyph.c`, `FONT_GlyphCache.c`, `FONT_Manage.c` |
| window manager | `WM/wm.c`, `WM_SetFocus.c` |
| layers | `layers/multi_plane.c` |
| resources | `res/GUI_DrawBitmapExt.c`, `RES_PicCache.c`, `RFile_Read.c` |
| key input | `msginput/msginput.c` |

**Origin (Likely).** The internal names (`GUI_ALLOC_Init`, `GUI_DispStringInRect`,
`WM_CreateWindowAsChild`, `WM_Init`, `WM_GetInvalidRect`) and the FIFO path
`/tmp/ucgui/.gui_key_fifo` match Micrium µC/GUI. That's the same product as SEGGER
emWin [3][4]. The exported API (`gui_wm_*`, `gui_dc_*`) is Actions' own wrapper layer
over it. No µC/GUI source was compared, so the share of µC/GUI code is **Unknown**.

**API groups.** The table has 146 entries and 59 have names. The names cluster like
this:

| Slots | Group |
|---|---|
| 0–63 | general: `gui_exec`, resources (`gui_open_ui_res`, `gui_open_string_res`, `gui_set_common_ui_res` …), language mode, bitmaps, fonts (`gui_create_font`, `gui_select_font_size`, `gui_config_font_glyph_cache`), layers (`gui_select_layer`), `gui_screen_update`/`gui_framebuffer_update` |
| 64–85 | window manager: `gui_wm_create_window`, `_delete_window`, `_set_focus`, `_move_window`, `_set_size`, `_send_key_message`, `_default_callback` |
| 86–125 | drawing context: `gui_dc_get`, `gui_dc_set_*` / `gui_dc_get_*` in matching order, string, picture and bitmap drawing, `gui_dc_clear(_rect)` |
| 126–145 | display mode, update region, and slot 128: an 8-command control switch that first runs the OEM check (below) |

- 85 slots have no stub in any other module, including 85 of the 87 unnamed ones.
  `libmmmfp.so` uses the unnamed `0x0003003d` and `0x0003007e`.
- The unnamed slots weren't named. Most are short wrappers that jump into the core.

**Resources and images (Confirmed).**
- Pictures come from `.res` files (format in [`ff_fw.md`](ff_fw.md#graphics)) and are
  inflated with a built-in zlib 1.2.3 ("inflate 1.2.3 Copyright 1995-2005 Mark Adler").
- There's a picture cache (`RES_PicCacheInit`, an MRU list `MruList_*`).
- Other drawing code: `DrawBit4BPP` for 4-bit bitmaps, `alphabend_rgba_*` for alpha
  blending, and string resources (`OpenStrRes`, `RES_GetStringByID`).
- The default files are `/mnt/sdisk/common.res` and `/mnt/sdisk/commonstr.res`.
- No JPEG, PNG, GIF or BMP decoder is inside. Those are the `id_*.so` plugins driven
  by `libmmmid.so`.

**Screen (Confirmed).** `/dev/fb`, with layers created and moved by `createLayer`,
`changeLayerRegion` and `destroyLayer` (`multi_plane.c`). State is shared between
processes in shared memory named `guishare`, `guicache` and `guiwmshare`, guarded by
the semaphores `guicachesem` and `wmlock`.

**Fonts (Confirmed).**
- TrueType rendering isn't in `gui.so`. It looks up `freetype_createfont`,
  `_setfontsize`, `_gettextbits`, `_cacheconfig`, `_memoryconfig` and
  `_enablememoryfont` in the kernel with `kernel_sym`. They're exported by `fft.ko`,
  which carries FreeType 2 (its strings: "Error 0x%x initializing FreeType 2",
  `usermodule/gui/Font/fft/ttfinterface/font_freetype.c`).
- Bitmap fonts come from `font2.so`, loaded with `dlopen` and `dlsym` of the seven
  `bitmap_*` functions.
- Which one is used depends on the `DEFAULT_FONT` setting. `config.txt` sets
  `DEFAULT_FONT = "attfv1.ttf"`, and its comment says to write `"FWQY"` for the bitmap
  font. `applib.so` checks for `FWQY`. The TTF is `/mnt/sdisk/attfv1.ttf` (11 MB, in
  `FWIM`).
- `fft.ko` also names `/mnt/sdisk/attfvc.ttf`, which isn't in the firmware (**Unknown**
  role).

**Languages (Confirmed).** `gui.so` loads `mlang.so` with `dlopen` and parses
`/mnt/sdisk/mullang.xml` itself (`GUILangConfig.c`) to choose code pages.

**OEM check (Confirmed).**
- Slot 128 (`0x40c0c330`) runs the check while a global flag is 0:
  1. insmods `/mnt/sdisk/oem.ko`;
  2. looks up `get_oem_feature`;
  3. builds a 128-byte request with feature number `0x1001`, encrypts it, and calls
     the function with the scheduler locked;
  4. decrypts the reply, `rmmod`s, and keeps bit 0 of the answer.
- The cipher has the same Blowfish-like layout as in `oem.so` (below).
- The same feature `0x1001` gates the Flash 8 player in `libmmmfp.so` and an audio
  effect in `libsound.so` (see [`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md)
  and [`ff_fw_audio_plugins.md`](ff_fw_audio_plugins.md)).
- What it gates in the GUI is **Unknown**.

## `apconfig.so`: settings (MOD `0x11`)

**Purpose (Confirmed).** The key/value settings store behind `get_config` and
`set_config`. 34 of the labelled listings have stubs for it.
- The working copy is `/mnt/diska/sys/config.bin` on the hidden disk. The factory copy
  is `/mnt/sdisk/config.bin`.
- It's cached in shared memory `/shm/apconfig` and guarded by the named semaphore
  `apconfig_bin_sem`.
- Lookup is a hash table (`hash_table.c`). The file layer is `config_file.c`.

| Slot | Name | Notes |
|---|---|---|
| 0 | `get_config` | special keys below |
| 1 | `set_config` | |
| 2 | `reset_config` | one key back to the factory value |
| 3 | `reset_all_config` | |
| 4 | `clear_hds` | reads 2 KB blocks and calls `ioctl` |
| 5 | **`check_config_bin`** (**Likely**) | opens `/mnt/diska/sys/config.bin` and runs a verify helper (`0x41402da0`); `init.exe` logs "check_config_bin error, reset all config" when it fails |
| 6 | `sync_config` | |
| 7 | `nandflash_update` | |

- **Special keys (Confirmed from strings and code):** `BOOT_LOGO` (written through
  `/dev/vram` `ioctl`), `AUTOUPG_FW_FLAG`, `AUTOUPG_FW_NAME`, `BACKLIGHT_BRIGHTNESS` and
  `DRM_TIME_OFF`.
- `get_fwinfo` and `set_fwinfo` are kernel symbols looked up with `kernel_sym`.
- The file `/mnt/disk0/temp.bin` is also named. Its use is **Unknown**.
- `config.bin` isn't in the firmware package. It's **Likely** built from
  `FW_CONFIG/config.txt` by the upgrade tool.

## `mlang.so`: code pages (MOD `0x0c`)

**Purpose (Confirmed).** Text conversion between Unicode (UTF-16), UTF-8 and the
current language's multibyte code page. Source files: `encode_convert.c`,
`parse_config.c` and `u16tou16cache.c`.

| Slot | Name | Source of name |
|---|---|---|
| 0 | `mlang_unicode_to_mbcs` | stub names; also `.dlsym` |
| 1 | `mlang_mbcs_to_unicode` | stub names; also `.dlsym` |
| 2 | `mlang_unicode_to_utf8` | stub names; also `.dlsym` |
| 3 | `mlang_utf8_to_unicode` | stub names; also `.dlsym` |
| 4 | `mlang_mbcs_to_utf8` | stub names |
| 5 | `mlang_get_locale_name` | `.dlsym` export at the same address (**Confirmed**) |
| 6 | `mlang_set_current_language` | `.dlsym` export at the same address (**Confirmed**) |

**Users.** `gui.so` loads it with `dlopen` and calls it through `dlsym`. The ebook,
dict, radio and video apps, `commonui.so` and `playlist.so` call the syscalls.

**Configuration (Confirmed).** `/mnt/sdisk/mullang.xml` (GB2312 encoded) has 30
`<LanguageDefinition>` entries. Each one gives a `locale`, a `codepage` and two table
files. All the files are in `FWIM`, and their layout was checked against known
characters:

| Table | Size | Layout | Check |
|---|---|---|---|
| `FTBL_<cp>.$$$` (Unicode → code page) | 128 KB | 65,536 little-endian u16, indexed by UTF-16 unit; double-byte results are stored lead byte first | `FTBL_GB`[U+4E2D] gives GBK `D6 D0` |
| `FTBL_C36/C50/C32/C49.$$$` (double-byte → Unicode) | 128 KB | indexed by `lead<<8 \| trail` | `FTBL_C36`[0xD6D0] = U+4E2D |
| `i2u<cp>.$$$` (single-byte → Unicode) | 512 B | 256 u16 | `i2u1252`[0x80] = U+20AC; `i2u1251`[0xC0] = U+0410; `i2u1256`[0xC7] = U+0627 |
| `12581u2i/12581i2u.$$$` (Vietnamese "12581") | 128 KB each | 65,536 u16 | |

Declared code pages: 936 (GBK; also the default `AA_DF` and `EN_GB`), 950, 932, 949,
1250–1256, 874 and 12581. The cp1257 tables are reached only through `PL_PL`'s file
names (below).

**Odd entries in `mullang.xml` (Confirmed by listing `FWIM`):**
- `AR` names `FTBL_56.$$$`, which doesn't exist. Unicode→cp1256 conversion for Arabic
  has no table.
- `TH` names `FTBL874.$$$`, but the file is `FTBL_874.$$$`.
- `DA_DK` says code page 1252 but names the cp1250 tables.
- `PL_PL` says 1250 but names the cp1257 (Baltic) tables.

What `mlang.so` does with a missing table is **Unknown**.

## `font2.so`: bitmap fonts (dlsym)

**Purpose (Confirmed).** A bitmap font driver for `gui.so` (`font_bitmap.c`). Its
seven `.dlsym` exports are `bitmap_createfont`, `bitmap_getcharsize`,
`bitmap_gettextbits`, `bitmap_destroyfont`, `bitmap_setfontface`,
`bitmap_setfontsize` and `bitmap_setfontattr`.
- It reads fonts named `/mnt/sdisk/%d.BIN` (one file per size).
- It also has "custom font" buffers (`read_sCustom_font`).
- It has a fallback for characters outside the font's code range ("Cannot Find the
  Character or a Subsititue").

**Likely unused here.** No `<n>.BIN` font file ships in `FWIM`, and the configured
default font is the TTF. The only `.BIN` font in the firmware is the boot-time
`FWIM_N/TEST16.BIN`, which is loaded by `welcome.bin`, not by this library.

## `oem.so`: OEM feature check (dlsym)

**Purpose (Confirmed).** One export, `oem_so(int *out)` (`0x45800020`):
1. It builds the string `/mnt/sdisk/oem.ko` byte by byte on the stack (a buffer filled
   with `'P'`, then a constant added to each byte), so the path doesn't appear in the
   file. Then it `insmod`s the module.
2. It looks up `get_oem_feature` with `kernel_sym`. A missing symbol gives -12.
3. It fills a 128-byte request: a 32-byte challenge, feature number `0x702` at +64,
   and the rest. It encrypts bytes 32–127 under a key made from bytes 0–31, then wipes
   the cipher state.
4. With the scheduler locked (`OSSchedLock`), it calls `get_oem_feature(request)`.
5. It decrypts the reply and checks that bytes 32–63 decrypt back to the 32-byte
   challenge (-2 if not). Then it `rmmod`s the module and stores the 32-bit answer
   from +68 in `*out`.

Error codes -10 to -15 mark each failed step.

**Cipher (Likely Blowfish-like).**
- The cipher state is the whole `.bss`: `0x1048` bytes = an 18-word P-array plus four
  256-word S-boxes.
- The round function looks up four S-box bytes and combines them as `((S0 + S1) ^ S2) + S3`.
- That's the Blowfish structure: 64-bit blocks, a P-array and four S-boxes [5].
- But the S-boxes are filled by arithmetic from the constant `0x87234512`. The
  standard π-digit tables (`0x243F6A88` …) aren't in `oem.so`, `gui.so` or `oem.ko`.
  So it isn't standard Blowfish.

**Odd (Confirmed from the code).** The module name passed to `rmmod` is built the same
way. Byte 18 is never set and keeps the fill value `` ` ``, so the name comes out as
`` oe`m.ko ``, not `oem.ko`. Whether `rmmod` still finds the module is **Unknown**.

**Unused (Likely).** No other module in the firmware or on the hidden disk names
`oem.so` or `oem_so` in plain text. `gui.so`, `libsound.so`, `libmmmfp.so`, `libemu.so`
and the emulator cores do the `oem.ko` check themselves. Feature `0x702` appears only
here.

## `sqlite.so`: SQLite (MOD `0x09`)

**Version (Confirmed): SQLite 3.5.9.**
- The library holds the version string `3.5.9`.
- Its source path is `usermodule/sqlite/sqlite-source-3_5_9/os_ucos2.c`.
- sqlite.org lists 3.5.9 as released on 2008-05-14 [1].
- The official 3.5.9 amalgamation (downloaded from sqlite.org for this check; nothing
  from it is in the repository) defines `SQLITE_VERSION "3.5.9"` and
  `SQLITE_VERSION_NUMBER 3005009`. It has no `SQLITE_SOURCE_ID` macro (that came in
  later releases), so this build has no source id to compare.

**Build details (Confirmed).**
- The OS layer is a custom VFS named `ucos2` (`ucosFsRead`, `ucosFsWrite`), written on
  `libc_fs.so`.
- Temporary files are named `%s/etilqs_…`. The directory is the global
  `sqlite3_temp_directory` (`0x4245c1b4`). When that is NULL the code uses
  `/mnt/remotedisk/`, the debug link's remote disk (see
  [`ff_fw_boot.md`](ff_fw_boot.md)), which is **Likely** absent on a normal boot. A
  temp database therefore only works after an app sets the directory (slot 81).
- `sqlite_int64` is **Likely** 32 bits wide in this build:
  - `sqlite3_bind_int` is a bare jump to `sqlite3_bind_int64`, with no
    sign-extension into a second register;
  - `sqlite3_last_insert_rowid` loads one word.
- **Built-in `PINYIN` collation:** `openDatabase` registers it next to `BINARY` and
  `NOCASE` (call at `0x42420528`; comparator `0x42448a88`). `playlist.so` sorts with
  `COLLATE pinyin`. This is an Actions addition. Standard SQLite has no such collation.
- VDBE opcode names are compiled in (an EXPLAIN-capable build).

**API table (88 entries, `0x42449264`).**
- Actions picked a subset and grouped it:
  - 0–7: open, close, exec, prepare, malloc, realloc, free, mprintf;
  - 8–21: bind, step, finalize, reset;
  - 22–29: collation and memory;
  - 30–56: errors, columns, values;
  - 57–64: results;
  - 65–87: hooks, blob, memory stats and others.
- `bind_double`, `bind_int64` and `total_changes` exist in the code but aren't
  exported. That fits a build without floating point or 64-bit integers.
- All 88 entries now have names except slot 80, a function that just returns 0.
- Each name was set by reading the code against SQLite 3.5.9 (struct offsets,
  constants such as the Vdbe magic numbers `0xbdf20da3`/`0x519c2973`, and the call
  pattern). The evidence is in each row's source column. Six slot names are
  **Likely**; the rest are **Confirmed**.
- Slot 81, `sqlite_set_temp_directory` (an invented name), is an Actions addition. It
  accepts only a path starting with `/`. `playlist.so`'s `plist_set_rootdir` calls it
  after a write test: it creates `<root>/tteess.abde`, then deletes it.

**Users (Confirmed).** Only `playlist.so` and `usb.app` (MTP) call it. The music,
video, photo, ebook, emulator, radio, `m_engine` and `pl_gener` apps name `sqlite.so`,
**likely** because they load it before `playlist.so`.

### Databases and tables

There's one database file: **`/mnt/diska/actplaylist.db`**, on the hidden disk. Both
`playlist.so` and `usb.app` name it. **Confirmed**.

| Table | Created by | Contents |
|---|---|---|
| `sys_plistinfo` | `playlist.so` | List registry: `id`, `listname varchar(20)`, `listtype` (bit mask, below), `ismtplist`, `mtplistid`, `chkflag` (1 = needs rebuild), `nIdxField` |
| `mtpObjectTable` | `playlist.so` and `usb.app` | **The media library**: one row per file or folder. About 70 columns, see below |
| `mtpObjectReferenceTable` | both | MTP play-list membership: `id0` (list) → `seq` → `id1` (object) |
| one table per list | `playlist.so` (`create table %s(…)`) | the columns asked for, chosen from the field list below |
| `tbMediaLib_ext` | `playlist.so` | temporary copy while rebuilding, then `ALTER TABLE … RENAME TO mtpObjectTable` |
| `mtpObjectTable_Card`, `mtpObjectReferenceTable_Card` | `usb.app` | the same tables for the memory card |
| `mtpStorageTable`, `mtpModifiedIdTable`, `mtpHeritageTreeTable`, `mtpDeletedObjectTable`, `mtpCandidateObjectTable`, `mtpObjectListTable` | `usb.app` | MTP bookkeeping (storage IDs, changes, tree, deletions) |

Main `mtpObjectTable` columns (from `playlist.so`'s `CREATE TABLE`):
- **Keys and paths:** `id` (autoincrement), `hashPath`, `hash2`, `format`, `parent`,
  `nModifyTime`, `modifyFlag`, `path`, `fileName`.
- **Album art and bookmarks:** `offset`, `len`, `time`, `timelen`, `markdata` (blob).
- **Tags:** `name`, `ratings`, `genre`, `artist`, `album` and `dateAuthored`, which
  default to `'unknown'`; `channels`.
- **Play counts:** `ptimes`, `totaltime`, `runtime`.
- **MTP object properties:** `persistentUID`, `sampleData`, `duration`, `track`,
  `useCount`, `albumArtist`, bit rates, codecs, `width`/`height`, `storageID`,
  `size`, `dateCreated`, `dateModified`, `keywords`, and others.
- **Spare:** `RESERVE1`, `RESERVE2`.

`usb.app` also registers the SQL functions `getPersistentUID()` and `getObjectSize()`
with `sqlite3_create_function`.

- **`listtype` bits (Confirmed, from the `plist_file_type_t` enum in `music.app`'s
  DWARF):** MUSIC 1, VIDEO 2, IMAGE 4, TXT 8, FLASH 16, GAME 32, PDF 64, and three
  reserved values. `playlist.so` counts and lists play lists with `listtype & N <> 0`.
- **Per-list columns.** The selectable fields follow the `plist_detail_mask_t` enum
  (rating, channel, title, artist, album, age, genre, track, full path, image info,
  mark, file name, ptimes, total time, run time). They map one to one onto the column
  strings in `playlist.so` (`[ratings] integer`, `[name] varchar(100)`,
  `[offset] integer,[len] integer` for the image …). **Confirmed**.
- **Indexes:** on `name`, `filename`, `path`, `track`, `genre`, `album` and `artist`,
  plus `idx_<table>_parent`. Sorting uses `COLLATE pinyin` or `COLLATE NOCASE`.
- `playlist.so` also runs `PRAGMA integrity_check` and `PRAGMA quick_check`.

## `playlist.so`: media library (MOD `0x0b`)

**Purpose (Confirmed).**
- It builds and queries the media library and play lists in the database above
  (`playlist.c`).
- It walks directories with `mnavi.so` (`fsel_*`, including the tree-walk slot 15) to
  generate the library (`plist_generate_medialib`, `plist_add_dir`,
  `plist_add_dirlist`).
- It reads tag data through `plist_get_ID3_by_name`, and syncs MTP lists
  (`plist_sync_mtp`).
- A semaphore (`sem_wait`/`sem_post`) serialises the calls.

**API (49 entries, `0x42819a14`).** 34 have names from stubs. The other 15 have no
caller in any module. They were given placeholder names `plist_api_NN`, with a short
description from their SQL in the symbol rows. Some examples:
- `0x0b000c` renames a list;
- `0x0b0025` creates the column indexes;
- `0x0b002d` returns a path by its pinyin-sorted position.

**Users.** The music (29 stubs), video, photo, emulator, `m_engine`, `pl_gener`,
ebook and usb apps.

## `mnavi.so`: file selector (MOD `0x0a`)

**Purpose (Confirmed).** The `fsel_*` file browser: open a selector on a directory,
set a filter (extension list), list files and directories, sort (`sorting.c`), change
directory, get full paths, and search (`fsel_set_query`).
- It works only on directory calls from `libc_fs.so`: `opendir`, `readdir`, `prevdir`,
  `rewinddir`, `lastdir` and `reset2parentdir`.
- Error codes are in the 27000 range (27001, 27004 and 27007 seen).
- It has no SQL and doesn't call `sqlite.so`. **Confirmed**.

**API (17 entries).**
- Slots 0–14 have names (`fsel_open` … `fsel_getfullpath`).
- Slot 15 (`0x000a000f`) walks the whole tree forward, down into subdirectories and
  back up with `reset2parentdir`. `playlist.so` uses it. **Likely** "next file in tree".
- Slot 16 is the backward version (`prevdir`, `lastdir`). Nothing uses it. Both names
  are invented.

**Sorting data (Likely).** About 42 KB of 16-bit values follow the API table
(`0x41c06b5c`–`0x41c110c0`), all below `0x5200`. That's the size of one entry per CJK
ideograph U+4E00–U+9FA5 (20,902 × 2 bytes). It's **Likely** a pinyin sort-rank table.

**Users.** `commonui.so` (`dirlist`), the photo, browser, video, `m_engine`, radio,
camera, music and ebook apps, and the launchers.

## `libminfo.so`: format detection (dlsym)

**Purpose (Confirmed).** Two exports:
- **`format_check`** (`format_check.c`) reads a file's header and returns a format name.
  The names it can return are `MPC mp4 swf APE MP3 SPX OGG wmv WMA AVI avi dat WAV DTS
  AAC ALAC mpg AMR AC3 FLAC RMA rm AA flv mkv AIFF`. It uses the magics `ID3`,
  `FWS`/`CWS`, `FORM`, `CDXA` and others.
- **`mmm_info_getfileinfo`** (`getinfo.c`) loads `ap<fmt>.so` or `avd_<fmt>.so` and
  calls their `get_plugin_info` to read duration and tags.

Its stream reader (`storageio.c`, `stream_input_io.c`) can decrypt through
`decrypt.so` (`decryptBuf`, which isn't shipped) and `/dev/flashu`. Only
`libmmmmp.so` loads it (see [`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md)).
This answers the open question in [`ff_fw_audio_plugins.md`](ff_fw_audio_plugins.md):
the detector can return `SPX`, `ALAC` and `AA`, but no `apSPX`, `apALAC` or `apAA`
parser ships.

## Camera encoders: `ie_jpg.so`, `ve_xvid.so`, `ave_avi.so`

The camera/recorder engine `libmmmcr.so` loads these by name
([`ff_fw_media_engines_b.md`](ff_fw_media_engines_b.md)). Each exports only
`get_plugin_info`, which returns a static record that starts with
`{type, name, entry function}`:

| Plugin | Type | Name | Record |
|---|---|---|---|
| `ie_jpg.so` | 8 | `jpg` | `0x5501ac58` |
| `ve_xvid.so` | 7 | `xvid` | `0x54411118` |
| `ave_avi.so` | 5 | `avi` | `0x52c06018` |

All three open `/dev/hantro`. What they use it for (memory or hardware help) is
**Unknown**.

### `ie_jpg.so`: JPEG encoder

**Origin: Actions' own code (Likely).**
- It carries the banner "Dept.Al Jpeg Encoder 2.00 / Actions Corporation Copyright
  (C) 2004-2008 / Actions Algorithm NOAH" (plus the string "Love doudou!").
- The source file is `Jpegenc.c`. It writes `JFIF` and `Exif` headers.
- No IJG libjpeg strings or messages are present.

### `ve_xvid.so`: MPEG-4 Part 2 encoder

**Origin: derived from xvidcore 1.1.x (Likely).**
- It holds the literal user-data string `XviD0046`. XviD writes
  `"XviD%04d"` with `XVID_BS_VERSION`, which is 46 in xvidcore 1.1.2 and 1.1.3 (41 in
  1.1.0, 50 in 1.2.1). That was checked in the official release archives [2].
- A reference build of xvidcore 1.1.3 for mipsel (kept in the scratchpad only) shares
  these constant tables byte for byte with `ve_xvid.so`:
  - `multipliers` (128 B, from `quant_h263.c`);
  - `max_level` (256 B, `mbcoding.c`);
  - `default_intra_matrix` (64 B);
  - `stuffing_codes` (32 B).
- The source file name is `xvid.c`, as in xvidcore.

At 70 KB it's much smaller than a full xvidcore encoder. So it is **Likely** a
cut-down port. How much of the motion search and DCT is XviD code is **Unknown**.

### `ave_avi.so`: AVI muxer

**Purpose (Confirmed).** It writes AVI files (`avimux.c`). The FourCCs are built as
immediate constants:
- structure: `RIFF`, `LIST`, `strl`, `strh`, `strf`, `movi`, `JUNK`;
- OpenDML (AVI 2.0, for files over 1 GB): `AVIX`, `indx`, `ix00`, `ix01`;
- streams: `00dc`, `00db`, `01wb`;
- codecs: `XVID`, `MJPG`.

So it writes OpenDML indexes. No `idx1` constant was found, so whether it also writes
the old AVI 1.0 index is **Unknown**. Audio other than PCM is refused: "not support
this audio type!,but support pcm default for test!". No upstream source was identified.

## `libemub1-3.so`

These are confirmed as described in [`ff_fw_emulators.md`](ff_fw_emulators.md#libemub1-3so-memory-placeholders):
- each has 280 bytes of `.text` (startup code only) and a `0x3f3800`-byte `.bss` at
  `0x51801018`, `0x51C01018` and `0x52001018`;
- there's no `.dlsym` and no API table.

The three files differ only in their addresses. **Confirmed**.

## The app framework on the hidden disk

All four libraries are built by GCC 3.4.4 (`mipssde-6.06.01`) and keep their symbols
and DWARF, so the details below come from the DWARF. **Confirmed**. Every GUI app loads
them, as do `config.app` and the launchers (order in
[`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md) and
[`ff_fw_launcher.md`](ff_fw_launcher.md)).

### `applib.so` (MOD `0x12`, 196 entries)

| Source file | Job |
|---|---|
| `msg_loop.c` | `applib_init`/`applib_quit`, `get_msg`, `dispatch_msg`, sync and async messages, broadcast, message filters, global message queues (`/shm/global_mq_manage`), foreground and background mode |
| `app_timer.c` | app timers and "inner" timers; `handle_timers` runs inside `get_msg` |
| `app_running_list.c` | shared list of running apps (`/shm/app_running_list`) |
| `canvas.c` | canvases (GUI layers): create, show, alpha, blending, focus |
| `style_dc.c` | `sty_*`: open the common and app picture/string resources, set scenes, draw strings, pictures and bitmaps, screen rotation and size |
| `sys_resource.c` | theme and language directories, media directories (`/MUSIC/`, `/VIDEO/`, `/SYSTEM/FONTS/` …), default font |
| `sys_settings.c` | screensaver, auto standby, timed shutdown, backlight, RTC, key tone, shortcut keys, displayer (LCD/TV/HDMI) setup |
| `sys_pm.c`, `sys_info.c` | clock domains (`/dev/pm`), hot-plug devices, main disk, power checks |
| `software_watchdog.c` | per-app soft watchdog (`check_soft_watchdogs`) |
| `desktop_parser.c` | parser for `.desktop` files (groups, keys, comments) |
| `bg_pic.c` | user background and boot logo pictures |
| `applib_config.c` | directory config in `/shm/applib_dir_cfg` |

**The message loop.**
- Each app has a POSIX message queue `/proc/<name>/mq`. Synchronous replies use
  `/proc/<name>/sync_sem_<n>` and `/proc/<name>/sync_shm`.
- `get_msg` reads the app's queue with `mq_receive`, runs `handle_timers` and sleeps
  between polls. It also takes key events from the GUI through `gui_exec`.
- All of this is **Confirmed** from the strings and the calls in `get_msg`. How the
  global queue of `msg_serv.app`'s foreground app is merged in wasn't traced (see "Not
  done yet").

**Unused entries.**
- Two table slots are NULL: `0x0012000e` and `0x0012008c`, **likely** removed functions.
- 38 functions have no stub in any other module, including the app-running-list
  maintenance, the inner-timer housekeeping, `canvas_set_alpha` and
  `sys_set_default_displayer`.

### `commonui.so` (MOD `0x13`, 147 entries)

Widgets, each with a logic file and a `_ui.c` drawing file:

| Widget | Notes |
|---|---|
| `adjust` | number, time and date adjusters |
| `dialog`, `dialog_modal`, `msgbox` | `msgbox` is the system message box queue: low power, USB, TV-in, camera and playlist-builder launch prompts |
| `dirlist` | file list on top of `mnavi.so` |
| `headbar` | status bar: battery, card, USB, key lock, time, title |
| `loadingbox`, `progress_box`, `volumebar`, `slider`, `slidebox` | |
| `menu`, `menuview` | |
| `softkeyboard` with `ime.c` | pinyin input: loads `/mnt/sdisk/pinyin.pyt` (pinyin tree) and `/mnt/sdisk/basic.hzt` (hanzi table), both in `FWIM` |
| `usb_select_box` | |

- The theme files are in `commonui/s480272_style_1/`: `commonui.res`, `commonui.sty`,
  and 29 `commonui_<lang>.str` string files.
- Unused: 27 entries have no stub elsewhere. These include all of `slidebox_*`, the
  `usb_select_box_*` entry points and `slider_switch_type_test`. The test name shows
  it's a leftover.

### `style.so` (MOD `0x0d`, 10 entries)

A loader for `.sty` scene files (`style.c`):
- `open_style_file` / `close_style_file`;
- `load_scene` / `free_scene`;
- `get_scene_child` and `get_scene_index_child`;
- `get_resgroup_child` and `get_resgroup_index_child`;
- `get_picregion_frame` and `get_style_api`.

The structures from the DWARF:

| Type | Fields |
|---|---|
| `style_head_t` (16 B) | `magic`, `scene_sum`, 8 reserved bytes |
| `scene_t` (41 B) | `x`, `y`, `width`, `height`, `background`, `visible`, `opaque`, `transparence`, `resource_sum`, `child_offset`, `direction`, `keys[]` |
| `resource_t` (9 B) | `type`, `id`, `offset` |
| `resgroup_resource_t` (37 B) | adds position, size, colours and its own children |
| `picregion_resource_t` (24 B) | `frames` and `pic_offset` |
| `picregion_frame_t` (16 B) | `id`, `frame`, x/y/w/h, `pic_id` |

The two `_index_child` lookups have no caller outside the library.

### `fusion.so` (MOD `0x17`, 7 entries)

Screen transition effects for app switches:
- the API: `fusion_set_effect`, `fusion_set_first_frame`, `fusion_set_last_frame`,
  `fusion_display`, `fusion_set_config`, `fusion_get_config`, `fusion_update_config`;
- the effects: `cube.c`, `fade.c`, `move.c` (move and pop-up with alpha),
  `plane.c` (check, cut, erase, louver, random line, fade), `reverse.c`,
  `rotation.c` and `waterwave.c`, plus `zoom.c`.

It reads the frame buffer through `/dev/fb` `ioctl` and treats the launcher
(`/mnt/diska/apps/launcher/launcher.app`) specially (`is_launcher_app`).

### Names from the hidden-disk API tables

These syscall numbers had no name in [`ff_fw_syscall_names.tsv`](ff_fw_syscall_names.tsv).
The exporter's own table names them. **Confirmed**. None of them has a caller in
another module.

- **MOD `0x0d`:** `0x000d0005` `get_scene_index_child`, `0x000d0007` `get_resgroup_index_child`.
- **MOD `0x12`:**
  - **app list:** `0x00120000` `app_running_list_init`, `01` `app_running_list_deinit`,
    `03` `get_app_type`, `04` `get_app_pid`, `09` `app_running_list_set_this_app_info`,
    `0b` `app_running_list_add`, `0c` `app_running_list_delete`,
    `0d` `print_app_running_list`;
  - **timers:** `18` `modify_inner_timer`, `1c` `kill_inner_timers`, `1d` `delete_timers`,
    `1e` `delete_inner_timers`, `1f` `handle_timers`, `20` `get_tick_time_ms`;
  - **canvas:** `2b` `canvas_set_alpha`, `2c` `canvas_get_top`, `2d` `canvas_set_top`,
    `2f` `canvas_get_blending_top`, `9b` `canvas_enable_focus`;
  - **watchdog:** `45` `set_soft_watchdog_timeout`, `b1` `sys_is_soft_watchdog_forbid`;
  - **style drawing:** `5a` `sty_draw_string_id`, `60` `sty_draw_picture_buf`,
    `64` `sty_draw_sub_picture_buf`, `6b` `sty_save_bitmap`, `6c` `sty_restore_bitmap`,
    `6f` `sty_get_screen_rotation`, `b8` `sty_get_screen_size`;
  - **system:** `77` `sys_get_language_codes`, `89` `sys_rtc_change_to_stdsec`,
    `8a` `sys_open_rtc_dev`, `8b` `sys_close_rtc_dev`, `91` `sys_pm_get_clk_info`,
    `bd` `sys_set_default_displayer`;
  - **messages:** `a3` `unfilter_msg`, `a4` `filter_all_msg`, `a5` `unfilter_all_msg`,
    `ab` `disconnect_all_global_msg_queue`;
  - `0e` and `8c` are NULL.
- **MOD `0x13`:**
  - **slidebox:** `0x00130088`–`0x00130090` `slidebox_create` / `_delete` /
    `_proc_gui` / `_set_view` / `_get_view` / `_set_content` / `_get_content` /
    `_set_snap` / `_get_snap`;
  - **usb_select_box:** `72`–`76` `usb_select_box_create` / `_delete` / `_paint` /
    `_proc_gui` / `_load_style`;
  - **others:** `0a` `adjust_get_recordtime`, `24` `dirlist_get_global_size`,
    `25` `dirlist_get_global_offset`, `3c` `menu_insert_item`, `51` `menuview_set_lines`,
    `5d` `slider_proc_gui`, `61` `slider_switch_type_test`, `69` `softkeyboard_clear`,
    `7e` `progress_box_set_text`, `82` `menuview_get_prefetch_num`,
    `84` `headbar_set_time_format`, `85` `headbar_repaint`, `92` `menuview_get_param`.

`tools/syscall_names.py` could read these four tables directly instead of relying on
stub votes. That wasn't done here.

## Unused or odd

| Item | What | Mark |
|---|---|---|
| `oem.so` | No module loads it by name; feature `0x702` is used nowhere else | **Likely** unused |
| `oem.so` `rmmod` name | built as `` oe`m.ko `` (byte 18 never set) | **Confirmed** in code; effect **Unknown** |
| `oem.so`/`gui.so` cipher | Blowfish layout with non-standard, generated S-box contents | **Likely** |
| `font2.so` | no `/mnt/sdisk/<n>.BIN` fonts ship and the default font is TTF | **Likely** unused |
| `fft.ko` `attfvc.ttf` | named, not shipped | **Confirmed** missing |
| SQLite temp directory | defaults to `/mnt/remotedisk/` (debug remote disk) | **Confirmed** |
| `sqlite.so` slot 80 | a function that only returns 0 | **Confirmed**; meaning **Unknown** |
| `mullang.xml` | AR → missing `FTBL_56.$$$`; TH → `FTBL874.$$$` vs file `FTBL_874.$$$`; DA_DK and PL_PL point at other code pages' tables | **Confirmed** |
| `libminfo.so` | can report `SPX`, `ALAC`, `AA`, which have no parser plugin | **Confirmed** |
| `playlist.so` | 15 API entries without any caller | **Confirmed** (no stubs) |
| `gui.so` | 85 of 146 entries without a caller | **Confirmed** (no stubs) |
| `libc_fs.so` | 28 entries without a caller (e.g. `fchdir`, `freopen`, `fgetpos`, `__fsetlocking`) | **Confirmed** (no stubs) |
| `sqlite.so` | 54 entries without a caller (blob API, hooks, `declare_vtab` …) | **Confirmed** (no stubs) |
| `applib.so` | two NULL API slots; 38 functions without a caller | **Confirmed** |
| `commonui.so` | `slidebox_*`, `usb_select_box_*`, `slider_switch_type_test` not called from outside | **Confirmed** |
| `ie_jpg.so` | "Love doudou!" string next to the copyright banner | **Confirmed** |

## Not done yet

- `gui.so`: name the 87 unnamed API entries. Find what the OEM feature bit gates in the
  GUI. Map the `gui_dc_*` setters 92/93 and getters 100/101/104.
- `oem.ko` side of the OEM exchange. Whether `rmmod("oe`m.ko")` fails at run time.
- `sqlite.so`: locate the `os_ucos2` VFS functions and the pinyin comparator's table.
  Confirm the 32-bit `sqlite_int64` from a declaration. Slot 80's meaning.
- `playlist.so`: name the 15 unused entries and the internal functions. Document the
  library rebuild flow (`plist_generate_medialib`).
- `mnavi.so`: confirm the sort table's meaning and the filter syntax.
- `apconfig.so`: the `config.bin` format and the hash function.
- `mlang.so`: behaviour when a table file is missing (Arabic, Thai).
- `ve_xvid.so` / `ie_jpg.so` / `ave_avi.so`: what `/dev/hantro` does for each, the
  plugin record beyond the first three fields, and whether an `idx1` index is written.
- `applib.so`: trace how `/global_mq/foreground_app` messages reach `get_msg`.
- Feed the hidden-disk API tables into `tools/syscall_names.py`.

## Sources

1. SQLite release chronology (3.5.9 = 2008-05-14): <https://www.sqlite.org/chronology.html>;
   amalgamation `sqlite-amalgamation-3_5_9.zip` from <https://www.sqlite.org/> (checked for
   `SQLITE_VERSION`, the API declaration order and the absence of `SQLITE_SOURCE_ID`).
2. xvidcore release archives, `XVID_BS_VERSION` in `src/xvid.h` and `"XviD%04d%c"` in
   `src/bitstream/bitstream.c`: <https://downloads.xvid.com/downloads/xvidcore-1.1.0.tar.gz>,
   `xvidcore-1.1.2.tar.gz`, `xvidcore-1.1.3.tar.gz`, `xvidcore-1.2.1.tar.gz`.
3. SEGGER emWin window-manager sample using `WM_CreateWindowAsChild`:
   <https://kb.segger.com/WM_create_windows_(Sample)>
4. QP/C++ emWin example noting that SEGGER emWin and Micrium µC/GUI are the same product:
   <https://quantumleaps.github.io/qp-arduino/qpcpp/exa_emwin.html>
5. Blowfish (64-bit block, P-array and four S-boxes): <https://www.schneier.com/academic/blowfish/>

No third-party source code, tables or binaries were added to the repository. The
reference builds of SQLite and xvidcore stayed in the scratchpad.
