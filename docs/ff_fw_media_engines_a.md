# Media engines: libmmmmp, libmmmvp, libmmmmr, libmmmid

This note covers four stripped shared libraries from `FWIM`:

| Library | What it is | Syscall slot | API table |
|---|---|---|---|
| `libmmmmp.so` | Music player engine | MOD 0x08 (shared) | 0x4f807018 |
| `libmmmvp.so` | Video player engine | MOD 0x08 (shared) | 0x4e81c018 |
| `libmmmmr.so` | Music (audio) recorder engine | MOD 0x08 (shared) | 0x4fc05018 |
| `libmmmid.so` | Still-image decoder engine | MOD 0x18 | 0x4f00a018 |

The names match what the code does. **Confirmed**: the hidden-disk apps
call these engines through stubs named `mmm_mp_*`, `mmm_vp_*`, `mmm_mr_*`
and `mmm_id_*`, and the engines' log strings, file names and command
handlers fit those names.

New symbol rows: 239 (`libmmmmp.so` 72, `libmmmmr.so` 49,
`libmmmvp.so` 84, `libmmmid.so` 34). Each row says whether the name is
**Confirmed** or **Likely**, and why.

Marks used below: **Confirmed** = read from code, strings or app symbols.
**Likely** = strong inference. **Unknown** = not worked out.

## Common facts

### How the engines are found

- The engines have no `.pdr` section. Function starts were found from
  `jal` targets, API/ctor table entries and `addiu sp,sp,-N` prologues
  after a `jr ra`. **Confirmed** for every named start (each was checked
  in the listing).
- Each engine has a small C runtime: `.init` runs `crt_run_ctors`,
  `.fini` runs `crt_run_dtors`. The single constructor is the module
  init function. **Confirmed**.

### Module init (constructor)

| Engine | Init | What it does |
|---|---|---|
| mp | 0x4f800d00 | `dlopen("libalc.so")`, `dlopen("libsound.so")`, opens `/dev/misc` and sends ioctl 0x4803, then `api_install(7, table)` (= MOD 0x08). |
| vp | 0x4e801b20 | Same as mp. |
| mr | 0x4fc010e0 | `dlopen("libalc.so")`, then `api_install(7, table)`. |
| id | 0x4f000678 | `dlopen("libalc.so")`, then `api_install(23, table)` (= MOD 0x18). |

**Confirmed**. The exit functions undo this; mp and vp send ioctl 0x4804
to `/dev/misc` on exit. What 0x4803/0x4804 do is **Unknown** (maybe a
"media busy" flag for the misc driver).

### The 3-entry API

All four engines export the same three functions, in this order:

| Index | Name | Use |
|---|---|---|
| 0 | `open(void *param)` | Create an engine instance. Apps pass NULL. Returns a handle or NULL. |
| 1 | `cmd(handle, cmd, arg)` | Do one command. Returns 0 on success, negative on error. |
| 2 | `close(handle, param)` | Stop everything and free the instance. |

**Confirmed** from the app stub names (`mmm_mp_open`, `mmm_mp_cmd`,
`mmm_mp_close` etc.) and the table contents. libmmmid's table is followed
by six string pointers: `"jpg"`, `"bmp"`, `"gif"`, `"tif"`, `"png"`,
`"ipp"` (see below).

### Shared MOD 0x08 slot (odd)

mp, vp and mr all install their table into the same kernel slot (MOD
0x08). So a `0x0008000x` syscall means "whichever of these engines was
loaded last". **Confirmed**. Only one of them can be used at a time.
How the firmware avoids a clash (for example the background music engine
`m_engine.app` holding libmmmmp while `video.app` loads libmmmvp) is
**Unknown**. **Likely** the apps stop background music before starting
video or recording.

### Libraries the engines use

