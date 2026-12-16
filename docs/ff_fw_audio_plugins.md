# Audio plugins: ad*.so, ap*.so, ae*.so, libalc.so, libsound.so

This note covers the plugin side of the audio engines. The engine side
(libmmmmp, libmmmmr, libmmmvp) is in `ff_fw_media_engines_a.md`.

The modules, all stripped, all from `FWIM`:

- 16 audio decoders `ad*.so` (load address 0x53000000).
- 15 audio parsers `ap*.so` (load address 0x53400000). `apconfig.so` is
  not a parser. It is the settings library and is not covered here.
- 3 audio encoders `ae*.so` (load address 0x53800000).
- `libalc.so` (MOD 0x16) and `libsound.so` (MOD 0x15).

New symbol rows: 480 (decoders 224, parsers 180, encoders 33,
`libalc.so` 29, `libsound.so` 14). Of these, 408 are **Confirmed** and 72
are **Likely**.

Marks used below: **Confirmed** = read from code, strings or tables.
**Likely** = strong inference. **Unknown** = not worked out.

## How an engine finds a plugin

- Each plugin is a small ELF EXEC file with no dynamic section. It has a
  private export table: section `.dlsym` holds one 8-byte entry
  (function address, name address), and `.dlstr` holds the name
  `get_plugin_info`. **Confirmed** for all 34 plugins. This is the only
  exported symbol.
- The engine builds a file name (`"ad"`/`"ap"` + format + `".so"`, or the
  encoder name from the record mode), calls `dlopen`, then
  `dlsym("get_plugin_info")`, then calls it. **Confirmed** in libmmmmp
  (`audio_decoder_cmd`, `music_parser_cmd`) and libmmmmr
  (`audio_encoder_cmd`).
- `get_plugin_info()` takes no arguments. It is two instructions long and
  returns the address of a static plugin info struct in `.data`.
  **Confirmed**.
- `.ctors` and `.dtors` each hold one function that only returns 0. So
  loading a plugin runs no code of its own. **Confirmed** for all 34.
  `.init`/`.fini` call the usual `crt_run_ctors`/`crt_run_dtors`.
- Plugins use `libalc.so` through syscall stubs `0x0016xxxx` (malloc,
  free, memcpy, memset, printf). **Confirmed** (the stubs are in every
  listing).

### Plugin info struct

All three kinds start with `char name[8]`, then function pointers.
**Confirmed** from the engines' call offsets and, where the plugin logs
its own function names, from those names.

| Offset | Decoder (`ad`) | Parser (`ap`) | Encoder (`ae`) |
|---|---|---|---|
| +0 | `name[8]` | `name[8]` | `name[8]` |
| +8 | `ad_open` | `ap_open` | `ae_open` |
| +12 | `ad_frame_decode` | `ap_read_headers` | `ae_get_info` |
| +16 | `ad_ex_ops` | `ap_get_chunk` | `ae_get_header` |
| +20 | `ad_dispose` | `ap_seek` | `ae_encode_frame` |
| +24 | | `ap_ex_ops` | `ae_dispose` |
| +28 | | `ap_dispose` | |

The role names come from the plugins' own log text: for example
`flac_open`, `flac_frame_decode`, `flac_ex_ops`, `flac_dispose` (adFLAC),
`flac_parser_read_headers`, `flac_getchunk`, `flac_seek` (apFLAC),
`wmalsl_*` (adWMALSL, apWMALSL), and "header_buf / header_len",
"chunk_size / samples_per_frame" in libmmmmr's encoder code. The symbol
file uses the same generic names in every plugin (`ad_open`,
`ap_seek`, ...), so they can be compared across modules.

### Decoder entries

| Entry | Called as | What it does |
|---|---|---|
| `ad_open` | `open(p)`, where `p` is the word at offset 16 of the stream-info block | Makes a decoder instance. NULL means failure ("open decoder fail"). |
| `ad_frame_decode` | `(handle, buf, len, pcm_out, &used)` | Decodes one chunk. Negative = error. The PCM block goes to `mmm_ao_data`. |
| `ad_ex_ops` | `(handle, cmd, arg)` | Extra operations (see below). |
| `ad_dispose` | `(handle)` | Frees the instance. |

Decoder `ex_ops` commands. Numbers are `0x4558xx` (ASCII "EX"):

