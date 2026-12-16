# Media engines: libmmmcr, libmmmdc, libmmmdv, libmmmfp

This note covers four stripped shared libraries from `FWIM`. It is the
companion of [`ff_fw_media_engines_a.md`](ff_fw_media_engines_a.md),
which covers mp/vp/mr/id and the shared helper libraries.

| Library | What it is | Load address | How apps reach it | API table |
|---|---|---|---|---|
| `libmmmcr.so` | Camera engine: still photos and video recording, with loop recording | 0x4ec00000 | MOD 0x08 (shared) | 0x4ec3f338 |
| `libmmmdc.so` | Older still-camera (DSC) engine | 0x4f400000 | MOD 0x08 (shared) | 0x4f40f218 |
| `libmmmdv.so` | Older video-recorder (DV) engine | 0x4ec00000 | MOD 0x08 (shared) | 0x4ec1a218 |
| `libmmmfp.so` | Flash (SWF) player built on **swfdec 0.9.x** | 0x50400000 | `dlopen` + `dlsym` by name | none (4 exported names) |

Marks used below: **Confirmed** = read from code, strings or app symbols.
**Likely** = strong inference. **Unknown** = not worked out.

New symbol rows: 744 in total.

| Module | Rows | Confirmed | Likely |
|---|---|---|---|
| `libmmmcr.so` | 258 | 87 | 171 |
| `libmmmdc.so` | 153 | 58 | 95 |
| `libmmmdv.so` | 208 | 71 | 137 |
| `libmmmfp.so` | 125 | 81 | 44 |

About 295 of these rows are syscall stubs (libc, pthread, libalc,
libsound and kernel calls). The rest are engine functions.

## Common facts

### How the functions were found

- cr, dc and dv have no `.pdr` section. They are built without
  optimisation (every function sets up an `s8` frame pointer). Function
  starts came from `addiu sp,sp,-N` prologues, `jal` targets, the API
  table and other code pointers in data. **Confirmed**.
- Many names come from `__func__` strings in log messages. Others come
  from matching code between the three camera engines: a script compared
  instruction sequences with addresses and immediates masked. It found
  71 cr↔dc, 101 cr↔dv and 79 dv↔dc identical functions. A name proven
  in one engine was copied to its twins and marked **Likely** (or
  **Confirmed** for plain libc helpers).
- libmmmfp is mostly built with `-O2`. Its four entry points are
  exported by name (see below). **Confirmed**.
- Read-only data sits inside `.text`, after the code. **Confirmed**.

### Module init (constructor)

| Engine | Init (`.ctors`) | What it does |
|---|---|---|
| cr | 0x4ec09408 `dv_entry_init` | `dlopen("libalc.so")`, then `api_install(7, table)` (= MOD 0x08). |
| dc | 0x4f4083cc `dc_entry_init` | Same code as cr. |
| dv | 0x4ec08300 `dv_entry_init` | Same code as cr. |
| fp | 0x50400020 | An empty stub. libmmmfp registers nothing. |

**Confirmed**. The cr init function lives in a file the logs call
`dv_entry.c`. So cr was **Likely** made from the dv engine's sources.

### The 3-entry API (cr, dc, dv)

Same shape as the other engines: `open(param)`, `cmd(handle, cmd,
arg)`, `close(handle, param)`. **Confirmed** for cr from the stub names
in `camera.app` (`mmm_cam_open`, `mmm_cam_cmd`, `mmm_cam_close`). For dc
and dv the names `mmm_dc_*` / `mmm_dv_*` are **Likely**; no app with
symbols calls them.

Because cr and dv share the load address 0x4ec00000 and all three use
MOD 0x08, only one camera engine can be loaded at a time. **Confirmed**.

### Helper library libalc.so (MOD 0x16)

All four engines use it. The slot meanings agree with the list in
`ff_fw_media_engines_a.md` (0 malloc, 1 free, 2–7 three kinds of
physically contiguous memory, 8 virtual→physical, 9/10/12 return 0,
11 chip id, 13 memcpy, 14 memset, 15 hex dump, 16 msleep, 17 printf).
**Likely**. The physical-memory pairs use memory types 18, 10 and 6.

## libmmmcr.so: camera engine

### Who loads it