- `libalc.so` (MOD 0x16): memory and utility calls. From its code
  (**Likely**): 0 malloc, 1 free, 2/3 physically-contiguous alloc/free,
  4/5 and 6/7 other memory types, 8 virtual-to-physical, 9 and 12 debug
  print that does nothing, 10 returns a 64-bit 0 (a timer; so all
  "elapsed" debug counters in the engines read 0), 11 chip type/version,
  13 memcpy, 14 memset, 15 hex dump, 16 msleep, 17 printf.
- `libsound.so` (MOD 0x15): `mmm_ao_*` (audio out) and `mmm_ai_*`
  (audio in). Syscall 0x00150002 has no name in
  `ff_fw_syscall_names.tsv`; libmmmmr logs `"mmm_ai_data error"` after
  it, so it is **Likely** `mmm_ai_data` (read captured PCM).
- libc_fs syscalls 0x00060047 and 0x00060048 are unnamed. They take a
  64-bit offset and are used next to `fseek`/`ftell`, so they are
  **Likely** 64-bit seek and tell.
- 64-bit division helpers `__divdi3` and `__udivdi3` (libgcc
  integer routines [1]) are linked into the engines. **Confirmed** by
  their shape and their callers.

### Shared source files

mp, mr and vp contain copies of the same object code. **Confirmed** by
matching instruction sequences:

- `storageio.c`: a buffered file reader/writer (`storage_io_*`). It can
  limit reads to a byte range (`storage_io_set_range`) and has a flash
  ioctl helper (opens `/dev/flashu`).
- `stream_input_io.c`: a small read/write/seek/tell object
  (`stream_input_*`) over storage io.
- `audio_decoder.c` (mp and vp): loads an `ad*.so` audio decoder plugin
  and runs a decode thread.
- Small libc helpers (`strcpy`, `strcat`, `strcmp`, `memset`, ...).

## libmmmmp.so: music player

### Who loads it

| App | How | Use |
|---|---|---|
| `m_engine.app` | `dlopen("libmmmmp.so")` in `mengine_init`; logs "open libmmmmp.so failed!!!" | The background music engine used by the music UI. |
| `dict.app` | `dlopen("libmmmmp.so")` in its voice code | Plays word pronunciations from `/mnt/diska/res/dict/tts_mp3/%c.mp3` using SET_FILE, SEEK, PLAY, STOP, GET_ERRNO. |

**Confirmed**.

### API table (0x4f807018)

| Index | Address | Name |
|---|---|---|
| 0 | 0x4f802a50 | `mmm_mp_open` |
| 1 | 0x4f802038 | `mmm_mp_cmd` |
| 2 | 0x4f802980 | `mmm_mp_close` |

### Commands

Command numbers are `0x4d4d50xx` (ASCII "MMP"). `mmm_mp_cmd` takes
`cmd - 0x4d4d5001` and jumps through a 129-entry table at 0x4f80596c.
Unknown numbers return error 0x10009. Names come from the
`m_engine.app` / `dict.app` DWARF enums; behaviour is from the engine.
**Confirmed** unless marked.