| Cmd | Name | Notes |
|---|---|---|
| 0x455802 | `EX_OPS_CHUNK_RESET` | Name from log text in adAIFF and adMPC. Drops decoder state, for example after a seek. libmmmmp sends it when it resets the decoder, and after a failed `frame_decode` (up to 100 times in a row). **Confirmed**. |
| 0x455801 | set output mode | libmmmmp asks `mmm_ao_cmd(0x4d414f43)` for a value and passes it on. Only adAC3 and adDTS store it; adAC3 logs "outmode erro". Name **Likely**. |

adAMR, adCOOK and adPCM have an empty `ex_ops` (returns 0).
**Confirmed**.

Special cases in libmmmmp (**Confirmed**): a decoder whose info name is
`"WMA"` (adWMASTD) gets no retry after a decode error. For `"DTS"` and
`"AC3"` the engine puts 528 or 512 into the audio-out setup block it
sends with `mmm_ao_cmd(0x4d414f01)`; other formats get 0. What this value
means is **Unknown**.

### Parser entries

| Entry | What it does |
|---|---|
| `ap_open` | Makes a parser instance on the engine's input object. |
| `ap_read_headers` | Reads the file header and fills the stream-info struct. Its first field is the **decoder** name, which the engine turns into `"ad" + name + ".so"`. For example apWAV writes `"PCM"`, apWMA writes `"WMASTD"`, `"WMAPRO"`, `"WMALSL"`, `"ACELP"` or `"MP3"`. **Confirmed**. |
| `ap_get_chunk` | `(handle, buf, &len)`: next compressed chunk. libmmmmp treats a return of 1 as a special case (**Likely** end of file). |
| `ap_seek` | `(handle, time, mode, &result)`. libmmmmp uses mode 0 and 1. |
| `ap_ex_ops` | Does nothing in every parser (returns 0, or logs "not support this command"). No call through this slot was found in libmmmmp. **Likely** unused. |
| `ap_dispose` | Frees the instance. |

Only libmmmmp loads parsers. libmmmvp uses its own `avd_*.so` demuxers and
only shares the decoders. **Confirmed**.

### Encoder entries

| Entry | What it does |
|---|---|
| `ae_open` | `open(&params)`. Makes an encoder from the record settings. aeWMA refuses rates other than 44100 ("WMA ENC param ERROR: sample_rate"). |
| `ae_get_info` | Fills 4 words. libmmmmr prints two of them as "chunk_size" and "samples_per_frame". |
| `ae_encode_frame` | `(handle, pcm, len, &out_len)`: encodes one PCM block. |
| `ae_get_header` | `(handle, &buf, &len)`. libmmmmr writes this at file offset 0 when recording stops. aeWAV builds a `RIFF`/`WAVE` header. aeMP3 returns length 0 (no Xing/LAME header is written). |
| `ae_dispose` | Frees the instance. |

The `0x4145xx` encoder commands in `ff_fw_media_engines_a.md` are
libmmmmr's own internal commands, not plugin commands. The plugins
themselves only have the five entries. **Confirmed**.

### Shared hardware helper ("DEV_ADDR")

Every decoder links the same small helper. It opens `/dev/hantro`, maps
registers, and has "enable AE" / "enable VE", "disable AE" / "disable
VE", "reset hantro" and `SRAMI_CTL` messages. It is named
`dev_mapper_open`, `dev_mapper_close`, `dev_enable`, `dev_disable` in the
symbol file (**Likely** names). In adMP3 a setup function at 0x53006bb8
opens the mapper and enables a device; it is called from three places.
**Confirmed**. What the "AE" block does for audio is **Unknown**.
Debug leftovers in this helper: "WARNING: reset no implement yet" and
"pls use dev_clk_enable(xx) first".

## Decoders (ad*.so)