`camera.app` (source `camera_mmm_control.c`). **Confirmed** from its
symbols. `camera_mmm_open` does this, in order:

1. `get_sdram_cap`, `camera_fb_open`, `set_ddr_prio`,
   `camera_set_veclk` (set the video-encoder clock).
2. `dlopen("libsound.so")` and `mmm_ai_open` (microphone).
3. `dlopen("libmmmcr.so")`.
4. `insmod video_in.ko` (camera sensor driver) and open `/dev/misc`.
5. `mmm_cam_open` (syscall 0x00080000).

In video mode (`camera_dv_mmm_open`) it also sets the audio-in source;
the log string for that step is `MMM_DV_AI_SET_SOURCE`, a name left over
from the dv engine. `camera_mmm_close` removes `video_in.ko`, calls
`dlclose`, `mmm_ai_close` and `mmm_cam_close`. **Confirmed**.

The desktop starts it three ways: `camera.app` (photo), `camera.app dv`
(video) and `camera.app pccam`. PC-camera mode uses `uvc.ko`/`udc.ko`
and does not load the engine. **Confirmed**. `camera.app` also loads
`libmmmid.so` for stickers and photo frames.

### API table (0x4ec3f338)

| Index | Address | Name | What it does |
|---|---|---|---|
| 0 | 0x4ec1fdc4 | `mmm_cam_open` | Allocate the engine, open sensor input (`/dev/video_in`), screen output (`/dev/fb`), the video encoder, muxer, audio encoder and face engine; start the worker threads. |
| 1 | 0x4ec1d204 | `mmm_cam_cmd` | Command dispatcher (below). |
| 2 | 0x4ec1cd74 | `mmm_cam_close` | Stop threads, close devices, free memory. |

### Commands (0x04D4xxxx)

`mmm_cam_cmd` handles the simple ones itself. Anything else goes to
`vrec_thread` (0x4ec1b978) through a semaphore, and the caller waits for
the answer. **Confirmed**. The "App caller" column is the `camera.app`
function that sends it. **Confirmed** from the app's call sites.

| Cmd | App caller | Meaning |
|---|---|---|
| 0x4d40000 | `set_white_balance` | White balance |
| 0x4d40001 | exposure setter | Exposure |
| 0x4d40002 | brightness setter | Brightness |
| 0x4d40003 | contrast setter | Contrast |
| 0x4d40004 | `special_effect` | Colour effect |
| 0x4d40005 | `flashlight` | Flash LED: AUTO/ON/OFF |
| 0x4d40006 | `get_max_resolution` | Largest sensor resolution |
| 0x4d40009 | `set_store_dev` | Storage: NAND / card / USB host |
| 0x4d4000a | `dsc_get_resolution_map` | Supported photo sizes |
| 0x4d4000b | `dv_get_cur_sensor_items` | Sensor properties |
| 0x4d41000 | `start_capture` | Start preview |
| 0x4d41001 | `stop_capture` | Stop preview |
| 0x4d41002 | `dsc_set_resolution` | Photo size |
| 0x4d41003 | `dv_set_resolution` | Video size |
| 0x4d41004 | `zoom` | Digital zoom |
| 0x4d41005 | `dv_set_parameter_preview` | Audio format (mp3 / wav) |
| 0x4d41006 | `dv_set_parameter_preview` | Video format (xvid / mjpg) |
| 0x4d41007 | `set_video_param` | Video bit-rate (CBR levels 0–4 or VBR) |
| 0x4d41008 | `set_audio_param` | Audio parameters |
| 0x4d41009 | `record_start` | Start recording |
| 0x4d4100a | `record_stop` | Stop recording |
| 0x4d4100b | `pause` | Pause recording |
| 0x4d4100c | `resume` | Resume recording |
| 0x4d4100d | `set_video_monitor` | Motion detection on/off |
| 0x4d4100f | `face_detect` | Face detection on/off |
| 0x4d41010 | `photo_sticker` | Photo frame / sticker overlay |
| 0x4d41012 | `dsc_set_parameter_snapshot` | EXIF information |
| 0x4d41013 | `dsc_set_parameter_snapshot` | Photo data |
| 0x4d41015 | `_dsc_do_snapshot` | Take a photo |
| 0x4d41016 | `funny_glasses` / `funny_mouth` | Face masks (needs face detection) |
| 0x4d42000 | set save path | Folder for new files |
| 0x4d42001 | `set_parameter_snapshot` / `record_start` | File name |
| 0x4d42002 | set file format | Container format |
| 0x4d42003 | `get_disk_info` | Free space |
| 0x4d42004 | `get_record_status` | Recorder status |

