# Video and image plugins: avd_*, vd_*, id_*, ipp.so

This note covers the stripped plugin modules in `FWIM` that the video
player engine (`libmmmvp.so`) and the image decoder engine
(`libmmmid.so`) load. It also covers `ipp.so` (syscall MOD 0x1b) and the
Hantro driver `hantro.ko`. The engine side is in
`ff_fw_media_engines_a.md` and `ff_fw_media_engines_b.md`. This note
does not repeat it.

- 8 demuxers: `avd_avi`, `avd_flv`, `avd_mkv`, `avd_mp4`, `avd_mpg`,
  `avd_ogm`, `avd_rm`, `avd_wmv`.
- 14 video decoders: `vd_flv1`, `vd_h263`, `vd_h264`, `vd_misc`,
  `vd_mjpg`, `vd_mpeg`, `vd_msm4`, `vd_rv34`, `vd_rvg2`, `vd_vp3t`,
  `vd_vp6`, `vd_wmv8`, `vd_wmv9`, `vd_xvid`.
- 5 image decoders: `id_bmp`, `id_gif`, `id_jpg`, `id_png`, `id_tif`.
- `ipp.so`: the image post-processing library.

New symbol rows: 346 (in the scratchpad file `video_plugin_symbols.tsv`).
Demuxers have 11 rows each, video decoders 12 each (plus extras for
`vd_misc`, `vd_msm4` and `vd_xvid`), image decoders 13 or 14 each, and
`ipp.so` 13. 296 rows are **Confirmed** and 50 are **Likely**.
Codec-internal functions are not named.

Marks used below: **Confirmed** = read from code or strings.
**Likely** = strong inference. **Unknown** = not worked out.

## Common facts

### How a plugin is found

- Each plugin is an ELF `EXEC` file with the custom `.dlsym`/`.dlstr`
  sections. The only exported name is `get_plugin_info`. **Confirmed**
  for all 27 `avd_`/`vd_`/`id_` plugins.
- `get_plugin_info` takes no arguments. It returns the address of one
  plugin-info struct in `.data`. The engine calls `dlopen`, then
  `dlsym("get_plugin_info")`, then calls it. **Confirmed**.
- Each plugin has one `.ctors` and one `.dtors` entry. Both are empty
  functions that return 0. They sit 0x10 and 0x18 bytes after
  `get_plugin_info`. `.init` calls `crt_run_ctors` and `.fini` calls
  `crt_run_dtors`, as in the other modules. **Confirmed**. These rows
  are named `<plugin>_ctor_stub` and `<plugin>_dtor_stub`.
- Entry points are named `<plugin>_<method>`, for example
  `avd_avi_open`, `vd_h264_decode_data` and `id_png_get_file_info`.

### Hardware helper in every decoder

- Every `vd_` and `id_` plugin has a private copy of the same two
  helpers as `libmmmcr.so`: `dev_hantro_open` (opens `/dev/hantro`,
  "open hantro dev error") and `dev_clk_enable` (enables the HANTRO,
  VE or AE block and sets SRAMI). **Likely** (same strings and layout).
- The helpers are linked into every decoder, even the software ones.
  A decoder uses the Hantro hardware only if something calls
  `dev_clk_enable`. This was checked for all 19 decoders. The result
  is the "HW/SW" column below. **Confirmed**.

## Demuxer interface (`avd_*.so`)

The engine builds the name `"avd_" + extension + ".so"` (see
`demuxer_cmd` in the engine note). The info struct is
`demux_plugin_t`. The engine's own log text names this type and its
`file_extension` and `ex_ops` fields.

| Offset | Field | What it does |
|---|---|---|
| +0 | `char file_extension[8]` | "avi", "flv", "mkv", "mp4", "mpg", "ogm", "rm", "wmv". **Confirmed** |
| +8 | `open(io, media_info)` | Opens the stream. Fills a 1092-byte media-info buffer (codec names, size, time). Returns a handle. **Confirmed** |
| +12 | `parse(handle, packet, buf)` | Reads the next audio or video packet. **Confirmed** |
| +16 | `seek(handle, …)` | Seeks to a time. The engine calls it for its demuxer command 0. **Confirmed** |
| +20 | `dispose(handle)` | Frees the demuxer. Called when the engine closes it. **Confirmed** |
| +24 | `ex_ops(handle, cmd, arg)` | Extra operations. The engine logs "ex_ops SET_TRACK" and "SET_SUBPIC". `avd_avi` prints "set track:%d" for command 0. Command 0 = SET_TRACK, 1 = SET_SUBPIC is **Likely**. `avd_flv` and `avd_wmv` return 0 for everything. |