| Plugin | Size | Info name | Format | Based on | Entry (open / decode / ex_ops / dispose) | Notes |
|---|---|---|---|---|---|---|
| adAAC | 174080 | AAC | AAC-LC with SBR and PS | **Confirmed** Helix AAC decoder (RealNetworks) [3]: `AACInitDecoder`, `aacdec.c`, `huffman.c`, `DecodeSpectrumLong`/`Short`. PS part **Likely** from FAAD2 (`ps_dec.c`, `hybrid_init`) [4]. Wrapper `aacplusdec_lib.c`. | 0x530005c0 / 0x53000750 / 0x53000c58 / 0x53000d28 | LC only; MAIN gives "this MAIN profile may cause erro". |
| adAC3 | 69488 | AC3 | Dolby AC-3 | **Unknown**. Names `xdcall`, `bsi_d`, `Mants_d.c`; wrapper `ac3dec_lib.c`. Not matched to any public source. | 0x53004418 / 0x530044b0 / 0x53004a78 / 0x53004af0 | Handles ex_ops 0x455801 and 0x455802. |
| adACELP | 48196 | ACELP | ACELP.net (RealAudio `sipr` [9], ASF tag 0x0130) | Proprietary; **Unknown** source. Wrapper `acelpdec_lib.c`. | 0x53000630 / 0x53000738 / 0x53000888 / 0x530008b0 | Fed by apRMA and apWMA. |
| adAIFF | 18284 | AIFF | AIFF/AIFC PCM and IMA4 | Vendor code (`aifdec_lib.c`). Contains the standard IMA ADPCM step table. | 0x530000b0 / 0x53000318 / 0x53000418 / 0x53000020 | Logs "EX_OPS_CHUNK_RESET". |
| adAMR | 95288 | AMR | AMR-NB | **Confirmed** 3GPP TS 26.073 fixed-point reference C code [5]: "Decoder_amr_init: can not malloc state structure" (here "m_malloc"), "Division Error var1=%d  var2=%d", and the same `*_init`/`*_reset` module names. | 0x530008a0 / 0x530008f8 / 0x53000d60 / 0x53000d40 | Empty ex_ops. No AMR-WB decoder (see Odd). |
| adAPE | 32164 | APE | Monkey's Audio | Vendor code (`apedec_lib.c`); **Unknown** base. | 0x53002790 / 0x530028f0 / 0x530033c0 / 0x530033e8 | Version 3.95 and later only. |
| adCOOK | 84432 | COOK | RealAudio Cook | Proprietary codec; **Unknown** source. Wrapper `rmdec_lib.c`, file `gainctrl.c`. Shares about 28 KB of constant tables (and more small ones) byte-for-byte with adAAC. **Confirmed** (byte compare). | 0x53002d30 / 0x53002bd0 / 0x53002d20 / 0x53002d28 | Empty ex_ops. |
| adDTS | 136836 | DTS | DTS Coherent Acoustics core | **Unknown**. Has the DTS spec tables (ADPCM codebook as int16, 512-tap FIR in Q31 fixed point, scale factors). Log text "dtsdec_open", `interface.c`, "%i samples in DTS frame not supported". The messages are not in libdca 0.0.5 [8]. | 0x53000d78 / 0x53000f10 / 0x53001440 / 0x53001460 | ex_ops handles only 0x455801. |
| adFLAC | 33620 | FLAC | FLAC | **Likely** libFLAC [6]: log text names libFLAC's internal `read_callback_` and `error_callback_`; CRC-8 and CRC-16 tables equal libFLAC's. Wrapper `flac_frame_decoder.c`. | 0x53002220 / 0x53001d70 / 0x53002058 / 0x53002088 | |
| adMP3 | 102020 | MP3 | MPEG audio | **Confirmed** mpglib (as shipped with LAME) [1]: "mpglib: wordpointer trashed", "fatal error.  MAXFRAMESIZE not large enough.", "big_values too large!", "Blocktype == 0 and window-switching == 1 not allowed.", "Sorry, layer %d not supported", "Stream error". | 0x530008b8 / 0x530009e8 / 0x53001b70 / 0x53000850 | Uses the AE hardware helper. |
| adMPC | 35600 | MPC | Musepack SV7 | **Unknown** base (`interface.c`). | 0x530000c8 / 0x53000180 / 0x530003d8 / 0x53000480 | |
| adOGG | 100088 | OGG | Ogg Vorbis | **Likely** Tremor-derived [7]: the 256-entry integer floor table equals Tremor's `FLOOR_fromdB_LOOKUP`. Tremor's window and MDCT tables are not present in the same form, so it may be modified. | 0x53005c48 / 0x53005f08 / 0x530061b8 / 0x53006180 | |
| adPCM | 19096 | PCM | WAV PCM, MS ADPCM, IMA ADPCM | Vendor code (`msadpcm.c`). Contains the standard MS ADPCM adaptation table and IMA step table. | 0x53000b48 / 0x53000898 / 0x53000a78 / 0x53000a80 | Loaded for `.wav` (apWAV says "PCM"). Empty ex_ops. |
| adWMALSL | 68208 | WMALSL | WMA Lossless | Proprietary; **Unknown** source. Names such as `WMAFileCBGetData`. | 0x5300ad00 / 0x5300a980 / 0x5300aba0 / 0x5300ac38 | |
| adWMAPRO | 493176 | WMAPRO | WMA Pro | Proprietary; **Unknown** source. Log text "Coding FEX", "Recon  FEX", "BASEPLUS". Shares about 31 KB of `.data` tables byte-for-byte with adWMASTD. | 0x53055ac0 / 0x53055708 / 0x53055908 / 0x530559d0 | Largest module here. |
| adWMASTD | 157780 | WMA | WMA v1/v2 | Proprietary; **Unknown** source. | 0x53002a40 / 0x53002b98 / 0x53002d48 / 0x53002a10 | Info name is "WMA", not "WMASTD" (see Odd). |