Commands the engine accepts but `camera.app` never sends
(**Confirmed** that the app has no call site; meaning is **Likely**
from log strings, else **Unknown**):

| Cmd | Meaning |
|---|---|
| 0x4d40007 | Unknown |
| 0x4d4100e | Unknown |
| 0x4d41011 | Smile detection (log mentions smile) |
| 0x4d41014 | Unknown |
| 0x4d41017 | Init the recorded-file list (log "mmm cr") |
| 0x4d41018 | Unknown |
| 0x4d4101a | Read scene brightness ("lum") |
| 0x4d4101b, 0x4d4101c | Unknown |
| 0x4d4101d | Update frame-buffer info |
| 0x4d4101e | Get info on the last recorded file |
| 0x4d42005 | Unknown |
| 0xd130–0xd132 | Unknown (not in the 0x04D4 range) |

`vrec_thread` itself handles 0x4d41000/1001, 0x4d41009–100c,
0x4d41015, 0x4d42000/2001, and internal codes 1–6 and −1 (−1 = quit).
**Confirmed**.

Enums from `camera.app`'s DWARF (**Confirmed**):

- Resolutions: 26 values, 0 = 160×120 up to 25 = 4672×3504.
- Recorder status: RECORDING 0, SAVING 1, STOPPED 2, PAUSED 3,
  NEW_FILE_RECORDING 4, ERROR 5.
- Motion monitor: STILL, MOVING.
- Mask types: 0x101–0x10a.

### Inside

Source files named in the log strings (**Confirmed**):

| File | Job |
|---|---|
| `dv_entry.c` | Module init, `open`/`cmd`/`close` |
| `vrec_engine.c` | Recorder state machine (`vrec_thread`) |
| `ave_vi.c` | Sensor input from `/dev/video_in` (ioctl `SENSOR_IOGET_CYCLE_FRAME`); `video_capture_thread` |
| `ave_vo.c` | Preview to `/dev/fb`, zoom |
| `ave_capture.c`, `ave_sys.c` | Capture glue, memory |
| `ave_plugin.c` | Loads plugins by name: `ave_<fmt>.so` (muxer, e.g. `ave_avi.so`), `ve_<codec>.so` (e.g. `ve_xvid.so`), `ie_<fmt>.so` (e.g. `ie_jpg.so`), and audio encoders `ae` + MP3/WAV |
| `ve_engine.c` | Video encoder thread (`ve_thread`) |
| `muxer_engine.c` | Muxer thread (`muxer_thread`) |
| `audio_encoder.c` | Audio thread; uses `mmm_ai_*` from libsound |
| `face_engine.c` | Face detector thread |
| `storageio.c`, `stream_input_io.c` | Buffered file I/O; can call `decrypt.so` (`decryptBuf`) and `/dev/flashu` |

Threads (**Confirmed**): `vrec_thread`, `video_capture_thread`,
`ve_thread`, `muxer_thread`, `audio_encoder_thread`,
`face_engine_thread`. They talk through semaphores, mutexes and
condition variables (wrappers `mmm_sem_*`, `mmm_mutex_*`,
`mmm_cond_*`).

Hardware: `DEV_ADDR`, `dev_mapper` and `dev_clk_enable` map the
video-encoder block through `/dev/hantro` (log mentions VE and AE
SRAM). The kernel symbol `rb_dma_irq_wait_enable` is looked up with
`kernel_sym`. **Confirmed**.

**Loop recording.** The engine names files from the RTC as
`%02d%02d%02d.avi`. When the disk fills it deletes the oldest file that
is not locked. Logs include "protected file", "all file is locked!" and
"many set filepath in cr mode!". It keeps an index file `config_ss`.
**Confirmed**. This is how a car dash-cam works, so "cr" **Likely**
means car (or cyclic) recorder. Whether `camera.app` ever turns loop
recording on is **Unknown**.