Some structs (avi, mkv, mp4, mpg, rm) have more data after +28. Its
meaning is **Unknown**.

## Video decoder interface (`vd_*.so`)

The engine builds `"vd_" + codec + ".so"` and checks the struct's name
with `strcmp`. The engine renames the codec "divx" to "xvid" before
loading (**Likely**: its string table has "divx" next to "xvid").

| Offset | Field | What it does |
|---|---|---|
| +0 | `char extension[8]` | Codec name, same as the file name stem. **Confirmed** |
| +8 | `open(…, init_param, fb_port)` | Creates the decoder. Several plugins print "fb_port null" when the frame-buffer port is missing. **Confirmed** |
| +12 | `decode_data(handle, packet)` | Decodes one packet. **Confirmed** |
| +16 | `dispose(handle)` | Frees the decoder. **Confirmed** (the `vd_rvg2` strings "rvdec_open", "rvdec_decode_data", "rvdec_dispose" give the order) |
| +20 | `ex_ops(handle, cmd, arg)` | Extra operations. See below. |

`ex_ops` commands:

- `vd_rv34`: 2 = NORMAL_PLAY, 3 = DISCARD_FRAMES (it prints both
  names). **Confirmed**.
- `vd_xvid`: handles 3 ("DISCARD_FRAMES") and 5. Command 5 is
  **Unknown**.
- `vd_mjpg`: prints "MJPG ex ops closed".
- `vd_h264`: command 4 stores the argument in the handle. Its meaning
  is **Unknown**.
- All the others return 0 and do nothing. **Confirmed**.

## Image decoder interface (`id_*.so`)

`libmmmid` loads `"id_" + type + ".so"`. The info struct is short:

| Offset | Field | What it does |
|---|---|---|
| +0 | `int` | Always 4. Meaning **Unknown** (Likely a version or count). |
| +4 | `char *type` | "bmp", "gif", "jpg", "png", "tif". **Confirmed** |
| +8 | `open(input_ops)` | Returns a decoder object. **Confirmed** |
| +12 | `get_file_info(input, info)` | Fills the file-info result (size and so on). **Confirmed** |

The decoder object starts with four method slots. The engine calls
them. **Confirmed** unless marked.

| Slot | Name | Use |
|---|---|---|
| 0 | `reset` | Called when the engine's restart flag is set. A return of -1 gives engine error 7004. **Likely** name. bmp and tif only check for NULL; jpg returns 0. |
| 1 | `decode(obj, out)` | Decodes into the output image. |
| 2 | `set_option` | Only `id_png` fills it. The engine calls it only for type "png" when the flag from engine command 0x9D is set. **Likely** name. |
| 3 | `dispose` | Called from `mmm_id_close`. |

## Per-plugin table

"HW" = uses the Hantro decoder through `/dev/hantro`. "SW" = software
only. Sizes are file sizes in bytes.

### Demuxers