## Parsers (ap*.so)

| Plugin | Size | Info name | Reads | Decoder it names | Entry (open / read_headers / get_chunk / seek / ex_ops / dispose) | Notes |
|---|---|---|---|---|---|---|
| apAAC | 7648 | AAC | ADTS, MP4 (`mp4a`), ID3 skip | AAC | 0x534003f8 / 0x53400450 / 0x534011a0 / 0x53401390 / 0x53401630 / 0x53401638 | ADIF: "ADIF not support yet". `aacpluspar_lib.c`. |
| apAC3 | 9848 | AC3 | raw AC-3 | AC3 | 0x53400810 / 0x53400880 / 0x53400c50 / 0x53400de0 / 0x53401038 / 0x53401040 | `ac3par_lib.c`. |
| apAIFF | 12624 | AIFF | AIFF/AIFC (NONE, sowt, ulaw, alaw, ima4) | AIFF | 0x53400020 / 0x5340008c / 0x5340073c / 0x534008bc / 0x53400bc4 / 0x53400b7c | `aifpar_lib.c`. |
| apAMR | 3156 | AMR | `#!AMR` and `#!AMR-WB` | AMR or AWB | 0x53400090 / 0x534000e8 / 0x53400490 / 0x534004e0 / 0x534006a0 / 0x53400698 | AMR-WB names a decoder that does not exist (see Odd). |
| apAPE | 9220 | APE | Monkey's Audio (`MAC `) | APE | 0x53400788 / 0x53400840 / 0x53400cb8 / 0x53400ff0 / 0x534013c8 / 0x534013d0 | Refuses versions below 3950 and the "extra high" and "insane" levels. |
| apDTS | 6984 | DTS | raw DTS | DTS | 0x53400b60 / 0x534004c8 / 0x53400020 / 0x534000f0 / 0x53400b50 / 0x53400b58 | No strings at all. |
| apFLAC | 13532 | FLAC | native FLAC | FLAC | 0x53401f38 / 0x534002d8 / 0x53400ed8 / 0x53401340 / 0x53401e70 / 0x53401ea0 | `flac_parser.c`; refuses some channel modes, block sizes and rates. |
| apMP3 | 14460 | MP3 | MPEG audio, Xing/Info/VBRI headers, ID3v2 | MP3 | 0x53400ce8 / 0x53400d40 / 0x53402608 / 0x53401da0 / 0x534027b0 / 0x534027b8 | Has mpglib header messages [1] and mpg123's ID3 message "Bad tag length (not synchsafe) ... You got a bad ID3 tag here." [2]. **Confirmed**. |
| apMPC | 8316 | MPC | Musepack | MPC | 0x53400ff8 / 0x53400020 / 0x534006d8 / 0x53400a08 / 0x534005e0 / 0x53400f50 | SV7 only: refuses SV4–6, SV8 and "stream version 7 extension". |
| apOGG | 15988 | OGG | Ogg (Vorbis) | OGG | 0x53400020 / 0x534000a0 / 0x53400830 / 0x53400ad8 / 0x53401180 / 0x53401110 | |
| apRMA | 11440 | RMA | RealMedia (`.RMF`, `MDPR`) | COOK (`cook`), ACELP (`sipr`), AAC (`raac`/`racp`), AC3 (`dnet`) | 0x53400220 / 0x53400278 / 0x534013d0 / 0x53401d90 / 0x534023e0 / 0x534023e8 | FourCCs **Confirmed** from immediates. `rmpar_lib.c`. |
| apWAV | 5648 | WAV | RIFF WAVE | PCM | 0x53400548 / 0x53400150 / 0x53400020 / 0x534005b8 / 0x53400520 / 0x53400528 | `wav_head.c`. |
| apWMA | 28436 | WMA | ASF | 0x0160/0x0161 → WMASTD, 0x0162 → WMAPRO, 0x0163 → WMALSL, 0x0130 → ACELP, 0x0055 → MP3 | 0x53400dc8 / 0x534009c0 / 0x53400020 / 0x53400530 / 0x53400e20 / 0x53400d68 | Tag mapping **Confirmed** from code. 0x0055 is MPEG Layer 3 [10]; the others are **Likely** WMA v1, v2, Pro, Lossless and ACELP.net by common use. Refuses DRM files ("This is DRM file!!"). |
| apWMALSL | 13892 | WMALSL | ASF, lossless only | WMALSL | 0x534022c0 / 0x534016a0 / 0x53401a40 / 0x53401c68 / 0x534021f8 / 0x53402228 | Unused (see Odd). |
| apWMAPRO | 24532 | WMAPRO | ASF | WMAPRO | 0x53400a80 / 0x53400828 / 0x53400020 / 0x53400320 / 0x53400ad8 / 0x53400a20 | Unused (see Odd). |