**Built-in face detector** (about 0x4ec20888–0x4ec339b8, `-O2` code).
**Confirmed**. Its classifier data is compiled into `.data` at
0x4ec52bd4 as 76-byte records. The code passes the name `shyp_n.xml`
around but never opens a file. It also locates eyes and mouth, which
the mask overlays (glasses, mouth) use. Which detection method it is
(for example a Viola–Jones style cascade) is **Unknown**.

**Built-in video-encoder hardware driver** (about
0x4ec33b50–0x4ec36018). Logs: "ve set now", "tq cfg", slice size,
"open mha handle", motion detection. **Confirmed** that it drives
hardware. Which codec the hardware does is **Unknown** (**Likely**
JPEG/MJPEG, since xvid goes through `ve_xvid.so`).

**EXIF.** `exif_info_init` (0x4ec0f9b0) fills in maker "Actions" and
model "213x" (the chip family). **Confirmed**.

## libmmmdc.so: older still-camera engine

**Unused.** No app or other file in the firmware or on the hidden disk
names `libmmmdc.so` or `mmm_dc`. The only hits are the firmware file
list and the hidden-disk image, and the image only names the cr, fp,
id, mp, mr and vp engines. **Confirmed**.

It is a photo-only engine (source files `dc_entry.c` and
`image_encoder.c`). Much of its code is identical to cr. **Confirmed**.

### API table (0x4f40f218)

| Index | Address | Name | What it does |
|---|---|---|---|
| 0 | 0x4f40b314 | `mmm_dc_open` | Open sensor, screen and JPEG encoder; start the snapshot thread. **Likely** name |
| 1 | 0x4f409dd8 | `mmm_dc_cmd` | Command dispatcher. **Likely** name |
| 2 | 0x4f40b028 | `mmm_dc_close` | Tear down. **Likely** name |

### Commands (0x04D4xxxx, older numbering)

Meanings are **Likely**, from log strings and the code each case calls.

