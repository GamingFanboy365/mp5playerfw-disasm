# Kernel drivers: display, sound, power, input and sensors

This page covers 19 kernel modules in `FWIM/`. Its subjects are display, video, sound, power, battery and
sensors. Pages it builds on:

- loading order and device numbers: [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md);
- key maps: [`ff_fw_keys.md`](ff_fw_keys.md);
- what `pm.ko` does at boot: [`ff_fw_boot.md`](ff_fw_boot.md);
- the touch-panel story (`tp.ko`, `calibrat.app`): [`ff_fw_apps_small.md`](ff_fw_apps_small.md);
- module format and kernel symbols: [`ff_fw_modules.md`](ff_fw_modules.md).

Symbol rows for the stripped modules are in the scratch file `sym_drivers_av.tsv`: 252 rows, in the
format of [`ff_fw_symbols.tsv`](ff_fw_symbols.tsv). Rows were not written for the modules that keep their
debug info (`charge`, `fm`, `key`, `lcd`, `shutoff`, `snd_cfg`, `tp`, `video_in`), because their names
come from DWARF.

How the facts were found:
- **Module records.** Every module has a Linux-2.6-style `.gnu.linkonce.this_module`: the name at +12, the
  init function at +96 and the exit function at +132.
- **Driver structures.** Driver tables were found in `.data`:
  - `file_operations` is 32 bytes: owner, llseek, read, write, ioctl, mmap, open, release. The owner is always 0.
  - `device_driver` is name, owner, probe, shutdown, suspend, resume.
  - The layouts come from the DWARF in `lcd.ko` and `charge.ko`.
- **Register bases.** Hardware register bases were checked against the ATJ227X datasheet [ds]. Blocks
  the datasheet doesn't describe are marked as such.

## Overview

| Module | Debug info | Node (dev_t) | Loaded by | What it is |
|---|---|---|---|---|
| `pm.ko` | stripped, 47 exports | `/dev/pm` (0x0200) | `config.app`, first | clocks, voltages, DVFS, DDR frequency, suspend, shut-down, reboot |
| `fb.ko` | stripped | `/dev/fb` (0x1D00) | `config.app` | display engine (DE) frame buffer; output devices register with it |
| `lcd.ko` | DWARF | `/dev/lcd` (0xF000) | `config.app` | 800×480 RGB panel timing and backlight PWM |
| `fft.ko` | stripped | `/dev/fft` (0x1400) | `config.app` | FreeType **2.3.5** font engine with a small API on top |
| `hantro.ko` | stripped | `/dev/hantro` (0x10000) | `config.app` | Hantro video/JPEG decoder: interrupt, clock and register access |
| `key.ko` | DWARF | `/dev/key` | `config.app` | keys (maps in [`ff_fw_keys.md`](ff_fw_keys.md)) |
| `charge.ko` | DWARF | `/dev/charger` | `config.app` | battery voltage, percentage, charger state machine |
| `fm.ko` | DWARF | `/dev/fm` | `config.app` | RDA5807M FM tuner over the SoC I²C |
| `tvout.ko` | stripped | `/dev/tvout` | `config.app` | TV encoder: CVBS **and** YPbPr outputs |
| `hdmi.ko` | stripped | `/dev/hdmi` | `config.app` | on-chip HDMI transmitter |
| `hdmi_mot.ko` | stripped | `/dev/hdmi_monitor` | `config.app` | HDMI hot-plug monitor (a full copy of `hdmi.ko` plus a monitor) |
| `snd_cfg.ko` | DWARF | `/dev/snd_cfg` | `config.app` | board sound set-up: external amplifier, I²S/SPDIF, SPI codec writes |
| `sndrv.ko` | stripped | `/dev/sound` | `config.app` | audio DAC/ADC DMA driver |
| `vram.ko` | stripped, 4 exports | `/dev/vram` | `init.exe` | **not** video memory: NAND-backed store for firmware info and DRM/licence blobs |
| `video_in.ko` | DWARF | `/dev/video_in` (0xF800) | `camera.app` | camera sensor interface: Hynix HI-704-class VGA sensor (Likely) |
| `tp.ko` | DWARF + 118 symbols | `/dev/tp` | nothing | Silead GSL1680 touch controller |
| `gsensor.ko` | stripped | none | nothing | Freescale MMA8452Q accelerometer |
| `gpu.ko` | stripped, 2 exports | none | nothing | 2D GPU command-ring driver |
| `shutoff.ko` | DWARF | (major 242) | nothing | power-off helper; almost empty |

The "Loaded by" column is **Confirmed**: no file in the package or hidden disk names `gsensor.ko`, `gpu.ko`
or `shutoff.ko`, except the upgrade tool's file list.

## Hardware blocks used