| Plugin | Size | Format | Based on | Notes |
|---|---|---|---|---|
| `avd_avi` | 46968 | AVI | In-house ("demuxplugin_5003.c"). **Confirmed** | Parses AC3/E-AC3 headers and subtitles. Emits video codec names divx, flv1, h263, h264, misc, mjpg, mpeg, msm4, vc1, vp6, wmv9, xvid. |
| `avd_flv` | 23200 | FLV | In-house ("COMPILED ON Rev.1134"). **Confirmed** | Video: flv1, h264, vp6. |
| `avd_mkv` | 48788 | Matroska | Codec-ID list matches FFmpeg's Matroska codec-tag table [6]. **Likely** FFmpeg-derived (the parser code was not compared). | Emits divx, flv1, h263, h264, mpeg, rv34, wmv9, xvid. |
| `avd_mp4` | 52728 | MP4/MOV/3GP | Source names "aviobuf.c" and "mov.c", and an atom table of the same kind as FFmpeg's MOV parse table [7]. **Likely** FFmpeg-derived. Adds its own "mov_option_box.c" and "movseek.c". | Prints "not support zlib" for compressed `moov`. |
| `avd_mpg` | 41088 | MPEG program stream | In-house ("mpg_plugin.c", "getbits.c"). **Likely** | Detects transport streams and H.264 in PS and refuses them. Only emits "mpeg". |
| `avd_ogm` | 68100 | Ogg (OGM) | liboggz. Its content-type names (Annodex, "fishead" Skeleton, AnxData, CELT and others) match `oggz_auto_codec_ident` [8]. **Confirmed** | Video: divx, vp3t. |
| `avd_rm` | 113672 | RealMedia | Source names "rm_parser.c", "rm_parser_internal.c", "ra_depack_internal.c", "rv_depack_internal.c". These look like RealNetworks' SDK parser. **Unknown** (not checked against any source). | Emits rv34 or rvg2. |
| `avd_wmv` | 36456 | ASF (WMV/WMA) | **Unknown** | Has a "Rits DRM !" message and index handling. Emits divx, h264, misc, mpeg, msm4, vc1, wmv8, wmv9, xvid. |

### Video decoders

| Plugin | Size | Format | Based on | HW/SW | Notes |
|---|---|---|---|---|---|
| `vd_flv1` | 31228 | Sorenson H.263 (FLV1) | In-house ("flv1_src/decode_I_mb.c", "flv1_hantro_rlc.c", "Rev.61"). **Confirmed** | HW | Software bitstream parsing, Hantro in RLC mode. |
| `vd_h263` | 48376 | H.263 | Source names "tmndec.c", "getblk.c", "gethdr.c", "getpic.c", "h263_decoder.c", "hantro_drv.c", "rev.65". The names suggest the public TMN H.263 decoder. **Unknown** (strings not compared with its source). | HW | RLC mode. |
| `vd_h264` | 112984 | H.264 | Hantro H.264 decoder ("h264bsd…" functions, "h264bsd_dpb.c", `H264DecInit`). The message "TRYING TO MARK NON-ALLOCATED IMAGE" is the same as in the published Hantro-derived h264bsd code [5]. **Confirmed** code family. | HW | "h264 open ver 1123". Falls back from RLC to VLC mode. Baseline, main, extended and high profiles. No field or MBAFF pictures. |
| `vd_misc` | 1426512 | Many (see below) | FFmpeg libavcodec 51.44.0. **Confirmed** | SW | See "vd_misc" below. |
| `vd_mjpg` | 33236 | Motion JPEG | Hantro JPEG decoder (`MJPGDecInit`, DWL layer). **Likely** naming. | HW | "MJPG open version 20110302". Prints "thumbnail isn't supported". |
| `vd_mpeg` | 71784 | MPEG-1/2 | Header and block parsing from the MSSG mpeg2decode program ("getvlc.c", "gethdr.c", "getpic.c"; its "invalid Huffman code in Decode_MPEG1_Intra_Block()" message [4]). **Confirmed**. Plus in-house "mpgdec.c", "hantro_drv.c". | HW | RLC mode. "not support resolution >D1 in RLC mode". |
| `vd_msm4` | 67560 | MS-MPEG4 v1/v2/v3 (DivX 3) | Error messages match FFmpeg's msmpeg4.c [3]. **Likely** FFmpeg-derived parsing. | HW | Has a software IDCT too. A mode flag picks software only on chip 5005 with revision 67 or later, but the chip-id helper only returns 5003 or 5009. So the Hantro path is always used. **Confirmed**. |
| `vd_rv34` | 92004 | RealVideo 8/9 (RV30/RV40) | **Unknown** origin. Shares "failed to create decoder frontend"/"backend" messages with `vd_rvg2`. Contains a RealNetworks e-mail credit. | HW | "Rev.343 vlc=%d". "unknow ic type,default GL5009". |
| `vd_rvg2` | 80540 | RealVideo G2 (RV20) | **Unknown** ("rvg2/hivervd.c", "rvdec_plugin.c"). | SW | Prints "HW_PP YV12_to_YV12" but never enables Hantro. |
| `vd_vp3t` | 53360 | Theora / VP3 | libtheora 1.1 ("Xiph.Org libtheora 1.1 20090822 (Thusnelda)" is the vendor string of libtheora 1.1.0 [1]). **Confirmed** | SW | "theora_plugin.c". |
| `vd_vp6` | 131808 | On2 VP6 / VP6F | **Likely** On2's VP6 SDK. It has "Codecs Version : 6.2.9.9" (not checked) and the HMM heap manager ("hmm_base.c" and others) also used in On2's later libvpx [9]. | SW | "vp6_plugin.c". |
| `vd_wmv8` | 130836 | WMV7/WMV8 | **Unknown** ("wmv78" decoder). | SW | "1100-PLUGIN COMPILED ON Aug 22 2011". |
| `vd_wmv9` | 61000 | WMV9 / VC-1 | Hantro VC-1 decoder (`VC1DecDecode`, "VC1DEC_HW_TIMEOUT"). **Likely** naming. | HW | "wmv_plugin.c". |
| `vd_xvid` | 87208 | MPEG-4 Part 2 (Xvid, DivX 4/5) | **Not Xvid.** It is the Hantro MPEG-4 decoder ("mp4decapi.c", "MP4DecApi_internal.c", "StrmDec_*.c", "dwl_x170_linux_irq.c", "MPEG4DecInit# ERROR: DWL Init failed"). **Confirmed** by strings. | HW | "hantro will be used in %s mode". Falls back from VLC to RLC mode. Three unused debug dumpers (see below). |