| Cmd (low 16 bits) | Name | What it does |
|---|---|---|
| 5001 | PLAY | Start playback of the set file. |
| 5002 | STOP | Stop playback. |
| 5003 | PAUSE | Pause. |
| 5004 | RESUME | Resume. Only when paused, else error 0x10008. |
| 5005 | SET_FILE | Set the file path and open it. Open failure gives 0x10001. Checks the format and loads plugins. |
| 5006 | CLOSE_FILE | Close the file. Only when stopped. |
| 5021 | SEEK | Jump to a time in ms. |
| 5022 | FAST_FORWARD | Start fast forward. |
| 5023 | FAST_BACKWARD | Start fast backward. |
| 5024 | CANCEL_FFB | End fast forward/backward. |
| 5025 | SET_A | Set A point of A-B repeat. |
| 5026 | SET_B | Set B point; starts the A-B loop. |
| 5027 | CLEAR_AB | Clear A-B repeat. |
| 5041 | GET_STATUS | Fills `{status, ab_play_flag, cur_time, err_no}`. Not logged (called often). |
| 5042 | GET_ERRNO | Returns the last error. |
| 5043 | GET_FILE_INFO | Fills `{char file_format[8], total_time, bitrate, sample_rate, channels, drm_type}`. |
| 5044 | GET_ELAPSED | Debug: prints parser/decoder/io times. No app uses it. Times are always 0 (see libalc 10). |
| 5061 | SET_FFB_STEP | Fast forward/backward step; minimum 100. |
| 5062 | SET_FFB_PLAY_TIME | **Not implemented**: only prints "warning, not available ffb_play_time yet". `m_engine.app` still calls it. |
| 5063 | SET_FFB_DELAY | Stores a delay. No app uses it. |
| 5064 | SET_AB_COUNT | Number of A-B repeats. |
| 5065 | SET_AB_WAIT_TIME | Pause between A-B repeats. |
| 5081 | SET_FILE_RANGE | Play only part of a file: type, 64-bit offset, length (`storage_io_set_range`). No app uses it. **Likely** meant for audio inside a bigger file. |

Errors are `mmm_mp_err_t` values from 0x10001 up (from app DWARF).
Player states: STOPPED, PLAYING, PAUSED, ERROR. **Confirmed**.

### Inside

**Confirmed** unless marked:

- Three threads:
  - `music_player_thread` (0x4f801c40): runs the commands that need the
    pipeline (play, stop, seek, A-B loop).
  - `music_parser_thread` (0x4f8010a8): reads the file through an
    `ap<format>.so` parser plugin and pushes chunks.
  - `audio_decoder_thread` (0x4f800290): pulls chunks, calls the
    `ad<format>.so` decoder plugin, and writes PCM to `mmm_ao_*`.
- Between parser and decoder is a ring buffer object (`mt_stream_*`, on
  top of `ring_*`) protected by semaphores.
- Format detection: `libminfo.so` `format_check` gives a format string;
  the engine builds `"ap" + fmt + ".so"` and `"ad" + fmt + ".so"`.
- Parser plugin commands are `0x4d50xx` ("MP"): 5001 start, 5002 stop,
  and 5004, 500c, 500e (meaning **Unknown**).
- Decoder plugin commands are `0x4144xx` ("AD"): 02 stop, 03 pause,
  05 get time, 0a (**Unknown**). Table at 0x4f80589c.
- DRM: for protected files it loads `decrypt.so` and calls `decryptBuf`.
  **Likely** for the player's own protected format; not analysed.

### Unused code (mp)

`storage_get_space`, `storage_flash_ioctl`, `storage_io_reopen` and the
whole `stream_input_*` object are linked in but never called.
**Confirmed** (no references).

## libmmmmr.so: music recorder

### Who loads it

| App | Use |
|---|---|
| `recorder.app` | Voice/line recording. |
| `radio.app` | FM radio recording. |

Both `dlopen("libmmmmr.so")`. **Confirmed**.

### API table (0x4fc05018)

| Index | Address | Name |
|---|---|---|
| 0 | 0x4fc017f8 | `mmm_mr_open` |
| 1 | 0x4fc01220 | `mmm_mr_cmd` |
| 2 | 0x4fc01758 | `mmm_mr_close` |

### Commands

Command numbers are `0x4d4d52xx` ("MMR"), table at 0x4fc04440
(35 entries). **Confirmed**.