| Base | Block | In datasheet [ds]? | Modules |
|---|---|---|---|
| `0xB0000000` | PMU (power, charger, battery ADC) | yes | `pm`, `charge`, `shutoff` |
| `0xB0010000` | CMU (clocks, PLLs) | no | almost all |
| `0xB0018000` | RTC block | yes | `pm` (saved over suspend) |
| `0xB0020000` | interrupt controller | yes | `pm`, `gpu`, `hantro`, `sndrv` |
| `0xB0100000`, `0xB0110000` | audio DAC / ADC | no | `sndrv` |
| `0xB0180000` | I²C | yes | `fm`, `gsensor`, `hdmi` (DDC/EDID), `video_in` |
| `0xB01C0000` | GPIO / pin mux / PWM | yes | `lcd`, `charge`, `snd_cfg`, `key` |
| `0xB0220000` | DMA | no | `sndrv`, `vram`, `fb` |
| `0xB0230000` | DDR controller | no | `pm` |
| `0xB0250000`, `0xB0258000` | SPI0 / SPI1 | yes | `snd_cfg` |
| `0xB02A0000` | LCD controller | yes | `lcd`, `fb` |
| `0xB02B0000` | TV encoder | no | `tvout` |
| `0xB02B8000` | video-in (CSI) | yes | `video_in` |
| `0xB02C0000` | HDMI transmitter | no (only listed as a feature) | `hdmi`, `hdmi_mot`, `sndrv` (HDMI audio) |
| `0xB02D0000` | Hantro decoder | no | `hantro` |
| `0xB02F0000` | display engine (DE) | no | `fb` |
| `0xB02F8000` | GPU | no | `gpu`, `fb` |

The interrupt numbers used match the datasheet's list (**Confirmed**):
- 0 Hantro;
- 4 GPU;
- 30 HDMI (`hdmi_mot`).

## `pm.ko`: power management

[`ff_fw_boot.md`](ff_fw_boot.md) covers the stub check at load time. This section adds the rest.

**Source files** (from assert strings): `ddrfreq.c`, `dvfs.c`, `pm_inner.c`, `pm_standby.c`, `pm_sys.c`,
`pm_ko.c`.

**ioctl** (`/dev/pm`; dispatcher `0xC1003038`, 20-entry jump table `0xC1005318`). **Confirmed**: each
case calls the export of the same name.

| Cmd | Function | Cmd | Function |
|---|---|---|---|
| 0 | `set_app_status` | 10 | `get_voltage` |
| 1 | `get_app_status` | 11 | `get_sys_domains` |
| 2 | `change_corepll` | 12 | `set_corepll_within_sys_domains` |
| 3 | `set_voltage` | 13 | `get_dvfs_param` |
| 4 | `get_clock` | 14 | `set_dvfs_param` |
| 5 | `set_clk_domain` | 15 | `get_ddr_type` |
| 6 | `clear_clk_domain` | 16 | `get_ddrfreq_level` |
| 7 | `suspend2ram` | 17 | `adjust_ddrfreq` |
| 8 | `shutdown` | 18 | `pm_enter_power_costdown_for_lcdstandby` |
| 9 | `reboot` | 19 | `pm_exit_power_costdown_for_lcdstandby` |

So `config.app`'s pm ioctl 8 with argument 10 or 11 is a shut-down.

**Shut-down** (`0xC100362C`, **Confirmed** from code):
1. If bit 2 of the argument is set, it adjusts `INTC 0xB0020018`.
2. It turns interrupts off.
3. It writes `3` to `Standby_ONOFF_INT_CTL` (`0xB0000008`).
4. It puts the argument into the low 7 bits of PMU register 0.

**Likely**, the values 10/11 select "power off, wake on key" with and without external power. That is the
same 0xA/0xB choice that the dead code in `shutoff.ko` makes (below).

**Clocks** (**Confirmed** from code):
- Core PLL = (`CMU 0xB0010000` & 0x7F) × 6 MHz.
- `get_clock` divides the core PLL by fields of `CMU_BUSCLK` (`0xB0010010`; bits 4–5, 6–7 and 8–11).
- It looks levels up in `clk_info` (exported data, `0xC10078C8`): up to 48 entries of 36 bytes, each
  starting with a core-PLL value.

The table is empty in the file. `init.exe` fills it at boot through the export `set_clktrees` ("pm src %d").
So the real clock levels come from outside the module. **Likely** they come from the firmware-info
record. The boot domain `{min 0, max 20}` in `config.app` indexes this table.

**Voltages** (`set_voltage(level, rail)`, **Confirmed**):
- Writes PMU register `0xB000001C`.
- One rail is bits 24–27 (16 levels). **Likely** this is VDD, which the datasheet gives as 1.0–1.5 V.
- The other rail is bits 28–30 (8 levels).
- A special case applies to DDR type 2 on a "GL5009" chip revision below 67: it also sets bits 8–11 to 0x8 or 0x9.

**DDR frequency** (**Confirmed**): there are two 14-level tables, chosen by the DDR type read from
`0xB0230000`:
- `0xC1007004`;
- `0xC10070E4`.