The Hantro API names (`H264DecInit`, `MPEG4DecInit`, `JpegDecInit`,
`VC1DecDecode`, "DWL") follow the Hantro/VeriSilicon decoder SDK. A
public NXP thread shows `H264DecInit` in Hantro's OpenMAX component [10].
The other names were not found in public source, so the SDK naming is
**Likely**. Hardware use itself is **Confirmed** from the code.

### Image decoders

| Plugin | Size | Format | Based on | HW/SW | Notes |
|---|---|---|---|---|---|
| `id_bmp` | 14944 | BMP | **Unknown** (no identifying strings) | SW | |
| `id_gif` | 19472 | GIF | **Unknown** | SW | "gif plugin: too small display area!!" |
| `id_jpg` | 126284 | JPEG | Hantro JPEG decoder (`JpegDecInit`, DWL). **Likely** naming. Adds EXIF parsing. | HW | Also has a software IDCT path. When it is used is **Unknown**. One unused debug dumper. |
| `id_png` | 43580 | PNG | zlib 1.2.3 inflate with an `id_` prefix (" id_inflate 1.2.3 Copyright 1995-2005 Mark Adler ", the zlib 1.2.3 copyright string with the prefix added [2]). **Confirmed**. No libpng strings; the PNG layer is **Unknown**. | SW | Only plugin with `set_option`. |
| `id_tif` | 45876 | TIFF | Contains libtiff's CCITT fax module names (Fax3Decode1D, Fax3Decode2D, Fax4Decode, Fax3DecodeRLE) [11]. **Likely** libtiff fax code. | SW | |

## vd_misc: a whole libavcodec

- `vd_misc.so` is 1.4 MB because it holds a large part of FFmpeg's
  libavcodec. Two adjacent functions both return 0x332c00. That is
  version 51.44.0 (major 51, minor 44, micro 0). They are named
  `avcodec_version` and `avcodec_build` (**Likely**). libavcodec was
  at 51.40.4 in June 2007 [12], so this copy is from later in 2007.
- `.data` holds about 178 libavcodec `AVCodec` records, starting with
  "mdec" right after the plugin info. They include video, audio,
  subtitle and PCM codecs, encoders as well as decoders. Most can
  never be reached. **Confirmed**.
- The source path in a string ends in
  ".../decoder_plugin_227x_alsp/ffmpeg/libavutil/common.h". The plugin
  layer prints "COMPILED ON Rev.137".
- `vd_misc_open_codec_by_fourcc` (0x53c01044) is the real limit. It
  lower-cases the FOURCC and picks a codec:
  - mp41, mpg4, mp42, mp43: MS-MPEG4 v1/v2/v3.
  - cvid: Cinepak.
  - 3iv2: MPEG-4.
  - svq1, svqi, svq3: Sorenson Video 1 and 3.
  - vp31: VP3.
  - cyuv: Creative YUV.
  - iyuv: raw video.
  - cram and iv32 are listed but refused.
  - Anything else: "vd_misc : unsopported fourcc %s".
  **Confirmed**.