## Encoders (ae*.so)

| Plugin | Size | Info name | Format | Based on | Entry (open / get_info / get_header / encode_frame / dispose) | Notes |
|---|---|---|---|---|---|---|
| aeMP3 | 50172 | MP3 | MPEG-1/2 Layer 3 | **Unknown**. No strings besides `get_plugin_info`. | 0x53801d78 / 0x53801d30 / 0x53801d50 / 0x53801c90 / 0x53801d60 | Writes no header. |
| aeWAV | 4308 | WAV | PCM and IMA ADPCM WAV | Vendor code (`mux.c`). Contains the standard IMA step table. | 0x53800728 / 0x53800510 / 0x53800538 / 0x538004a0 / 0x538006a0 | Used for record modes 0 (PCM) and 1 (ADPCM). |
| aeWMA | 184748 | WMA | WMA | Proprietary; **Unknown** source. Files `msaudio.c`, `enc_init.c`, `quantization.c`, `transient.c`, `threadcontrol.c`, `buffercontrol.c`. | 0x53816308 / 0x538164d0 / 0x53816200 / 0x538160c0 / 0x538162c0 | 44100 Hz only. 0.7 MB of `.bss`. |

## libalc.so (MOD 0x16)

A small utility library. Its constructor calls `api_install(21,
0x4e002018)`; slot 21 is MOD 0x16. **Confirmed**. It has no strings
except printf digit tables and `<NULL>`. Names below match the stub
names already used for other modules.

| Slot | Syscall | Address | Name | What it does |
|---|---|---|---|---|
| 0 | 0x00160000 | 0x4e0000a0 | `alc_malloc` | malloc (size rounded up to 4); falls back to `sys_mem_allocate(size, 17)`. |
| 1 | 0x00160001 | 0x4e000110 | `alc_free` | `sys_mem_free`; libc `free` if that fails. |
| 2 | 0x00160002 | 0x4e000150 | `alc_phys_malloc_t18` | `sys_mem_allocate(size, 18)`; physical address (syscall 0x00010074) stored through the 2nd argument. |
| 3 | 0x00160003 | 0x4e0001a0 | `alc_phys_free_t18` | `sys_mem_free`. |
| 4 | 0x00160004 | 0x4e0001c0 | `alc_phys_malloc_t10` | Same with memory type 10. |
| 5 | 0x00160005 | 0x4e000210 | `alc_phys_free_t10` | `sys_mem_free`. |
| 6 | 0x00160006 | 0x4e000230 | `alc_phys_malloc_t6` | Type 6; the address masked to 0x0fffffff is stored through the 2nd argument. |
| 7 | 0x00160007 | 0x4e000268 | `alc_phys_free_t6` | `sys_mem_free`. |
| 8 | 0x00160008 | 0x4e000288 | `alc_virt_to_phys` | Jumps to syscall 0x00010074. |
| 9 | 0x00160009 | 0x4e000020 | `alc_dummy_09` | Debug print, compiled out (returns 0). |
| 10 | 0x0016000a | 0x4e0002c0 | `alc_dummy_0a` | Returns a 64-bit 0 (timer stub). |
| 11 | 0x0016000b | 0x4e000290 | `alc_get_chip_id` | `get_ic_type() | get_ic_version() << 8`. |
| 12 | 0x0016000c | 0x4e000088 | `alc_dummy_0c` | Debug print, compiled out. |
| 13 | 0x0016000d | 0x4e0002d0 | `alc_memcpy` | Jumps to a prefetching memcpy (0x4e000f00). |
| 14 | 0x0016000e | 0x4e0002d8 | `alc_memset` | Jumps to memset (0x4e001100). |
| 15 | 0x0016000f | 0x4e0002e0 | `alc_hexdump` | Prints words, 8 per line. |
| 16 | 0x00160010 | 0x4e000398 | `alc_msleep` | Milliseconds to `nanosleep`. |
| 17 | 0x00160011 | 0x4e000038 | `alc_printf` | Formats into a 1 KB buffer, then `printf`. |