Each entry is 16 bytes: a frequency, a parameter and two controller timing words. The frequencies run from
60 MHz to 216 MHz in 12 MHz steps.

**DVFS parameters** at `0xC10071C4` start 200, 50, 300, 400, 100 (16-bit). What each field means is
**Unknown**.

**Suspend** (`suspend2ram`, **Confirmed**): it saves and restores 29 registers, listed at `0xC1007240`.
They are in the INTC, DMA, CMU, RTC block, PWM, UART, GPIO, pad-drive and pin-mux blocks.

**Unused or stubbed** (**Confirmed**):
- `set_dsp_flag`, `get_dsp_clk` and `set_dsp_clk` only print "api not support".

## `fb.ko`: display engine and frame buffer

- **Source files:** `fb_de_hw.c`, `fb_disp_manager.c`, `fb_inner.c`. The display engine registers are at
  `0xB02F0000`. The datasheet doesn't describe this block.
- **Default mode:** 800×480, 16 bpp, stride 1600 bytes. **Confirmed**.
- **Output devices register with it.** Each device module passes a `dev_context_t` to `dev_register_to_fb`:
  open, close and ioctl functions, a display id, a mode, and a `disp_dev_t` with resolution and pixel-clock
  range.

  | disp_id | Registered by |
  |---|---|
  | 1 | LCD |
  | 2 | CVBS |
  | 4 | YPbPr |
  | 8 | HDMI |

  **Confirmed** for 2, 4 and 8 from the data. The LCD value is **Likely**.

  The messages "device hdmi/YPbPr/CVBS/lcd is not insmod" are printed when a switch asks for a device
  that hasn't registered.
- **ioctl:** one large handler (`0xC2C05F34`, 6.3 KB) for commands `0x46xx` and `0x50xx`–`0x52xx`.
  `config.app` uses `0x4686`, which sets the number of displays. Most other command meanings are
  **Unknown**.
- **Exports:** `dev_register_to_fb` and `dev_unregister_to_fb`. There are also three test-mode hooks:
  - `try_test_mode_fbsize` reads `get_fwinfo` from `vram.ko`;
  - `do_test_mode_fbsize_enable`;
  - `do_test_mode_clk_fb_enable`.
- **Other content:** it has its own copy of the GPU command-ring code. It also has `act_wb_sdram_*` cache
  write-back helpers.

## `lcd.ko`: panel and backlight

From DWARF and code, **Confirmed**:

**Panel parameters** (`act_lcd_para`): 800×480. Pixel clock is 35 MHz typical, with 34–36 MHz allowed;
`preline` is 3.