| Cmd | Name | What it does |
|---|---|---|
| 5201 | START | Builds `path + name + "." + ext`, opens it for writing, starts the encoder. Error -10004 if in the wrong state, -10005 if the file cannot be opened. |
| 5202 | STOP | Stop and close the file. |
| 5203 | PAUSE | Pause (encoder cmd 0x414503). |
| 5204 | RESUME | Resume (encoder cmd 0x414504). |
| 5205 | SET_PATH | Set the output folder. |
| 5206 | SET_AUDIO_PARAM | Takes `{channel, sample_rate, bitrate, encode_mode}`. Picks the encoder and sends encoder INIT (0x414500). |
| 5221 | GET_STATUS | Fills `{time, status, energy_level, silence_flag, err_no}` (encoder cmd 0x414508). |
| 5222 | GET_DISK_INFO | Free bytes from `statfs`, and remaining time = bytes × 8 / bitrate (default bitrate 128). Log name "mr_get_free_spaces". |
| 5223 | GET_ELAPSED | Debug "elapsed-- io / enc". No app uses it. |

Encode modes (table 0x4fc044cc). **Confirmed**:

| encode_mode | Encoder plugin | Notes |
|---|---|---|
| 0 PCM | `aeWAV.so` | |
| 1 ADPCM | `aeWAV.so` | |
| 2 MP3 | `aeMP3.so` | 8000–48000 Hz accepted. |
| 3 WMA | `aeWMA.so` | 44100 Hz only. |
| 4 AAC | `aeAAC.so` | **Odd**: no `aeAAC.so` exists in the firmware, so AAC recording would fail. |

States: READY, ENCODING, PAUSED, STOPPED, ERROR. **Confirmed**.

### Inside

- One encoder thread, `audio_encoder_thread` (0x4fc00020). It reads PCM
  with `mmm_ai_data`, calls the `ae*.so` plugin, writes through
  storage io, and writes a WAV header for PCM/ADPCM. **Confirmed**.
- Encoder plugin commands are `0x4145xx` ("AE"). **Confirmed** numbers;
  names partly from log strings:

| AE cmd | Meaning |
|---|---|
| 0x414500 | INIT |
| 0x414501 | START |
| 0x414502 | STOP |
| 0x414503 | PAUSE |
| 0x414504 | RESUME |
| 0x414505 | size/time calculation (**Likely**) |
| 0x414506 | SET_DIGTAL_MONITOR (spelling from the log string; routes input to `mmm_ao`) |
| 0x414507 | invalid (error) |
| 0x414508 | get status |
| 0x414509 | copy a field out (**Unknown** which) |
| 0x41450a | RESET |

- A small growable memory buffer (`mem_buf_*`) is used for output.
  **Likely**.

### Unused code (mr)

The shared `stream_input_*`, `storage_flash_ioctl`, `storage_io_reopen`
are present but unused. **Confirmed**. `storage_get_space` is not used
either; GET_DISK_INFO calls `statfs` directly. **Confirmed**.

## libmmmvp.so: video player

### Who loads it

`video.app`, in `video_mmm_init`, with `dlopen("libmmmvp.so")`.
**Confirmed**.

### API table (0x4e81c018)

| Index | Address | Name |
|---|---|---|
| 0 | 0x4e80c0c8 | `mmm_vp_open` |
| 1 | 0x4e80bc00 | `mmm_vp_cmd` |
| 2 | 0x4e80be20 | `mmm_vp_close` |

### Commands

Command numbers are small integers. Names come from `video.app`
(`video_control`, `V_CMD_*`). **Confirmed**.

| Cmd | Name | Notes |
|---|---|---|
| 1 | PLAY | |
| 2 | STOP | Takes a parameter. |
| 3 | PAUSE | |
| 4 | RESUME | |
| 5 | SEEK | Takes a `mmm_vp_video_tag_t` (resume point). |
| 6 | FAST_FORWARD | Takes a step. |
| 7 | FAST_BACKWARD | Takes a step. |
| 8 | CANCEL_FFB | |
| 9 | SET_FILE | |
| 10 | SET_SUBTITLE | |
| 11 | SET_TRACK | Audio track. |
| 12 | GET_MEDIA_INFO | Fills a 728-byte `mmm_vp_video_file_info_t`. |
| 13 | GET_PLAYER_STATUS | Answered directly: `{cur_time, player_status, err_no}`. |
| 14 | GET_MICRO_PIC | Make a thumbnail. |
| 15 | ABORT_MICRO_PIC | Answered directly. |
| 16 | GET_MICROPIC_STATUS | Answered directly. |
| 17 | CLEAR_FILE | |
| 18 | GET_SUBTITLE_DATA | |
| 19 | ENABLE_INNER_SUBTITLE | |
| 20 | DISABLE_INNER_SUBTITLE | |