| Cmd | Meaning |
|---|---|
| 0x4d40000–0x4d40006 | White balance, exposure, brightness, contrast, effect, flash, largest size. They pass the same sensor sub-commands (260, 262, 287, 259, 261, 264, 288) as cr's 0x4d40000–0x4d40006 |
| 0x4d40007 | Passes sub-command 294 on (cr's 0x4d40007 does the same) |
| 0x4d40009 | Passes sub-command 274 on |
| 0x4d41000 / 1001 | Start / stop preview |
| 0x4d41002 | Photo size |
| 0x4d41003 | Zoom ("set zoom err!") |
| 0x4d41004 | Face parameters ("face param:%d") |
| 0x4d41007 | EXIF information (maker, model, time) |
| 0x4d41008 | Photo data ("set photo data err!") |
| 0x4d41009 | Wait while a file is being saved |
| 0x4d4100a | Preview resolution ("set preview res") |
| 0xd130 | Set file (log "set file") |
| 0x4d42000, 2001, 2003, 2004 | Save path, file name, disk info, status (no 0x4d42002) |

Internal codes 1, 2 (take and save a photo: loads a plugin,
"not enough space to snapshot!") and 3 are also in the switch.

Note the clash: in cr, 0x4d41003 is "set video size" and 0x4d41009 is
"start recording". So an app written for dc would misbehave with cr.
**Confirmed** (by comparing the two tables).

The snapshot worker is `dc_snapshot_thread` (0x4f4098e4). **Likely**.

## libmmmdv.so: older video-recorder engine

**Unused**, with the same evidence as dc. **Confirmed**. It records AVI
with xvid video and MP3 audio. **Likely** (strings). It shares the load
address with cr, so it was probably replaced by cr.

### API table (0x4ec1a218)

| Index | Address | Name |
|---|---|---|
| 0 | 0x4ec126d0 | `mmm_dv_open` (**Likely**) |
| 1 | 0x4ec11190 | `mmm_dv_cmd` (**Likely**) |
| 2 | 0x4ec10e3c | `mmm_dv_close` (**Likely**) |

### Commands (0x04D5xxxx)

dv uses its own range, 0x04D5. Meanings are **Likely**.

| Cmd | Meaning |
|---|---|
| 0x4d50000–0x4d50004 | White balance, exposure, brightness, contrast, effect |
| 0x4d50005 | Largest resolution |
| 0x4d50006 | Storage device |
| 0x4d50007 | Print device info (debug) |
| 0x4d50008 | Resolution map |
| 0x4d51002 | Does nothing |
| 0x4d51004 | Unknown |
| 0x4d51005 | Zoom |
| 0x4d51006 | Audio format (mp3) |
| 0x4d51007 | Video format (xvid) |
| 0x4d51008 | Video bit-rate |
| 0x4d51009 | Unknown |
| 0x4d51000/1001, 100a, 100b, 100d, 0x4d52000/2001 | Not in the switch: passed to the worker thread (start/stop preview, start, stop, pause/resume recording, save path, file name) |
| 0x4d5100e | Passes sub-command 294 on |
| 0x4d5100f | Debug |
| 0x4d52002–0x4d52004 | File format (avi), disk info, status |
| 0xd130, 0xd132 | Passed to `ve_cmd` (0x4ec0d194); 0xd131 does nothing. Meaning unknown |

The worker is `vrec_thread` (0x4ec10374). **Likely**. Other named parts:
`video_capture_thread`, `ve_thread`, `muxer_thread`, `vrec_audio_init`,
`vrec_record_start`. dv calls libsound directly (`mmm_ai_*`, `mmm_ao_*`
stubs).

## libmmmfp.so: Flash player

### What it is

A Flash (SWF) player built on **swfdec**, the LGPL Flash decoder
library [1][2]. **Confirmed**. The version is **0.9.x** (0.9.2 or a later
development snapshot). **Likely**. Evidence:

- The binary has source-file names that are in the 0.9.2 file list but
  not in 0.8.4's: `swfdec_as_relay.c`, `swfdec_display_object.c`,
  `swfdec_event_dispatcher.c`, `swfdec_interactive_object.c` [3][4].
  (`swfdec_gc_object.c` is in both.)
- Its default player strings (`WIN 9,0,999,0`, "Macromedia Windows",
  "Adobe Windows") match `swfdec_system.c` in 0.9.2 [5]. swfdec's NEWS
  says 0.8.0 began reporting version 9.0.999.0 [6].
- 0.9.2 was the first of the unstable 0.9 series leading to 0.10 [6].
  The git master's `configure.ac` says 0.9.3 [7]. Development stopped
  in 2009 [1]. A version string inside the binary was not found, so
  0.9.2 versus a later snapshot is **Unknown**.

The existing note in `ff_fw_emulators.md` ("based on swfdec") is
correct.

### Other libraries inside

| Library | Rough range | Evidence | Mark |
|---|---|---|---|
| GLib / GObject | 0x504c9630–0x50506c00 | `gobject.c`, "GLib version too new" | **Confirmed**; version **Unknown** |
| cairo | 0x50424568–0x50496328 | `cairo-array.c`, `cairo-gstate.c`, `cairo-image-surface.c`, … | **Confirmed**; version **Unknown** |
| zlib inflate | — | "inflate 1.2.3 Copyright 1995-2005 Mark Adler" | **Confirmed** 1.2.3 |
| mpglib (LAME's copy) | 0x50475fc0–0x50478050 | "mpglib: wordpointer trashed", "MAXFRAMESIZE", "region1>region2", "attempted xrpnt overflow" [8][9] | **Likely** (MP3 sound in SWF) |
| Hardware JPEG decoder | around 0x504505e8, 0x5046e998 | `JpegDecInit`, "DWL Init failed", `/dev/hantro` [10] | **Confirmed** hardware path; software fallback `jpeg_decode_argb_soft` (0x5046da60) |

The engine/API layer is about 0x50400030–0x504024c8. The swfdec core
starts around 0x504024d8. **Likely** boundaries.

### Vendor additions to swfdec

**Confirmed** by name (strings) unless marked:

- `swfdec_ao_*` (0x50453b88–0x50454320): sound output through
  libsound's `mmm_ao_*`.
- `swfdec_audio_buffer_*`: audio ring buffer with fade-out.
- `swfdec_img_cache_space_setup`, `swfdec_img_allocator_init`,
  `swfdec_slab2_init`, `swfdec_chunk_free2`: custom image memory pools.
- `swfdec_heap_space_setup` / `_free`: one big heap for the player.
- `swfdec_lossless_decompress` (0x5041f310): bitmap decompression.
- `swfdec_rotate_screen` (0x504004e4): rotates the picture for the
  screen.
- `swfdec_id_check` (0x50400b28): loads `oem.ko` and asks
  `get_oem_feature(0x1001)`. If the feature is off, Flash 8 (and later)
  files are refused: "flash 8 version file check unsupported", return
  −1000. **Confirmed**. So on some OEM builds only Flash 7 and older
  content plays.
- Game decryption: see below.

### How apps drive it

There is no API table and no MOD 0x08 use. Apps call
`dlopen("/mnt/sdisk/libmmmfp.so")` and `dlsym` four names. **Confirmed**.

| Export | Address | What it does |
|---|---|---|
| `swfdec_open` | 0x50400e68 | Set up heap, frame buffer, event queue. Apps pass 0. Returns a handle. |
| `swfdec_cmd` | 0x50401188 | Command dispatcher (below). |
| `swfdec_push_event` | 0x50400cf8 | Queue one 16-byte input event (touch/key). The queue is a 16-slot ring at 0x50578efc; the player thread takes events with `fp_event_pop` (0x50400d80). |
| `swfdec_close` | 0x50400ef0 | Free everything. Apps first send cmd 2, wait 100 ms, then close. |

`swfdec_cmd` uses a jump table at 0x5050c708. **Confirmed**:

| Cmd | Meaning |
|---|---|
| 1 | PLAY: queue event 17, create the player and the play thread (`fp_play_thread`, 0x50400f38) |
| 2 | STOP: queue event 18, join the thread |
| 3 | SET_FILE: remember the file name |
| 4 | GET_STATUS: write the status to `*param` |
| 9 | Set display mode: reads the SWF header size (`fp_swf_read_header_size`), then `fp_set_display_mode` |
| 0, 5–8, ≥10 | Return −1 (not handled) |

Status values (`mmm_fp_status_t`, from app DWARF, **Confirmed**):
STOPPED 0, PLAYING 1, ERROR 2, PAUSED 3, VOLUME_UP 4, VOLUME_DOWN 5,
ERROR_INVALID_FILE 6, ERROR_NO_FILE 7. Display modes (`video_mode_t`):
EQUAL_SCALE, FULL_SCREEN, ORG_SIZE.

**flash.app** maps its own commands with a jump table at 0x70005e6c.
**Confirmed**:

| flash.app command | Engine calls |
|---|---|
| FP_PLAY | 2, 3, 1 |
| FP_SET_FILE | 3 |
| FP_STOP | 2 |
| FP_PAUSE | 5 |
| FP_CONTINUE | 6 |
| FP_GET_PLAYER_STATUS | 4 |
| FP_SET_PAUSE_KEY | (no engine call) |
| FP_SET_AUDIO | 8 |
| FP_SET_VIDEO | 9 |
| FP_SET_KEYMAP | 10 |
| FP_CLEAR_VOLUME_SETTING | (not handled) |

flash.app's `_proc_gui_msg` turns touch input into
`swfdec_push_event` calls. **Confirmed**.

**emulator.app** also loads libmmmfp for launcher entries with
`Type=FlashGame` (for example `mouse.swf`). Its `emulator_play.c`
functions: `open_flash`, `flash_play` (cmds 2, 3, 1), `flash_pause` (5),
`flash_continue` (6). `onFlashTimer` polls cmd 4; on two of the
status values it sends cmd 12 and posts messages 4039/4040 (**Likely**
the volume up/down statuses and a "clear volume" command). It does not
look up `swfdec_push_event`. **Confirmed** except where marked.

### Odd: most app commands do nothing

The engine answers only 1, 2, 3, 4 and 9. So pause (5), continue (6),
audio (8), key map (10) and emulator.app's cmd 12 all return −1 and
have no effect. **Confirmed** from the jump table. Why is **Unknown**:
the engine may have shipped unfinished, or the features were dropped.

### Game decryption (correction to `ff_fw_emulators.md`)

`ff_fw_emulators.md` says libmmmfp contains the strings
`GameCheckAndDecryptInit` and "HeaderLen is too large". **Those strings
are not in this file** (searched; zero hits). **Confirmed**.

The code is there, though. **Likely** from shape and data:

- The 16-byte game-encryption magic (starting `11 22`, ending `ff 75`)
  is at 0x5055b6ec (file offset 1423204).
- 0x5050ad10 reads it: `GameCheckAndDecryptInit`.
- 0x5050b148 is `GameDecrypt`; 0x5050b1b8 is `GetCRCNumber`.
- Callers: 0x504535b8 (`fp_swf_decrypt_buffer`, logs "encrypted data
  was corrupted!") and 0x504536d8 (`fp_swf_read_header_size`).

cr, dc and dv only reach decryption through `decrypt.so`
(`decryptBuf`). **Confirmed**.

## Unused or odd (summary)

- libmmmdc and libmmmdv are shipped but never loaded. **Confirmed**.
- dc and cr reuse command numbers with different meanings. **Confirmed**.
- cr has commands no app sends (smile detection, file list, file
  locking support, brightness read). **Confirmed** (no call sites).
- The face classifier names an XML file but uses built-in data.
  **Confirmed**.
- `swfdec_cmd` ignores pause, continue, audio, key map and cmd 12.
  **Confirmed**.
- `camera.app` logs `MMM_DV_AI_SET_SOURCE` though it uses cr.
  **Confirmed**.

## Not done yet

- cr face detector and VE hardware driver: internals not named; the
  hardware codec is unknown.
- cr/dv fifo, queue and clock helpers: many still unnamed.
- dc/dv YUV scaling helpers (around 0x4f407128 in dc) not named.
- Exact meaning of the cr commands no app sends, and most dc/dv
  commands (no caller to check against).
- libmmmfp: only the engine layer and vendor additions are named;
  swfdec, GLib and cairo internals are not. GLib and cairo versions are
  unknown. The exact swfdec snapshot (0.9.2 or later) is unknown.
- libc_fs syscalls 0x00060047 / 0x00060048 are still unnamed
  (**Likely** 64-bit seek/tell, as in part A).
- What emulator.app's cmd 12 was meant to do.

## Sources

[1] Wikipedia, "Swfdec" (licence LGPL, release dates, end of
development): https://en.wikipedia.org/wiki/Swfdec

[2] swfdec `COPYING` (GNU LGPL 2.1), tag 0.9.2:
https://raw.githubusercontent.com/freedesktop-unofficial-mirror/swfdec__swfdec/0.9.2/COPYING

[3] swfdec `swfdec/Makefile.am`, tag 0.9.2 (source file list):
https://raw.githubusercontent.com/freedesktop-unofficial-mirror/swfdec__swfdec/0.9.2/swfdec/Makefile.am

[4] The same file at tag 0.8.4, for comparison:
https://raw.githubusercontent.com/freedesktop-unofficial-mirror/swfdec__swfdec/0.8.4/swfdec/Makefile.am

[5] swfdec `swfdec/swfdec_system.c`, tag 0.9.2:
https://raw.githubusercontent.com/freedesktop-unofficial-mirror/swfdec__swfdec/0.9.2/swfdec/swfdec_system.c

[6] swfdec `NEWS`, tag 0.9.2:
https://raw.githubusercontent.com/freedesktop-unofficial-mirror/swfdec__swfdec/0.9.2/NEWS

[7] swfdec `configure.ac`, master:
https://raw.githubusercontent.com/freedesktop-unofficial-mirror/swfdec__swfdec/master/configure.ac

[8] LAME's mpglib (`interface.c`, Debian source):
https://sources.debian.org/src/lame/3.100-6/mpglib/interface.c

[9] A copy of mpglib's `layer3.c` in Wine 0.9.36 (same error messages):
https://goma.googlesource.com/wine/+/refs/tags/wine-0.9.36/dlls/winemp3.acm/layer3.c

[10] "DWL" as the Hantro/VeriSilicon decoder wrapper layer (NXP
community thread showing "DWL Init failed"-style messages):
https://community.nxp.com/t5/i-MX-Processors/Decoder-Initialization-Failed-with-hevcdec-on-i-MX8MP-imx-vpu/m-p/2180387