**Timing registers** (field layout per the datasheet's LCD chapter):

| Register | Value | Meaning |
|---|---|---|
| Size `0xB02A0004` | `0x01DF031F` | 800 × 480 |
| Timing1 `0xB02A0010` | `0x06313C6F` | HSPW 100, HFP 80, HBP 112 |
| Timing2 `0xB02A0014` | `0x01302427` | VSPW 20, VFP 10, VBP 40 |
| Default colour `0xB02A0018` | `0x00FF0000` | red |

Totals are 1092 × 550 clocks, so the refresh rate is about **58 Hz** at 35 MHz. `lcd_set_lcdclk` divides
the core PLL into the 34–36 MHz window (CMU `0xB0010018`).

**ioctl `0x47xx`:**

| Cmd | Action |
|---|---|
| `0x4702` | get `disp_dev_t` (44 bytes) |
| `0x4703` | leave standby |
| `0x4704` | enter standby: save the LCD clock and backlight, wait up to 20 ms, power down |
| `0x4710` | rotation 0/90/180/270 (swaps 800 and 480) |
| `0x4711` | backlight level: 0 turns off the light and `DISP_EN`; otherwise display on, wait 115 ticks, set the level |
| `0x4712` | get backlight level |
| `0x4714` | backlight to the "low" level |
| `0x4715` | get standby state |
| `0x4716` | get the level saved before standby |
| `0x4717` / `0x4718` | half pixel clock on / off |

`charge.ko` calls `0x4712` through `kernel_sym` to correct the battery reading while the light is on.

**Backlight:**
- An 11-entry PWM duty map. It rises 0, 15, 30, 40, 48 and then stays at 63.
- The user range is 0–5. The "low" level is 10; the saved default is 3.
- The `BL_EN` pin is −1 (none).

**Panel model:** **Unknown**. Nothing names the glass. The touch driver's folder says "7 inch 800×480", so
**Likely** this is a generic 7-inch 24-bit RGB panel.

## `fft.ko`: FreeType font engine

[`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md) identifies the module as FreeType. New here:

**Version 2.3.5 — Confirmed.** `FT_Init_FreeType` is at `0xC90097F4`. Its order matches FreeType 2.3.5's
`ftinit.c` [ft-init]:
1. new memory;
2. new library, failing with error 7;
3. it then stores **2, 3, 5** into the library's `version_major/minor/patch` fields (+12, +16, +20);
4. it adds the default modules.

Two independent checks agree:

| Check | Result | Bound |
|---|---|---|
| `tt-glyf` service string | present; the service header first appears in tag VER-2-3-5 [ft-glyf] | ≥ 2.3.5 |
| `properties` service string | absent; the TrueType driver gained it unconditionally in 2.5.0 [ft-tt250] | < 2.5 |

FreeType 2.3.5 dates from 2007.

**Built-in modules** (list at `0xC9022914`, **Confirmed**):
- `raster1`;
- `sfnt`;
- `smooth`, `smooth-lcd`, `smooth-lcdv`;
- `truetype`.

There is no CFF, Type 1, PCF, BDF or auto-hinter. The `raster5` class is compiled but not registered. The
TrueType driver's flags are `0x501`, which includes "has hinter". **Likely** that means the bytecode
interpreter was compiled in.

**Wrapper API** (11 exports): `freetype_createfont`, `destroyfont`, `setfontface`, `setfontsize`,
`setfontattr`, `getcharsize`, `gettextbits`, `cacheconfig`, `memoryconfig`, `enablememoryfont` and
`disablememoryfont`. They sit on top of the FreeType cache sub-system (`FTC_SBitCache_Lookup`).
- The source files are `ttfinterface/font_freetype.c` and `fftmemory.c`.
- `fftmemory.c` is its own small heap ("Address Out Of Tiny Range", `debug_init_heap_linklist`).
- A "memory font" reads the whole TTF file into RAM.
- The default font paths are `/mnt/sdisk/attfvc.ttf` and `attfv1.ttf`.

**Device:** `register_chrdev(20, "fft", …)`. Its ioctl returns 0.
- Open fails with −1 ("font device not created!") until the font engine has been set up. Otherwise it
  counts the open.
- Release decrements the count.

All real use is through the exported functions.

**Security note — Likely:** CVE-2008-1808 is an off-by-one in the TrueType `SHC` instruction, fixed in
2.3.6 [cve]. It could apply if the interpreter is in, and it would need a hostile `.ttf`. The Type 1 (PFB)
bugs of the same release do not apply, because there is no Type 1 driver.

## `hantro.ko`: video decoder access

Registers are at `0xB02D0000` and the interrupt is 0 (**Confirmed**).

- The module name in `this_module` is the literal text `KBUILD_MODNAME` (odd; `sndrv.ko` has the same).
- **The odd dev_t is explained (Confirmed):** it calls `register_chrdev(256, …)`. A major of 256 doesn't
  fit 8 bits, which gives the `0x10000` that `config.app` passes to `mknod`.
- **Chip type:** `get_ic_type` 9 → 5009, 3 → 5003 (stored at `0xCB402000`, default 5009 = "GL5009").
  **Likely** these are vendor internal names for the ATJ227x family.
- **ioctl:** `0x101`, `0x102`, `0x1000`, `0x1100`. Their meanings are **Unknown**.
- Writes to protected registers are refused ("reg cannot be manually set").
- The decoder clock is switched with CMU `0xB0010080`/`0x88`.
- The decoders themselves are user-space plugins; see [`ff_fw_video_plugins.md`](ff_fw_video_plugins.md).

## `tvout.ko`: CVBS and YPbPr

The registers are at `0xB02B0000`; the datasheet doesn't describe them. The module registers **two**
displays with `fb.ko` (**Confirmed** from its two `dev_context_t` records):

| Output | disp_id | Mode word | Size | Clock field | preline |
|---|---|---|---|---|---|
| YPbPr (component) | 4 | `0x204` | 1280×720 | 75 (**Likely** 74.25 MHz) | 5 |
| CVBS (composite) | 2 | `0x105` | 720×576 | 30 | 3 |

- A third, "dummy" ioctl path (`0xC24013E4`) polls the YPbPr detect. On a change it posts a `kerninfo`
  message ("[TVOUT] YPbPr hotplug state changed").
- `_tvout_recfg_clk_freq` reprograms the TV clock.

[`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md) calls this "composite TV output". The module also
supports 720p component video.

## `hdmi.ko` and `hdmi_mot.ko`

**`hdmi.ko`:**
- **Hardware:** the on-chip HDMI transmitter at `0xB02C0000`. The datasheet lists HDMI 1.1 / HDCP 1.1 /
  DVI 1.0 and 480i–720p as features, but gives no registers [ds].
- **EDID:** read over the SoC I²C (`0xB0180000`), with pin-mux changes in `MFP_CTL1`. It parses audio
  blocks ("no audio data block found!").
- **Defaults** (**Confirmed** from data):
  - 1280×720;
  - clock field 75;
  - audio 44,100 Hz, 2 channels;
  - display id 8.
- **InfoFrame:** the SPD InfoFrame names the vendor "Vienna" and the product "DTV SetTop Box". This is a
  reference-design leftover (odd).
- **Exports:** `hdmi_open_inner`, `hdmi_ioctl_inner`, `hdmi_release_inner`.

**`hdmi_mot.ko`:**
- It contains a full second copy of the HDMI code. It adds hot-plug handling:
  - `request_irq(30)`;
  - a 200-tick timer;
  - `kerninfo` messages `0x14000001` ("line in") and `0x14000000` ("line out"). **Likely** these mean
    plugged and unplugged.
- **ioctl:** `0x4706`–`0x4708`.
- `config.app` keeps `/dev/hdmi_monitor` open.

## `sndrv.ko`: audio DMA driver

- **Registers:** audio at `0xB0100000`/`0xB0110000`, DMA at `0xB0220000`, and HDMI audio registers
  `0xB02C005C`/`0xB02C00D8`.
- It uses `request_act213x_dma`, a name from an older Actions chip (odd but harmless).
- **File operations (Confirmed):** `read` records, `write` plays, plus `mmap`, `open`, `release` and an
  `ioctl` with 20 command numbers (1–32).
- The ioctl calls `set_extpa_state`/`set_sdm_state` in `snd_cfg.ko` through `kernel_sym`. The command
  meanings are **Unknown**.
- **Volume:** a 41-step gain table at `0xC6805010`, rising from 9 to 175. **Confirmed**.
- **Insmod argument:** this is the only module given one. It is an old-style `__obsparm` record
  (`0xC68051A0`) for the word at `0xC68051A8`.
  - When the value is 0, init sets extra bits in `0xB0100014` (bit 13 and bits 6–7).
  - `config.app` passes 1, which skips them.
  - The meaning is **Unknown**.
- **Export:** `sndrv_enable_internal_pa`. `fm.ko` uses it to route the radio.

## `snd_cfg.ko`: board sound set-up

From DWARF, **Confirmed**:
- **Device:** named "ext_snd", major 243. Its only ioctl is `0x4801`, with an argument of 3–9:

  | Arg | Action |
  |---|---|
  | 3–4 | nothing |
  | 5 | SPDIF pin set-up |
  | 6–9 | I²S set-up |

- **I²S set-up** writes two 16-bit words over SPI0 and SPI1 to an external part: `0x3E1F`, then `0x0632`
  (arg 7) or `0x0633`. GPIO A25 is the SPI1 chip select. The external chip is **Unknown**.
- **`set_extpa_state` ignores its argument.** It always turns `SPEAKER_ON` (GPIO B20) into an input. So
  the speaker amplifier is never actively switched by this module (odd).
- **`set_sdm_state`** drives `SDM_NUM0`–`SDM_NUM3`. Those pins are not in `gpio_cfg.bin`, so the call does
  nothing.

## `charge.ko`: battery and charger

From DWARF; the sources are `charge_drv.c`, `charge_hw.c`, `charge_battery.c`, `charge_inner.c` and
`charge_adapter_monitor.c`.

**ioctl `0x10180001`–`0x1018000D`** (jump table `0xD5C01414`, **Confirmed**):

| Cmd | Action |
|---|---|
| 1 / 2 | start / stop charging |
| 3 / 4 | set / get `charge_param` (12 bytes) |
| 6 | raw averaged battery value |
| 7 | displayed battery value |
| 10 | charge status |
| 11 | status flags |
| 12 | percentage |
| 13 | set backlight compensation |
| 5, 8, 9 | return −1 |

For 6 and 7, when the LCD backlight is on, the value has the compensation plus 2 added.

**Measuring** (**Confirmed**):
- It reads PMU `0xB0000014` bits 8–14, a 7-bit battery ADC, and averages 10 samples.
- The displayed value follows a fall at once, but only rises in steps of 4 or more, so the gauge doesn't
  jitter upward.

**Voltage scale (Likely):**
- The datasheet's battery ADC is 7 bits over 0.7–2.2 V behind a 1/2 divider [ds].
- That gives V ≈ 1.4 + n × 3.0 / 128 volts.
- The driver's own names agree: `LI420` = 119 → 4.19 V, and `LI310` = 72 → 3.09 V.
- The lowest enum names (`LI210` = 0, `LI220` = 3, `LI280` = 18) don't fit this formula (odd).

**Battery curve** (`table_bat_val2percentage`, 21 pairs at `0xD5C02004`; the volts are computed with the
formula above):

| % | ADC | ≈ V | % | ADC | ≈ V | % | ADC | ≈ V |
|---|---|---|---|---|---|---|---|---|
| 0 | 85 | 3.39 | 35 | 98 | 3.70 | 70 | 108 | 3.93 |
| 5 | 87 | 3.44 | 40 | 98 | 3.70 | 75 | 110 | 3.98 |
| 10 | 89 | 3.49 | 45 | 100 | 3.74 | 80 | 113 | 4.05 |
| 15 | 91 | 3.53 | 50 | 102 | 3.79 | 85 | 115 | 4.10 |
| 20 | 93 | 3.58 | 55 | 102 | 3.79 | 90 | 117 | 4.14 |
| 25 | 93 | 3.58 | 60 | 104 | 3.84 | 95 | 119 | 4.19 |
| 30 | 96 | 3.65 | 65 | 104 | 3.84 | 100 | 119 | 4.19 |

There are repeated codes (93, 98, 102, 104, 119), so some steps can never show. The lookup returns 255
when nothing matches.

**Charger** (`PMU_CHARGER` `0xB0000028`, bit names from the datasheet):

| Item | Behaviour |
|---|---|
| Start | sets `0x8000DA00`: ENCH (31) plus reserved bits 15, 14, 12, 11 and 9 (STOPI) |
| Stop | clears bit 31 |
| Current | written to CHGIS bits 6–4 |
| Default parameters | stop at 119 (4.2 V), current code 7 (500 mA), 20 minutes of top-up after "pre-full" |

- The enum also has 600 and 800 mA codes, which the datasheet's table lacks.
- "Pre-full" means a reading of 120 or more, or CHGEND (bit 27).
- External power is PMU_CHARGER bits 23 or 18, or GPIO A15 (`VBUS_CD`).
- The state machine runs every 50 ticks (**Likely** 0.5 s). Its states are stop, monitor, charging and full.
- **Status flags:** 256 pre-full, 1024 overload (more than 10 retries), 4096 no 5 V, 8192 no battery.

**Never active (Likely):**
- The adapter monitor and the charge LED need GPIOs named `ADAPTER_CD` and `LED_CHARGE`.
  `gpio_cfg.bin` has neither, so their set-up fails. The `ADAPTER_IN/OUT` kerninfo messages
  (`0x04000006`/`7`) are never posted.
- `is_bat_connect` always returns 0.

## `shutoff.ko`

From DWARF, **Confirmed**:
- Its ioctl does nothing and returns 0.
- Its real functions are neither called nor exported:
  - choose the power-on source: PMU register 0 low bits = 0xA or 0xB, by external power;
  - read the `POW_ON` GPIO;
  - `enter_power_off`: clears PMU `0x20` bit 16, `0x1C` bit 23 and `PMU_CTL1` bit 31.
- It holds no battery curve.
- Nothing loads it. `pm.ko`'s `shutdown` does the same job (see above).

## `fm.ko`: RDA5807M tuner

The chip identification is in [`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md). New here, from DWARF
and code, **Confirmed**:

- **Bus:** its own SoC-I²C code (`i2c_comm.c`). Write address `0x20`, read `0x21` (7-bit `0x10`), as in
  the RDA5807M datasheet [rda].
- **Register image:** a 72-byte image, written from register 02h. Register 02h turns the audio output
  on, un-mutes and enables the chip. Register 05h sets the seek threshold and the volume. The rest are
  vendor tuning values. This page describes the image rather than listing it.
- **Bands:**
  - normal 87.5–108 MHz;
  - `band_mode` 2 is 76–90 MHz, the Japan band.
- **Tuning:** the channel is (f − base) / 100 kHz. It is written to register 03h with the TUNE bit, plus
  the band field for mode 2.
- **Clock:** `fm_set_clk_source` toggles CMU `0xB0010054` bit 0 and `MFP_CTL1` bit 12. **Likely** this
  feeds the chip's 32 kHz reference clock from the SoC.
- **ioctl:** commands 1–6, `0x31`–`0x39` and `0x40`. The gap `0x3A`–`0x3F` suggests decimal 31–40 typed
  as hex (odd).
- **Earphone antenna:** the earphone is the antenna (`FM_EARPHONE` GPIO). The module calls
  `sndrv_enable_internal_pa` and `pm`'s clock-adjust exports.

## `key.ko` (additions)

The key maps are in [`ff_fw_keys.md`](ff_fw_keys.md). From DWARF, **Confirmed**:

**ioctl:**

| Cmd | Action |
|---|---|
| `0x4002`, `0x4004` | return 0 |
| `0x4003` | clears the key queue and sets "game mode" |
| `0x10150001` | returns the hold (key-lock) state |

**Polling:** a timer polls the on/off key, the ADC keys, single GPIO keys, a key matrix, IR and a GPIO
matrix. The IR, GPIO-matrix and single-GPIO functions are 8-byte stubs.

**Dead code:**
- A **two-gamepad SPI-slave path** (`key_spi_slave.c`: "PS handle", "exit game"). It reads two
  PlayStation-style pads bit-banged on GPIO B with external interrupts. `SIRQ0_init`/`SIRQ1_init` are never
  called.
- The I²C code (`i2c_init` is never called).
- The IR UART interrupt handler (`uart0_irq` is never installed).

**Key light:** driven by the `KEY_LIGHT` GPIO.

## `tp.ko` (additions)

[`ff_fw_apps_small.md`](ff_fw_apps_small.md) covers the GSL1680, calibration and the fact that nothing
loads the module. From DWARF, **Confirmed**:

- **ioctl `0x10170001`–`0x1017000D`** (jump table `0xD6457544`):

  | Cmd | Action |
  |---|---|
  | 1 | rotation |
  | 2 | work mode (normal / handwriting) |
  | 3 | set calibration points |
  | 4 | get calibration coordinate |
  | 11 | read handwriting |
  | 13 | set mode (1 = default calibration) |

  The other cases return an uninitialised local variable (odd).
- **Bus:** the I²C address is `0x80`/`0x81` (7-bit `0x40`), which matches the GSL1680 binding [gsl].
- **Firmware:** 5,082 {offset, value} pairs. They are written as 154 pages through page register `0xF0`.
- **Correction to [`ff_fw_apps_small.md`](ff_fw_apps_small.md) ("six firmware blobs"):** the same
  40,656-byte array is in the module **nine** times, at `0xD6407764`, `…195C`, `…B82C`, `0xD64257D0`,
  `…F7CC`, `0xD643969C`, `…369C`, `…D5FC` and `0xD6457630`.
  - Every C file that includes the header got its own copy, and all nine are byte-identical.
  - Only the copy at `0xD64257D0` (`tpns2009.c`) is used.
  - About 366 KB is wasted, which is why the module is 450 KB.
- **Leftover FM code:** `tpns2009.c` also holds unused copies of the FM driver's I²C helpers
  (`fm_i2c_init`, `fm_i2c_reset`, `fm_apb_clk_get`).

## `video_in.ko`: camera sensor

From DWARF, **Confirmed** unless marked:

- **Sensor library:** the folder is `sensor_lib/cmos_30w_hx704_reverse_linpao` ("30w" = 300 k pixels,
  VGA). The sensor name is `hx7040` and the I²C address is `0x60` (7-bit `0x30`).
- **Sensor identity (Likely):** a Hynix **HI-704**. Community driver logs show that part at 7-bit address
  `0x30` with ID `0x96` in register `0x04` [hi704]. No vendor datasheet was found.
- **No ID check:** init reads register `0x04` but **never compares the value**, so any sensor at `0x30`
  would be accepted (odd).
- **Init table:** 334 {register, value} pairs, using register 03h as a page select (pages 00 to 22h).
  Register 01h switches sleep on and off. There are separate 20-byte VGA and QVGA tables.
- **Capture:** seven buffers through `vi_dma`/`vi_mem` queues. It uses `pm`'s clock-adjust exports.
- **Users:** only `camera.app` loads it
  (see [`ff_fw_apps_media.md`](ff_fw_apps_media.md)).

## `gsensor.ko`: accelerometer (never loaded)

The module is stripped; names come from `__func__` strings and from matching code against `fm.ko`'s DWARF
`i2c_comm.c`.

- **Chip:** Freescale/NXP **MMA8452Q** (folder `gsensor_lib/MMA8452Q`). **Confirmed**.
- **Bus:** SoC I²C at `0xB0180000`, address `0x38`/`0x39` (7-bit `0x1C`). That is the MMA8452Q address
  with SA0 low [mma].
- **Init (Confirmed):** 12 register writes. It sets up transient (shake) detection and an output data rate
  of about 50 Hz, then sets the ACTIVE bit. It never reads the `WHO_AM_I` register.
- **Sampling:** it reads 6 bytes from register 01h and uses the high bytes. A timer fills a ring buffer.
- **ioctl:** 1 starts the timer, 2 sets the rate (below 10), 3 stops it.
- **Users:** no program loads it, so the rotation and shake messages handled by apps never arrive. This
  agrees with [`ff_fw_unused.md`](ff_fw_unused.md).

## `gpu.ko`: 2D GPU (never loaded)

- **Hardware:** registers at `0xB02F8000`, interrupt 4, `register_chrdev` major 31.
- **Design:** a command-ring driver ("disp buffer full/empty").
- **ioctl:** `0x1000`, `0x1234`, `0x2000`, `0x3000`, `0x5000`, `0x6000`.
- **Exports:** `gpu_get_busy_time` and `gpu_is_hw_idle`.
- **Users:** nothing loads it, because `fb.ko` carries its own GPU code. **Confirmed**.

## `vram.ko`: persistent store, not video memory

[`ff_fw_init.md`](ff_fw_init.md) lists it as "video memory". The code shows something else (**Confirmed**):
- It keeps named records on NAND: `/dev/scode`, `/dev/scodebak`, `/dev/appinfo`, `/dev/cert`,
  `/dev/license`, `/dev/dsp`.
- Each record has a magic number, such as `0x54072795` or `0x13896745`. Log strings mention
  "dec offset", "enc", "drm" and "mtp offset".

**Exports:** `get_fwinfo`, `set_fwinfo`, `vram_read`, `vram_write`.

**ioctl:**

| Cmd | Action |
|---|---|
| 0 | read |
| 1 | write |
| 2, 3 | call `update_nand_flash_driver` |

**Kernel symbols used:** `nand_update`, `nand_get_cap` and `update_nand_flash_driver`. DMA goes through
`request_act213x_dma`.

## Unused or odd

| Item | Status |
|---|---|
| `gsensor.ko`, `gpu.ko`, `shutoff.ko`, `tp.ko` are never loaded | Confirmed |
| `tp.ko` carries nine identical copies of the GSL1680 firmware (~366 KB wasted) | Confirmed |
| `tp.ko` ioctl cases outside its six commands return an uninitialised value | Confirmed |
| `key.ko`: two-gamepad SPI-slave path, I²C code and IR interrupt never set up | Confirmed |
| `charge.ko`: adapter monitor and charge LED need GPIO names that `gpio_cfg.bin` lacks | Likely never active |
| `charge.ko`: `is_bat_connect` always 0; repeated codes in the percent table | Confirmed |
| `snd_cfg.ko`: `set_extpa_state` ignores its argument and only makes `SPEAKER_ON` an input | Confirmed |
| `snd_cfg.ko`: `set_sdm_state` drives pins not in `gpio_cfg.bin` | Confirmed |
| `video_in.ko` reads the sensor ID but never checks it | Confirmed |
| `hantro.ko` uses major 256 (dev_t `0x10000`); `hantro`/`sndrv` are named "KBUILD_MODNAME" | Confirmed |
| `hdmi_mot.ko` duplicates the whole of `hdmi.ko` | Confirmed |
| HDMI SPD InfoFrame says "Vienna" / "DTV SetTop Box" | Confirmed |
| `pm.ko` DSP clock functions only print "api not support" | Confirmed |
| `fm.ko` ioctl numbering gap `0x3A`–`0x3F` | Confirmed (cause Likely decimal-as-hex) |
| `fft.ko` is FreeType 2.3.5 (2007), with the TrueType interpreter Likely compiled in | Confirmed version |
| `sndrv.ko`/`vram.ko` call `request_act213x_dma` (older chip name) | Confirmed |
| `vram.ko` is a secure/DRM record store, not video RAM | Confirmed |

## Not done yet

- The meaning of most `fb.ko` (`0x46xx`/`0x5xxx`) and `sndrv.ko` ioctl commands.
- Where `init.exe` gets the `clk_info` clock levels it passes to `set_clktrees`, and the real level list.
- The meaning of the DVFS parameter fields and of the DDR table's "param" word.
- The external chip that `snd_cfg.ko` writes over SPI.
- The LCD panel model.
- The `vram.ko` record layout and how the magic numbers map to the six names.
- The `sndrv.ko` insmod argument's purpose.
- The HDMI and TV-encoder register maps. The datasheet doesn't have them.

## Sources

- [ds] ATJ227X datasheet V1.0 (register bases, PMU charger and battery ADC, LCD timing fields,
  interrupt list): http://pulkomandy.tk/ATJ227x/Datasheets/ATJ227X_Datasheet_V1.0_101126.pdf
- [ft-init] FreeType `src/base/ftinit.c` at tag VER-2-3-5 (version fields set in `FT_Init_FreeType`):
  https://raw.githubusercontent.com/freetype/freetype/VER-2-3-5/src/base/ftinit.c
- [ft-glyf] FreeType `include/freetype/internal/services/svttglyf.h`. It is present at VER-2-3-5 and absent
  at VER-2-3-4: https://raw.githubusercontent.com/freetype/freetype/VER-2-3-5/include/freetype/internal/services/svttglyf.h
- [ft-tt250] FreeType `src/truetype/ttdriver.c` at VER-2-5-0, whose service list adds `FT_SERVICE_ID_PROPERTIES`:
  https://raw.githubusercontent.com/freetype/freetype/VER-2-5-0/src/truetype/ttdriver.c
- [cve] NVD, CVE-2008-1808 (FreeType before 2.3.6, PFB table and TrueType SHC off-by-one):
  https://nvd.nist.gov/vuln/detail/CVE-2008-1808 ; also CVE-2008-1806: https://nvd.nist.gov/vuln/detail/CVE-2008-1806
- [rda] RDA5807M datasheet (I²C address, register map, bands): https://www.radiolocman.com/datasheet/data.html?di=642795
- [gsl] Linux device-tree binding for Silead GSL1680 (I²C address 0x40):
  https://www.kernel.org/doc/Documentation/devicetree/bindings/input/touchscreen/silead_gsl1680.txt
- [mma] MMA8452Q datasheet rev 8.1 (address 0x1C/0x1D by SA0, WHO_AM_I 0x2A):
  https://cdn.sparkfun.com/datasheets/Sensors/Accelerometers/MMA8452Q-rev8.1.pdf
- [hi704] Community reports of the HI-704 at address 0x30 with ID 0x96:
  https://www.elektroda.com/rtvforum/topic4124009.html ,
  https://github.com/daniel-dona/beken7252-opencam/issues/9