- 13, 15 and 16 are answered in `mmm_vp_cmd` itself. Most others go
  through `cmd_check` (0x4e80b868), then are handed to the player thread
  through a shared command slot and a semaphore; the caller waits for the
  result. **Confirmed**.
- An audio-output mode command is passed straight to `mmm_ao_cmd`.
  **Confirmed**.

### Inside

**Confirmed** unless marked:

- Five threads: `video_player_thread` (0x4e807e78, about 14.8 KB; the
  main state machine), `demuxer_thread`, `video_decoder_thread`,
  `video_out_thread`, and the shared `audio_decoder` thread.
- Data flows through `raw_fifo_*` (demuxer → decoders) and
  `stream_fifo_*` buffers; frames go to a frame-buffer fifo for video out.
  A clock object syncs video to audio (`clock_set_*`).
- Container detection (`stream_manager_detect_format`) checks file
  headers for MP4, AVI, CDXA/RIFF (VCD `.dat`), MPEG, WMV/ASF, FLV, OGM
  and MKV, then loads `avd_<ext>.so` (demuxer plugin).
- Video decoder plugins `vd_<codec>.so`: vp3t, mpeg, rv34, rvg2, flv1,
  msm4, h263, wmv9, wmv8, vp6, xvid.
- Audio decoder plugins `ad<codec>.so`: AAC, WAV, COOK, ACELP, WMAPRO,
  WMALSL, WMASTD, PCM, AMR, MP3, OGG, AC3, DTS, FLAC.
- Devices:
  - `/dev/fb`: video mode on/off and frame updates
    (FBIOSET_START_VIDEO / UPDATE_VIDEO / END_VIDEO).
  - `/dev/pm`: ioctl 5 raises the clock for video, ioctl 6 clears it
    (`vp_set_clk` / `vp_clear_clk`).
  - `/dev/misc`: see module init.
- Limit messages in the engine: "over d1 ,wmv not spt", "over cif",
  "over vga", "5003 mpeg not spt", "track bitrate>3M". So the engine
  refuses streams above set sizes or bitrates per codec.

### Unused code (vp)

- About 25 KB of code at 0x4e80e978–0x4e814d20 is an image-processing
  library (dithering, mirroring, an "ipp open fail" message). Its entry
  (named `ipp_process_unused`, 0x4e812c38) has no callers. **Confirmed**
  (no references). **Likely** left over from linking a shared image
  library.
- `storage_get_space` and `storage_flash_ioctl` are not called.
  **Confirmed**.

## libmmmid.so: image decoder

### Who loads it

| App | Use |
|---|---|
| `photo.app` | Photo viewer (`photo_dec_*`). Rotation is done by `ipp.so` (MOD 0x1b, `id_ipp_*`), not by this engine. |
| `music.app` | Album art (`album_*`) via SET_ALBUM_FILE. |
| `anim_on.app` / `anim_off.app` | Boot and shutdown animation frames. |
| `camera.app` | Stickers/frames; it is the only user of cmd 0x9D. |

All by `dlopen("libmmmid.so")`, then calls through MOD 0x18.
**Confirmed**.

### API table (0x4f00a018)

| Index | Address | Name |
|---|---|---|
| 0 | 0x4f001a08 | `mmm_id_open` (logs "id open version 0319...") |
| 1 | 0x4f0015c0 | `mmm_id_cmd` |
| 2 | 0x4f001918 | `mmm_id_close` |