All **Confirmed** from the code. This upgrades the **Likely** list in
`ff_fw_media_engines_a.md`. Also named: `alc_module_init`/`exit`, the
formatter (`alc_vsnprintf`, `alc_vformat`, `alc_format_number`,
`alc_skip_atoi`, **Likely**), `memcpy`, `memset`.

## libsound.so (MOD 0x15)

Audio in and audio out. The constructor (`mmm_entry.c`) does
`dlopen("libalc.so")`, then `api_install(20, 0x4e412068)`; slot 20 is MOD
0x15. **Confirmed**.

| Slot | Syscall | Address | Name | Source file / evidence |
|---|---|---|---|---|
| 0 | 0x00150000 | 0x4e400908 | `mmm_ai_open` | `audioin.c`; opens `/dev/sound`, shared memory `/.audioin_shm`. |
| 1 | 0x00150001 | 0x4e400148 | `mmm_ai_cmd` | `audioin.c`; 65-entry switch on `cmd - 0x4d414901` ("MAI"). |
| 2 | 0x00150002 | 0x4e4005e8 | `mmm_ai_data` | `audioin.c`; "read error". Name **Likely** (not in `ff_fw_syscall_names.tsv`). |
| 3 | 0x00150003 | 0x4e4007d0 | `mmm_ai_close` | `audioin.c`. |
| 4 | 0x00150004 | 0x4e402da0 | `mmm_ao_open` | `audiout.c`; `/dev/sound`, `/.audiout_shm`, `/.audiout_sem`; one shared output for all processes ("first process", "all process terminated"). |
| 5 | 0x00150005 | 0x4e401980 | `mmm_ao_cmd` | `audiout.c`; 72-entry switch on `cmd - 0x4d414f01` ("MAO"); "cmd %#X does not exist". |
| 6 | 0x00150006 | 0x4e402530 | `mmm_ao_data` | `audiout.c`; writes PCM, can mix at another sample rate. |
| 7 | 0x00150007 | 0x4e402b18 | `mmm_ao_close` | `audiout.c`. |

Names 0, 1, 3–7 **Confirmed** (syscall names file plus table order).

Other parts of libsound (not broken into functions):