- `vd_misc` is software only. Its `ex_ops` returns 0. It has an extra
  `.dtors` entry (0x53c0f9d8). What it does is **Unknown**.

## ipp.so: image post-processing (MOD 0x1b)

- `ipp.so` is not a `get_plugin_info` plugin. Its constructor
  `ipp_module_init` (0x54800020) dlopens `libalc.so` and installs the
  API table 0x54812018 into syscall slot 26 (MOD 0x1b). **Confirmed**.
- API table: `ipp_open` (0x5480b5f0, syscall 0x001b0000), `ipp_cmd`
  (0x5480b640, 0x001b0001), `ipp_close` (0x5480d6b8, 0x001b0002).
  The apps reach them through the `id_ipp_open`/`id_ipp_cmd`/
  `id_ipp_close` stubs. **Confirmed**.
- `ipp_cmd(handle, cmd, param)`. `param` points to an input and an
  output image. The command values come from `photo.app`'s debug info
  (`mmm_ipp_cmd_t`). **Confirmed**.

| cmd | Name | Handler |
|---|---|---|
| 0 | MMM_ID_UP_DOWN | mirror (shared with 1) |
| 1 | MMM_ID_LEFT_RIGHT | mirror |
| 2 | MMM_ID_LEFT90 | rotate (shared with 3, 4; uses the scaler) |
| 3 | MMM_ID_RIGHT90 | rotate |
| 4 | MMM_ID_R180 | rotate |
| 5 | MMM_ID_ZOOM | `ipp_image_scaler` 0x54808788 (zoom in = 0, out = 1) |
| 6 | MMM_ID_MOVE | `ipp_move` 0x5480b038 |
| 7 | MMM_ID_COLORSPACE | `ipp_colorspace_convert` 0x54807518 |

- `photo.app`, `music.app`, `camera.app`, `anim_on.app` and
  `anim_off.app` dlopen `ipp.so` and use it, mostly command 5.
  **Confirmed**.
- This is the same code as the dead image-transform block in
  `libmmmvp.so`. `ipp_cmd` matches `ipp_process_unused` (0x4e812c38)
  in all 200 words. The colour-space, scaler and move functions also
  match. The 32 KB of `.data` tables match the dead tables in
  `libmmmid.so` (32772 of 32784 bytes). So the engines carry a stale
  copy of `ipp.so`. **Confirmed**.

## hantro.ko

- A 4.9 KB kernel module. It registers the misc device "hantro" and
  the interrupt handler "hantro_isr". It uses µC/OS semaphores to wait
  for the decoder interrupt. **Confirmed**.
- ioctls 0x101, 0x102 and 0x1000. The register block is at 0xb02d0000
  (**Likely**). It prints "ic type GL%d" and defaults to 5009.
  Exact ioctl meanings are **Unknown**.

## Unused and odd items

- `ipp.so` has two functions nothing calls: `ipp_video_scaler_unused`
  (0x5480e6d0, "scaler param err"; 38 of its first 40 words match the
  live `video_scaler` in `libmmmvp`) and 0x5480db10. **Confirmed**.
- `vd_xvid` has three unused debug functions: a stream dumper to
  `/mnt/disk0/strm.raw` (0x53c0de60), a hex dumper (0x53c0dee0), and a
  frame dumper to `/mnt/disk0/227a.yuv` (0x53c0e040). `id_jpg` has an
  unused dumper to `/mnt/disk0/jpg0%d.yuvsemi420` (0x54c02ba4). No code
  or data refers to them. **Confirmed**.
- `vd_xvid` is named after Xvid but holds Hantro's MPEG-4 decoder.
- `vd_msm4` logs "unknow ic %d, default software decoder", but its mode
  flag can never select software. **Confirmed**.
- `vd_rvg2` prints a Hantro post-processor message but is software.
- Every software decoder carries the unused Hantro helpers.
- `vd_misc` carries about 178 libavcodec codecs, including encoders,
  but its FOURCC map reaches about 10.
- `avd_avi` and `avd_wmv` can report the video codec "vc1". There is no
  `vd_vc1.so`, and `libmmmvp` has no "vc1" string to rename it. Such
  files would Likely fail to find a decoder. **Likely**.