Then six string pointers used to build plugin names `"id_" + type +
".so"`: jpg, bmp, gif, tif, png, ipp. `id_jpg.so`, `id_bmp.so`,
`id_gif.so`, `id_tif.so` and `id_png.so` exist. **Odd**: there is no
`id_ipp.so`. **Confirmed**.

### Commands

Commands 0x91–0x9D, table at 0x4f009594. Names from app DWARF.
**Confirmed** unless marked.

| Cmd | Name | What it does |
|---|---|---|
| 0x91 | SET_ALBUM_FILE | Takes `{file_name, data_offset, data_len}`: decode a picture stored inside another file (music album art). |
| 0x92 | SET_MEDIA_BUF | Decode from memory. Error 7001 if the buffer is NULL. |
| 0x93 | SET_FILE | Decode from a file path. |
| 0x94 | — | Returns -1 (not implemented). |
| 0x95 | GET_FILE_INFO | Fills `{file_format[8], color_space, width, height, date, exif*}`. |
| 0x96 | GET_STATUS | Fills `{status (BUSY/FREE/ERROR), err_no, end_of_file}`. |
| 0x97 | DECODE | Takes `{in_img, out_img}`; image info structs are 68 bytes (RGB or YUV output). |
| 0x98 | decode variant | Sets a flag (offset 1036) then decodes like 0x97. No app uses it. Meaning **Unknown**. |
| 0x99 | ABORT | Calls the plugin's abort method. |
| 0x9A | — | Calls an empty function (no-op). |
| 0x9B | — | Returns -1 (not implemented). |
| 0x9C | SET_CALLBACK | Stores a callback. |
| 0x9D | — | Sets a flag (offset 3396). Only `camera.app` uses it. **Likely** offsets the output rows; not checked in the plugins. |

If a command arrives while decoding, the engine logs "midware is busy
now" and refuses it. **Confirmed**.

### Inside

- One worker thread, `id_decode_thread` (0x4f000c30). It handles
  0x91, 0x92, 0x93, 0x97, 0x98, 0x9A and an internal 0x101 (quit).
  `mmm_id_cmd` hands the command over and waits on a semaphore.
  **Confirmed**.
- Input is a small object (`id_input_*`) that reads from a file, a file
  range (album art) or a memory buffer, and gives the plugin read, seek,
  tell and rewind methods. **Confirmed**.

### Unused code (id)

About 29 KB of the 39 KB of code (0x4f001c80–0x4f008f10) is an image
transform library that is never called from live code. Its entry
(named `img_transform_unused`, 0x4f006678) checks for an angle below 361
and is only called by itself. About 32 KB of `.data` lookup tables
(for example a 1024-entry table 3, 9, 15, 21, ... and a table of squares
up to 511²) are used only by this dead code. **Confirmed** (no
references from live code). **Likely** the same leftover library as in
libmmmvp.

## Not done yet

- Parser (`0x4d50xx`) and decoder (`0x4144xx`) plugin command maps are
  only partly known.
- libmmmvp: the player thread, fifo, clock and demuxer loop are only
  partly named. Many vp and id helpers are unnamed.
- The dead image-processing code in vp and id is not broken into
  functions.
- `/dev/misc` ioctls 0x4803/0x4804: meaning unknown.
- libmmmid commands 0x98 and 0x9D: exact effect unknown.
- How the shared MOD 0x08 slot is kept free of clashes between engines.
- `libminfo.so` `format_check` and `decrypt.so` were not analysed.
- AE cmd 0x414509 and AD cmd 0x41440a: not worked out.

## Sources

[1] GCC internals, "Routines for integer arithmetic"
(`__divdi3`, `__udivdi3`):
https://gcc.gnu.org/onlinedocs/gccint/Integer-library-routines.html