- A key-tone player thread ("keytone thread stop", "file end, loop").
- Audio post-processing: EQ and spectrum (apps use `MMM_AO_SET_EQBAND`,
  `MMM_AO_SET_EQHW`, `MMM_AO_SET_SPECTRUM`, volume and fade commands;
  names from `msg_serv.app` log text), a downmixer ("downmix malloc
  fail"), a resampler ("unsupport freq"), HDMI output (`/dev/hdmi`) and
  `/dev/snd_cfg` ("setup_audiopp err").
- A "vps" effect gated by an IC check: `vps_oem_feature_check`
  (0x4e40a530) insmods `/mnt/sdisk/oem.ko`, calls `get_oem_feature`
  with 0x1001 and removes the module. This is the same check and feature
  number as `swfdec_id_check` in libmmmfp. **Confirmed**.
- One mpglib-style message, "Fatal error! tried to read past mp buffer"
  [1], but no mpglib tables. What uses it is **Unknown**.

## Unused and odd

| Item | What | Mark |
|---|---|---|
| apWMALSL.so, apWMAPRO.so | No module or app names them. libmmmmp loads `"ap" + format`, and the format detector only gives `"WMA"`, so apWMA.so handles all ASF audio. These two are never loaded. | **Likely** (the detector in libminfo is not fully analysed) |
| AMR-WB | apAMR accepts `#!AMR-WB`, sets 16000 Hz and names the decoder `"AWB"`. There is no `adAWB.so`, so AMR-WB files fail at decoder load. | **Confirmed** |
| ALAC, SPX, AA | The format detector has these names, but there is no `apALAC`/`apSPX`/`apAA` parser (and no decoder). | **Likely** |
| AAC recording | libmmmmr can ask for `aeAAC.so`, which does not exist (already noted in `ff_fw_media_engines_a.md`). | **Confirmed** |
| adWMASTD name | Its info name is `"WMA"`, but the parser names it `"WMASTD"`. libmmmmp compares the loaded decoder's name with the wanted one, so it never reuses adWMASTD and reloads it every time. Harmless. | **Confirmed** mismatch, effect **Likely** |
| RealAudio | apRMA has no seek for some streams ("RA(ac3) not support seek type") and stops on `sipr` versions it does not know. "SIPR PARSER END" is a log message, not a separate decoder. | **Confirmed** |
| Parser `ex_ops` | A dead slot in all 15 parsers. | **Likely** |
| Decoder AE helper | "reset no implement yet" in every decoder. | **Confirmed** |
| Spelling leftovers | "surpport", "erro", "upexpected", "errror", "SET_DIGTAL" (engine). Debug `printf` calls through libalc slots 9 and 12 do nothing. | **Confirmed** |
| `adWAV.so` | libmmmvp lists `WAV` as an audio codec but copies `"PCM"` over it before loading, so no `adWAV.so` is needed. | **Confirmed** |

## Not done yet

- Codec internals are not named (only entries, the hardware helper and
  the libalc/libsound APIs).
- The stream-info struct that `ap_read_headers` fills and `ad_open`
  reads: only the name field and the `+16` codec-data pointer are known.
- The encoder `get_info` words other than chunk size and samples per
  frame; `ae_open` parameter layout.
- `mmm_ao_cmd` (72) and `mmm_ai_cmd` (65) command numbers are not mapped
  to names.
- What the "AE" hardware block does, and which decoders really use it at
  run time.
- Base libraries of adAC3, adAPE, adCOOK, adDTS, adMPC, aeMP3, and the
  WMA and ACELP code. No matching public source was found.
- libsound post-processing, key-tone player and resampler are not split
  into functions.
- Confirm the format detector (`libminfo.so` `format_check`) output list
  to settle the "unused parser" items.

## Sources

[1] LAME's mpglib, files `interface.c`, `common.c`, `layer3.c` (mirror of
LAME): https://github.com/gypified/libmp3lame/tree/master/mpglib

[2] mpg123 `src/libmpg123/id3.c` (version 1.20.1, Debian sources):
https://sources.debian.org/src/mpg123/1.20.1-2+deb8u1/src/libmpg123/id3.c/

[3] Helix fixed-point AAC decoder (RealNetworks), `huffman.c` and
`aacdec.c`, as published in arduino-libhelix:
https://github.com/pschatzmann/arduino-libhelix/tree/main/src/libhelix-aac

[4] FAAD2 `libfaad/ps_dec.c` (`hybrid_init`):
https://github.com/knik0/faad2/blob/master/libfaad/ps_dec.c

[5] 3GPP TS 26.073, AMR speech codec ANSI-C code (`dec_amr.c`,
`basicop2.c`), version 6.0.0:
https://www.3gpp.org/ftp/Specs/archive/26_series/26.073/

[6] libFLAC `src/libFLAC/stream_decoder.c` and `crc.c`:
https://github.com/xiph/flac/tree/master/src/libFLAC

[7] Tremor (integer Vorbis decoder), `floor1.c`:
https://gitlab.xiph.org/xiph/tremor

[8] libdca 0.0.5 (checked; the adDTS messages are not in it):
https://download.videolan.org/pub/videolan/libdca/0.0.5/

[9] MultimediaWiki, "RealAudio sipr" ("the same codec as ACELP.net"):
https://wiki.multimedia.cx/index.php/RealAudio_sipr

[10] RFC 2361, WAVE format tag 0x0055 = MPEG Layer 3:
https://www.rfc-editor.org/rfc/rfc2361