- The "mp4v" name in `avd_mkv`/`avd_mp4` data has no matching plugin.
  Whether it is ever reported is **Unknown**.
- The engine's format-detection list has no RealMedia entry. How
  `avd_rm` gets chosen is **Unknown**.
- Every format with a demuxer has at least one decoder, and every
  decoder is named by at least one demuxer. **Confirmed** from strings.
- `libmmmid` lists the type "ipp" but there is no `id_ipp.so` (already
  in `ff_fw_unused.md`).

## Not done yet

- Codec internals are not named (bitstream readers, IDCT, motion
  compensation, Hantro register setup).
- `avd_mkv`, `avd_mp4` and `vd_msm4` were matched to FFmpeg by strings
  and tables only, not by code comparison.
- Origins of `avd_rm`, `avd_wmv`, `vd_rv34`, `vd_rvg2`, `vd_wmv8`,
  `vd_h263`, `id_bmp`, `id_gif` and the PNG layer of `id_png`.
- `vd_vp6` "Codecs Version : 6.2.9.9" was not checked against On2 docs.
- `vd_xvid` ex_ops command 5, `vd_h264` ex_ops command 4, the int 4 at
  the start of the image plugin info, and the extra data after the
  demuxer structs.
- When `id_jpg` uses its software IDCT instead of the hardware.
- `hantro.ko` ioctl meanings.
- `ipp.so` mirror/rotate internals and the unused function 0x5480db10.

## Sources

[1] libtheora 1.1.0, lib/internal.h (`OC_VENDOR_STRING`):
https://raw.githubusercontent.com/xiph/theora/v1.1.0/lib/internal.h

[2] zlib 1.2.3, inftrees.c (`inflate_copyright`):
https://raw.githubusercontent.com/madler/zlib/v1.2.3/inftrees.c

[3] FFmpeg n0.8, libavcodec/msmpeg4.c (error messages):
https://raw.githubusercontent.com/FFmpeg/FFmpeg/n0.8/libavcodec/msmpeg4.c

[4] MSSG mpeg2decode getblk.c (MediaBench copy in the LLVM test suite):
https://llvm.googlesource.com/llvm-test-suite/+/195afe069d3e2ba1a1bd352d6f44ddf318201371/MultiSource/Benchmarks/mediabench/mpeg2/mpeg2dec/getblk.c

[5] h264bsd_dpb.c (Hantro-derived H.264 decoder, Apache-2.0, as shipped
in the Broadway player):
https://cdn.jsdelivr.net/npm/broadway-player@0.1.1/Decoder/src/h264bsd_dpb.c

[6] FFmpeg n0.8, libavformat/matroska.c (`ff_mkv_codec_tags`):
https://raw.githubusercontent.com/FFmpeg/FFmpeg/n0.8/libavformat/matroska.c

[7] FFmpeg n0.8, libavformat/mov.c (`mov_default_parse_table`):
https://raw.githubusercontent.com/FFmpeg/FFmpeg/n0.8/libavformat/mov.c

[8] liboggz, src/liboggz/oggz_auto.c (`oggz_auto_codec_ident`):
https://raw.githubusercontent.com/kfish/liboggz/master/src/liboggz/oggz_auto.c

[9] libvpx v0.9.0, vpx_mem/memory_manager (HMM heap manager):
https://raw.githubusercontent.com/webmproject/libvpx/v0.9.0/vpx_mem/memory_manager/hmm_base.c
and
https://raw.githubusercontent.com/webmproject/libvpx/v0.9.0/vpx_mem/memory_manager/hmm_dflt_abort.c

[10] NXP community, "imx8mqevk linux OpenMax H.264 decoder component
transition state" (log shows `H264DecInit` in Hantro's decoder):
https://community.nxp.com/t5/i-MX-Processors/imx8mqevk-linux-OpenMax-H-264-decoder-component-transition-state/m-p/869784

[11] libtiff v4.0.0, libtiff/tif_fax3.c (module names):
https://gitlab.com/libtiff/libtiff/-/raw/v4.0.0/libtiff/tif_fax3.c

[12] ffmpeg-cvslog, June 2007 (libavcodec version bump to 51.40.4):
https://ffmpeg.org/pipermail/ffmpeg-cvslog/2007-June/008384.html
