# ff.fw: I/O, USB and system kernel drivers

This note covers 16 kernel modules in `FWIM/`: `card.ko`, `msc.ko`, `ucore.ko`,
`udc.ko`, `uhc.ko`, `umonitor.ko`, `usb_stor.ko`, `uvc.ko`, `uview.ko`, `mfp.ko`,
`misc.ko`, `kerninfo.ko`, `oem.ko`, `watchdog.ko`, `alarm.ko` and `rtc.ko`.

Related notes (not repeated here):
- Index, syscall MOD table: [ff_fw.md](ff_fw.md).
- Boot chain and the USB debug (stub) mode: [ff_fw_boot.md](ff_fw_boot.md#usb-debug-mode).
- Who loads which driver, device numbers, hot-plug messages:
  [ff_fw_config_msgserv.md](ff_fw_config_msgserv.md).
- `sm.drv` (NAND) exports used here: [ff_fw_modules.md](ff_fw_modules.md).
- `/dev/wd` use by the manager: [ff_fw_manager.md](ff_fw_manager.md).
- `/dev/rtc` use by `init.exe`: [ff_fw_init.md](ff_fw_init.md).
- `get_oem_feature` callers: [ff_fw_audio_plugins.md](ff_fw_audio_plugins.md),
  [ff_fw_emulator_frontend.md](ff_fw_emulator_frontend.md).
- U-disk scene in `usb.app`: [ff_fw_apps_tools.md](ff_fw_apps_tools.md).
- Debug hooks (`set_uview_mode`): [ff_fw_unused.md](ff_fw_unused.md).

Listings: `disasm/ff_fw/<module>.ko.S`.

## How these drivers talk to the kernel

The kernel API looks like a small Linux port on top of µC/OS-II. **Confirmed** from the
`rtc.ko` debug info (it is the only module here with DWARF):

| Struct | Layout |
|---|---|
| `file_operations` (32 bytes) | owner +0, llseek +4, read +8, write +12, ioctl +16, mmap +20, open +24, release +28 |
| `device_driver` | name +0, owner +4, probe +8, shutdown +12, suspend +16, resume +20 |
| `module` (140 bytes) | name +12, init +96, exit +132, args +136 |

- The ioctl handler gets `(inode, file, cmd, arg)`. **Confirmed**.
- A character device number is `major << 8`. **Confirmed**.
- Module-to-module calls go through `kernel_sym("name")`, which returns the address of
  a symbol in another module's `__ksymtab`. **Confirmed**.

Two kernel API numbers are not named in `ff_fw_syscall_names.tsv`:

| Number | Kernel address | What it does | Status |
|---|---|---|---|
| `0x00020063` | `0xC00101DC` | Returns the flags word at `0xC0049434`. The kernel sets bit 31 (via `0xC00101E8`) when it starts the USB-print stub link. | **Likely** "get debug/print flags" |
| `0x00020064` | `0xC00101B0` | Sets a printk output hook once (`0xC0049450` = a0, `0xC0049438` = 2). | **Likely** "set printk hook" |

## Summary table

| Module | Load address | Device node | Loaded by | Role |
|---|---|---|---|---|
| `mfp.ko` | `0xCB800000` | none; API MOD `0x1a` | kernel `StartTask` | Pin mux, GPIO, module clocks and resets |
| `misc.ko` | `0xC5C00000` | `misc` char 0xFF (`0xFF00`) | `config.app` | Clock gate helper for two media blocks |
| `kerninfo.ko` | `0xC6C00000` | `sysinfo` char 0xE5 (`0xE500`) | `config.app` | Kernel-to-user event queue and disk status |
| `oem.ko` | `0xC9C00000` | none (fops unused) | apps, from `/mnt/sdisk/oem.ko` | Chip-ID feature check |
| `watchdog.ko` | `0xCA000000` | `wd` char 0xFA (`0xFA00`) | `config.app` | Soft watchdogs on the RTC watchdog |
| `alarm.ko` | `0xCA400000` | `alarm` char 0xFE (`0xFE00`) | `config.app` | Alarm clock list on the RTC alarm |
| `rtc.ko` | `0xD7000000` | `rtc` char 0xE6 (`0xE600`) | kernel and `config.app` | Real-time clock |
| `card.ko` | `0xD4800000` | `card` block (`/dev/card`) | `config.app` | SD/MMC card |
| `umonitor.ko` | `0xC2800000` | `UsbMonitor` char 0x0A (`0x0A00`) | `config.app` | USB cable/OTG monitor |
| `udc.ko` | `0xC4400000` | none | `usb.app`, `camera.app` | USB device controller |
| `msc.ko` | `0xC4800000` | `msc` char 13 (`0x0D00`) | `usb.app` | USB mass-storage gadget |
| `uvc.ko` | `0xC4C00000` | `uvc` char 13 (`0x0D00`) | `camera.app` | USB video (webcam) gadget |
| `ucore.ko` | `0xC7C00000` | none | `msg_serv.app` | USB host core |
| `uhc.ko` | `0xC8000000` | none | `msg_serv.app` | USB host controller |
| `usb_stor.ko` | `0xC7800000` | `ustor` block 0x46 | `msg_serv.app` | USB host mass storage |
| `uview.ko` | `0xC8800000` | none | kernel `set_uview_mode` | OS event trace logger |

Device numbers and loaders are **Confirmed** from the code here and from
[ff_fw_config_msgserv.md](ff_fw_config_msgserv.md).

## USB: who does what

The ATJ227X has one USB 2.0 OTG controller ("AOTG"). The datasheet says it is
dual-role, has a UTMI+ PHY, supports SRP/HNP, works as a host without a hub, and has
2 IN and 2 OUT endpoints besides ep0. It gives no register map.

```
            umonitor.ko   (cable, VBUS, ID pin, OTG state machine, IRQ 22)
              /        \
   device side          host side
   udc.ko               ucore.ko  (USB core: URBs, enumeration, hub/port thread)
   |      \               |
   msc.ko  uvc.ko       uhc.ko    (AOTG host controller driver)
   (disk)  (webcam)       |
                        usb_stor.ko (mass storage class, SCSI disk, /dev/ustorA..)
```

| Module | Side | What it does | Status |
|---|---|---|---|
| `umonitor.ko` | both | Owns the USB IRQ (22, name "aotg_uoc"). Detects PC, charger or OTG device. Runs the OTG A/B state machines. Gives the others callbacks and the transceiver. | **Confirmed** |
| `udc.ko` | device | AOTG device-controller driver ("aotg_udc", version string "Version1.0-May-2006"). Exports the gadget API. | **Confirmed** |
| `msc.ko` | device | Mass-storage gadget (U-disk). Also the switch into ADFU (firmware upgrade) mode. | **Confirmed** |
| `uvc.ko` | device | USB Video Class gadget (PC camera). | **Confirmed** |
| `ucore.ko` | host | USB core: URB API, HCD API, configuration parsing, port handling. Log strings and function names match the Linux USB core. | **Likely** a Linux usbcore port |
| `uhc.ko` | host | AOTG host-controller driver ("aotg_hcd.c", "AOTG_HCD"). | **Confirmed** |
| `usb_stor.ko` | host | USB mass storage class driver plus a small SCSI disk layer. Names match Linux usb-storage (`usb_stor_Bulk_transport`, `usb_stor_control_thread`). | **Likely** a Linux usb-storage port |

The kernel itself also contains a USB gadget for its debug link ("Gadget Stub and
Serial"). See [ff_fw_boot.md, USB debug mode](ff_fw_boot.md#usb-debug-mode).
`umonitor.ko` stays idle when that link is running (see below). **Confirmed**.

### USB identities

| Gadget | VID | PID | Strings | Source |
|---|---|---|---|---|
| U-disk (`msc.ko`) | `0x10D6` | `0x1101` | "actions", "media-player", serial "1234567887654321"; config "Bus-powered"; interface "Mass Storage" | IDs and strings from `usb.app`/`config.txt` at run time; config/interface strings in `msc.ko`. **Confirmed** |
| MTP | `0x10D6` | `0x2300` | — | `config.txt`. **Confirmed** value; no MTP driver is in this module set |
| PC camera (`uvc.ko`) | from `camera.app` (`uvc_runtime_arg`) | from `camera.app` | "USDK130 PC Camera", "USBVideo Class", "Self-powered", "no serial" | **Confirmed** strings; IDs filled at run time |

`0x10D6` is the vendor ID Actions products use. **Likely** (seen in many Actions
devices; not checked against the USB-IF list).

### Descriptors in `msc.ko` (device at `0xC48080F0`)

| Field | Value | Status |
|---|---|---|
| bcdUSB | 2.00 | **Confirmed** |
| Device class | 0 (per interface) | **Confirmed** |
| ep0 max packet, VID, PID, bcdDevice | 0 in the file, filled at run time | **Confirmed** |
| String indexes | manufacturer 1, product 2, serial 3 | **Confirmed** |
| Configuration | 1 interface, attributes `0x80` (bus powered), 500 mA, string 4 "Bus-powered" | **Confirmed** |
| Interface | class 8 (mass storage), subclass 5, protocol `0x50`, string 5 "Mass Storage" | **Confirmed** |
| Endpoints | bulk IN and OUT, 512 bytes high speed, 64 bytes full speed; a device qualifier descriptor is present | **Confirmed** |

Subclass 5 is the old SFF-8070i code; today the USB-IF lists it as obsolete. Protocol
`0x50` is Bulk-Only Transport. Most disks use subclass 6 (SCSI transparent). **Confirmed**
(USB-IF class overview). Why this firmware uses 5 is **Unknown**.

### Descriptors in `uvc.ko` (`.data` at `0xC4C05000`)

| Field | Value | Status |
|---|---|---|
| Device | bcdUSB 2.00, class `0xEF`/2/1 (uses an Interface Association Descriptor); VID/PID 0, filled at run time | **Confirmed** |
| Configuration | 2 interfaces, attributes `0x80`, 500 mA | **Confirmed** |
| IAD | first interface 0, 2 interfaces, function class `0x0E` (video), subclass 3 | **Confirmed** |
| Video control header | UVC 1.00, clock 120 MHz (`0x07270E00`) | **Confirmed** values |
| Format | uncompressed, GUID starts "YUY2", 16 bits per pixel, 2 frame sizes | **Confirmed** |
| Frames | 640×480 and 320×240; default interval 333333; six intervals 333333, 500000, 666666, 1000000, 2000000, 10000000 (units of 100 ns: 30, 20, 15, 10, 5 and 1 fps) | **Confirmed** values |
| Streaming | interface 1 with alternate settings; isochronous IN endpoint with max packet `0x3FC` (1020) and a `0x1400` setting (high bandwidth, 3 × 1024) | **Likely** (field reading) |

The class codes (8 = mass storage, `0x0E` = video, `0xEF`/2/1 = IAD) are **Confirmed**
against the USB-IF class code list.

## `mfp.ko`: pins, GPIO and module clocks

No device node. It installs a kernel API table as MOD `0x1a`
(`api_install(25, 0xCB802BC4)`), so other modules call it with syscall stubs
`0x001A00nn`. **Confirmed**.

Init also reads `/mnt/sdisk/mfp_cfg.bin` and `/mnt/sdisk/gpio_cfg.bin`, then sets up the
USB pins (`0xCB800000`). Fini calls `api_uninstall(25)`. **Confirmed**.

| Slot | Stub | Address | What it does | Status |
|---|---|---|---|---|
| 0 | `0x1A0000` | `0xCB8025F8` | `request_gpio(port, pin)`: port 1–2 (GPIOA/B), pin < 32 | **Confirmed** (log string) |
| 1 | `0x1A0001` | `0xCB8026F4` | `free_gpio` | **Likely** |
| 2 | `0x1A0002` | `0xCB8024A4` | `multip_get_pinowner(mod_id)`: waits on a semaphore for shared pins; prints "%s timeout: pin busy" | **Confirmed** |
| 3 | `0x1A0003` | `0xCB8024C0` | `multip_release_pinowner` | **Confirmed** |
| 4 | `0x1A0004` | `0xCB8027A8` | `enable_module_clk(id)`: reference counted; sets bit `id` in `0xB0010080` (id < 32) or `0xB0010084` | **Confirmed** |
| 5 | `0x1A0005` | `0xCB8028B4` | `disable_module_clk(id)` | **Confirmed** |
| 6 | `0x1A0006` | `0xCB8029B8` | Module reset: clears a bit in `0xB0010088`/`0xB001008C`, waits 10 µs, sets it again | **Likely** |
| 7 | `0x1A0007` | `0xCB800A50` | Drives the `VBUS_SWITCH` pin (USB host power) | **Confirmed** |
| 8 | `0x1A0008` | `0xCB800748` | Drives the `OTG_EN` pin; HDMI drivers call it with 1 | **Likely** a 5 V boost enable |
| 9 | `0x1A0009` | `0xCB8020CC` | `get_gpio(mod_id, name, out)`: looks up a named pin in `gpio_cfg.bin` | **Confirmed** |
| 10 | `0x1A000A` | `0xCB802234` | Returns 0 | **Confirmed** (stub) |

`gpio_cfg.bin` entries are 16 bytes: owner module, port, pin, flags (bits 6–7 type,
bit 0 active level), then a name of up to 12 characters. **Confirmed**.

The clock table at `0xCB804A48` has 70 entries of 12 bytes: id, reference count, reset
bit. Ids 65 and 66 are refused. Id 64 maps to bit 3 of `0xB0010080`. **Confirmed**.

Module ids seen in callers (**Confirmed** call sites; names are my reading):

| Id | Used by |
|---|---|
| 1, 7 | audio/image codecs, `misc.ko` |
| 2 | `fb` |
| 3 | `lcd` |
| 8 | `uhc` |
| `0x0A` | `video_in`, sensor |
| `0x0C`, `0x18` | `tvout` |
| `0x0D` | USB (`umonitor`, `uhc`; pins `VBUS_SWITCH`, `OTG_EN`) |
| `0x0F` | `card` (`CARD_CD` pin, pin owner) |
| `0x11`, `0x12` | `sndrv` |
| `0x17` | shared I²C/pin owner: `fm`, `gsensor`, `key`, `tp`, `hdmi`, `hdmi_mot`, `video_in` |
| `0x19` | `key` |
| `0x1A` | general pins: `VBUS_CD`, `ADAPTER_CD`, `LED_CHARGE`, `EAR_CD`, `FM_RESET`, `POW_ON`, `SDM_NUM0`–`3` |
| `0x1B` | USB (second clock/reset) |
| `0x1D` | `hantro` |
| `0x1E` | `hdmi` |
| `0x20`, `0x21` | `snd_cfg` |

## `misc.ko`: media clock helper

- `register_chrdev(0xFF, "misc", 0xC5C01000)`; driver "misc" with suspend/resume that
  save and restore `0xB0010020`, `0xB0010024` and `0xB02E0000`. **Confirmed**.
- Exports `act_misc_open`, `act_misc_ioctl`, `act_misc_release`. **Confirmed**.
- First open: gets `request_clkadjust`, `free_clkadjust` and `get_clock` from `pm.ko`
  and registers a clock-change callback (`0xC5C00160`) with id 8. **Confirmed**.

| ioctl | Action | Status |
|---|---|---|
| `0x4801` | Use count +1; `enable_module_clk(7)`; `0xB02E0000 |= 0x10`; `0xB0010024 |= 0x1F` | **Confirmed** |
| `0x4802` | Use count −1 | **Confirmed** |
| `0x4803` | Use count +1; `enable_module_clk(1)`; low 4 bits of `0xB0010020` = clock / 91 | **Confirmed** |
| `0x4804` | Use count −1 | **Confirmed** |
| other | −1 | **Confirmed** |

What blocks 1 and 7 are is **Unknown**; **Likely** the audio/video codec engines
(same ids as the codecs).

## `kerninfo.ko`: event queue

Internal name "sysinfo" (source files `sysinfo.c`, `sysinfo_ko.c`). Device
`register_chrdev(0xE5, "sysinfo", 0xC6C010C4)`. **Confirmed**.

- `kerninfo_put_msg(code)` (`0xC6C0011C`) puts a 32-bit code in a 10-slot ring.
  Returns −132 when full. **Confirmed**.
- `kerninfo_get_msg(out)` (`0xC6C00350`) takes one. Returns −35 when empty, −22 for a
  null pointer. **Confirmed**.

`put_msg` also has side effects (code masked with `0xFC0000FF`). **Confirmed**:

| Code | Side effect |
|---|---|
| `0x04000000`, `0x04000002` | `set_voltage_lower_limit(11, 0)` (`pm.ko`) |
| `0x04000001`, `0x04000003` | `set_voltage_lower_limit(0, 0)` |
| `0x0C000000` / `1` / `2` / `3` | card status = 1 / 0 / 2 / 3 |
| `0x08000001` / `2` / `4` | USB-disk status = 0 / 2 / 3 |

| ioctl | Action | Status |
|---|---|---|
| 0 | `put_msg(*arg)` | **Confirmed** |
| 1 | `get_msg(arg)` | **Confirmed** |
| 2 | Disk status for index 0–2 (`/dev/card`, `/dev/ustor`, `/dev/flashu`): 8 bytes {exist flags, access flags}; access = 1 when `match_mnt_dev` fails | **Confirmed** |

At init it calls `nand_get_cap` (`sm.drv`) to set the `flashu` status to 3 or 2.
**Confirmed**.

Codes posted by these drivers (`msg_serv.app` reads them; see
[ff_fw_config_msgserv.md](ff_fw_config_msgserv.md)):

| Poster | Codes |
|---|---|
| `umonitor.ko` | `0x04000000`–`0x04000003`, `0x04000006`, `0x04000007`, `0x0400000A` |
| `card.ko` | `0x0C000001`–`0x0C000003` |
| `usb_stor.ko` | `0x08000002`–`0x08000004` |
| `alarm.ko` | `0x10000000` |
| `uhc.ko`, `ucore.ko`, `charge`, `tvout`, `hdmi_mot` | also call it (codes not all traced) |

## `oem.ko`: chip-ID feature check

There is no device node. A `file_operations` table exists at `0xC9C02000`, but its
handlers are empty and it is never registered. **Confirmed**.

The only export is `get_oem_feature(p)` (`0xC9C00354`). Callers: `gui.so`, `libemu`,
`libg1`, `libmmmfp`, `libp1`, `libsg1`–`3` and `libsound`. They load the module from
`/mnt/sdisk/oem.ko`. **Confirmed**.

What it does (**Confirmed** from code unless marked):

1. **Checks the request.** Bytes 0–31 are a key. Bytes 32–63, decrypted with that key,
   must equal bytes 0–31, else it returns −2. Then it decrypts bytes 64–127.
2. **Reads `/mnt/sdisk/oem.bin`** (3 KB buffer). The file name is built at run time from
   offsets so it is not a plain string. It decrypts parts of the file with a key taken
   from file bytes 64–79.
3. **Runs code from the file.** It disables interrupts. For each 32-byte line it does
   CACHE `0x15` (write back and invalidate the data cache line), then CACHE `0x14`
   (fill the instruction cache line), then zeroes the line in RAM. It calls the buffer
   twice, `f(0,0,0,0)` and `f(0,1,0,0)`; each returns a 64-bit chip-ID word.
   **Likely**: the code lives only in the instruction cache while it runs, so a RAM dump
   does not show it.
4. **Answers.** The feature id (request offset +64) is checked against bit fields of
   the chip ID. Ids handled: `0x1000`, `0x1001`, `0x1002`, `0x1005`, `0x1006`, `0x0702`,
   `0x0501`, `0x0801`. The answer goes to +68. Bytes 0–31 are refilled with `rand()`
   and the reply is encrypted with them.

The cipher has a 64-bit block, an 18-word P table (start values at `0xC9C017FC`) and
S-boxes made from a table at `0xC9C01844` and the constant `0x87234512`; key set-up is
`0xC9C013C0`, encrypt `0xC9C00DCC`, decrypt `0xC9C00E18`. The standard Blowfish start
values (digits of pi) are absent. **Likely** a Blowfish variant with custom tables.

Callers use id `0x1001` for the "vps" check and in `libemu` (see the linked notes).
Related files: `HWCHIPID/oem.bin`, `FWIM/oemo.bin`, `HWCHIPID_W/oemw.bin`, `oem.so`.

## `watchdog.ko`

Device `register_chrdev(0xFA, "wd", 0xCA001004)` → `/dev/wd`. Exports `watchdog_open`,
`watchdog_ioctl`, `watchdog_release`, `watchdog_init_module`,
`watchdog_cleanup_module`. Built without optimisation. **Confirmed**.

- Each open makes a soft watchdog {timeout, elapsed}. **Confirmed**.
- First start (`0xCA000454`): `RTC_WDCTL` (`0xB001801C`) = `0x79`: reset on expiry,
  clock select 100 (≈ 22.2 s), clear. Starts a 500 ms kernel timer. **Confirmed**.
- Each tick (`0xCA0002FC`) adds 500 ms to every soft watchdog. If one with a non-zero
  timeout has run out, it prints "watchdog time out, system restarting ...", disables
  interrupts, writes `0x71` (≈ 176 ms) and spins until reset (`0xCA000210`). Otherwise it
  kicks the hardware (`WDCTL |= 1`). **Confirmed**.
- ioctl 0: timeout = arg (ms), elapsed = 0. Any other command → −1. **Confirmed**.
- Last close: deletes the timer and clears `WDCTL` bits 4–5 (off). **Confirmed**.

The manager sets 20000 ms ([ff_fw_manager.md](ff_fw_manager.md)).

## `alarm.ko`

Device `register_chrdev(0xFE, "alarm", 0xCA405000)`; driver with shutdown, suspend,
resume (`0xCA4005AC`, `0xCA40053C`, `0xCA400580`). Uses `vram_read`, `vram_write`,
`kerninfo_put_msg` and `rtc_get_dateandtime`. `request_irq(10, 0xCA402BFC, …, "alarm")`;
the handler posts `0x10000000`. **Confirmed**.

Alarms are kept in linked lists by "mode" and "clock" number. They are saved in
VRAM (`alarm_store_info_and_release`) and loaded back (`alarm_load_info_and_init`).
**Confirmed** (exports and strings).

| ioctl | Action | Status |
|---|---|---|
| 0 | new alarm | **Confirmed** (log string) |
| 1 | modify | **Confirmed** |
| 2 | delete (mode_no, clock_no) | **Confirmed** |
| 3 | get (mode_no, clock_no) | **Confirmed** |
| 4 | query (mode_no, clock_no, wakeup) | **Confirmed** |
| 5 | "reset alarm": finds the next alarm and programs it into the RTC alarm registers (`0xCA4042A0`) | **Likely** |
| 6 | Removes all clocks of one mode (`0xCA403604`, arg = mode) | **Likely** |
| 7 | Frees both lists (`0xCA403594`, `0xCA403A0C`) | **Likely** |

## `rtc.ko`

Has DWARF; source files under `rtc_lib/actions_internal/` (`rtc_drv.c`,
`rtc_hw_module.c`, `rtc_inner.c`, `rtc_drm.c`, `i2c_comm.c`, `mod.c`). No symbol rows
are given for it (it has its own symbols). **Confirmed**.

- `register_chrdev(0xE6, "rtc", rtc_fops)`; driver shutdown writes the time back to the
  hardware. **Confirmed**.
- Exports `rtc_get_dateandtime` and `rtc_set_dateandtime`, plus `rtc_get/set_time` and
  `rtc_get/set_date`; the last four only print "api not usable, please use
  rtc_*_dateandtime". **Confirmed**.

| ioctl | Action | Status |
|---|---|---|
| 0, 1 | −1 | **Confirmed** |
| 2 | get date and time (`rtc_date_time_t`: date +0, time +20, seconds count +32) | **Confirmed** |
| 3, 4 | get/set DRM time (empty stubs) | **Confirmed** |
| 5 | convert to seconds count (+32) | **Confirmed** |
| 6 | set date and time | **Confirmed** |
| 7 | `rtc_is_poweron_initial` (used by `init.exe`) | **Confirmed** |
| 8 | `rtc_reset(arg)` | **Confirmed** |

Setting the time: interrupts off; clear `RTC_CTL0` bits `0x811`, set the reset bit,
write `RTC_YMD` (with century) and `RTC_DHMS`, then set `0x810`. Reading reads `RTC_YMD`
up to three times ("read date wrong_times %d, need to sync"). **Confirmed**.

## `card.ko`: SD/MMC

Block driver "card" (`register_blkdev`), IRQ 26 (`request_irq(0x1A, 0xD4800008, …,
"card")`). Source paths `mmc/card/card_entry.c`, `mmc/core/*.c`,
`mmc/host/atj227x_mmc.c`; host functions are named `atj213xmmc_*`. **Confirmed**.
The core function names (`mmc_attach_sd`, `mmc_decode_csd`, …) match the Linux MMC
core. **Likely** a port.

- Card-detect pin `CARD_CD` from `get_gpio(0x0F, …)`; shares pins through
  `multip_get_pinowner(0x0F)` and prints `MFP_CTL0`/`MFP_CTL1`. **Confirmed**.
- Uses `request_clkadjust`/`free_clkadjust`/`get_clock` (`pm.ko`) and `jiffies`.
  **Confirmed**.
- Posts `0x0C00000x` messages ("msg_card_in ok", "card out msg"). **Confirmed**.
- Exports (13): `card_init` (called by `msg_serv.app`), `card_rw_via_usb` (used by
  `msc.ko`), `card_dev_ioctl`, `init_blklayer` / `exit_blklayer` (= init/exit),
  `act_open`, `act_release`, `act_blk_request`, `act_blk_register`,
  `act_blk_unregister`, `mmc_suspend_host`, `mmc_resume_host`, `mmc_get_info`.
  **Confirmed**.

`card_dev_ioctl` (`0xD48012B8`):

| Cmd | Action | Status |
|---|---|---|
| `0x0301` | Geometry: 4 heads, 16 sectors, cylinders = sectors / 64. Same number and layout as Linux `HDIO_GETGEO`. | **Likely** |
| `0x0381` | 64-bit capacity if a card is present, else 0 | **Likely** |
| `0x0382` | Writes 512 (sector size) to arg+4 | **Confirmed** |
| `0x0383` | 3 if busy or absent, else a 0/1 state from `0xD48011E8` | **Unknown** meaning |
| `0x0384` | Returns 0 | **Confirmed** |
| `0x0385` | Writes 0 to arg | **Unknown** |
| `0x0386` / `0x0387` | Sets / clears a flag | **Unknown** |
| `0xCAD1` | Returns 0 | **Confirmed** |
| other | −25 (ENOTTY) | **Confirmed** |

## `umonitor.ko`: USB connection monitor

Device `register_chrdev(0x0A, "UsbMonitor", 0xC2808020)`; driver "umonitor". Source
files `uoc.c`, `usbmonitor.c`, `a_fsm.c`, `b_fsm.c`. **Confirmed**.

Arguments come from `config.app` (`umonitor_arg_t`): VBUS threshold, timers, which
signals to use (VBUS, B-valid, ID, D+), and the host power and VBUS-switch pin
settings. **Confirmed**.

Start-up:
1. If `get_run_mode` is non-zero it prints "stub is running already, monitor do
   nothing" and stops. **Confirmed**.
2. Reads the `0x20063` flags. If bit 31 is set and bit 30 clear, it skips start-up
   (**Likely** the USB-print link is using the port). If bit 30 is set it creates
   `/mnt/udisk/debug_log.txt` and hooks printk with `0x20064` into that file.
   **Confirmed** code; nothing in this firmware sets bit 30 (**Likely** dead test code).
3. `request_irq(22, …, "aotg_uoc")`, timers, and the pins `VBUS_CD` (`0x1A`),
   `VBUS_SWITCH` and `OTG_EN` (`0x0D`). **Confirmed**.

Exports (14): `is_extern_irq`, `get_usb_port_mode`, `get_usb_connection`,
`enable_usb_interrupt`, `enable_usb_detection`, `is_detection_running`,
`otg_distinguish_charger`, `register_callbacks_to_uoc`, `unregister_callbacks_from_uoc`,
`otg_set_transceiver`, `otg_get_transceiver`, `uhc_update_uoc_state`, and two data
pointers `uhost_pin_power_en`, `uhost_pin_vbus_switch`. **Confirmed**.

ioctls (base `0x4800`, jump table `0xC28072B8`):

| Cmd | Action | Status |
|---|---|---|
| `0x4800` | `get_usb_connection` | **Confirmed** |
| `0x4801` | −1 | **Confirmed** |
| `0x4802` | `enable_usb_detection(arg)` | **Confirmed** |
| `0x4803` | `is_detection_running` | **Confirmed** |
| `0x4804` | Connection type: 0 = PC host, 1 = charger | **Confirmed** |
| `0x4806` | `enable_usb_interrupt` | **Confirmed** |
| `0x4807` | Reads `PMU_CHARGER` bit 18 | **Confirmed** (bit meaning **Unknown**) |
| `0x4808` | Reads bits 23 and 18 | **Confirmed** (meaning **Unknown**) |
| `0x4809` | Prints and clears a state | **Likely** |
| `0x4820`–`0x482A` | OTG controls: state queries, `aotg_start_srp` (`0x4828`), `aotg_b_request_hnp` (`0x482A`) | **Confirmed** names; others **Likely** |
| others | "wrong cmd" message | **Confirmed** |

`usb.app` uses `0x4821` and `0x4802` ([ff_fw_apps_tools.md](ff_fw_apps_tools.md)).

## `udc.ko`: device controller

No device node; registers a driver "aotg_udc". Exports `usb_gadget_register_driver`,
`usb_gadget_unregister_driver`, `aotg_udc_ctrl`, `fill_fifo_data`,
`throw_array_fifo_data`. Endpoints named `ep1out-bulk`, `ep2in-bulk`, `ep1in-iso`,
`ep1in-int`. Uses DMA ("dma_transfer_4_uvc", "USB- let flash use bus DMA") and from
other modules `enable_usb_detection`, `otg_get_transceiver`, `is_extern_irq`,
`register/unregister_callbacks_to_uoc` and `flash_chg_mode` (`sm.drv`). **Confirmed**.

`config.app` makes `/dev/udc` (`0x0C00`), but no module here registers major 12.
**Likely** unused.

## `msc.ko`: U-disk gadget

Device `register_chrdev(13, "msc", 0xC4808168)`; driver "usb_storage". Source name
`fsg.c`, own version string "21 August 2006". The INQUIRY format `"%-8s%-16s%04x"` and
the `fsg` names match the Linux File-backed Storage Gadget, but the version string
does not (Linux kernels of 2006–2007 carry "28 November 2005"). **Likely** derived from
it. No exports.

The module argument (`0xC48082DC`) holds the task priority and the VID, PID and
release; `usb.app` fills it from `config.txt`. A worker task is created with
`OSTaskCreate`. **Confirmed**.

Uses from other modules: `usb_gadget_register_driver`, `aotg_udc_ctrl`,
`fill_fifo_data`, `throw_array_fifo_data` (`udc.ko`); `card_rw_via_usb` (`card.ko`);
`flash_rw_via_usb`, `nand_adfu_read`, `nand_adfu_write`, `nand_update`,
`update_nand_flash_driver`, `get_nand_page_size` (`sm.drv`); `vram_read`, `vram_write`,
`jiffies`. **Confirmed**.

SCSI commands handled include the usual set plus `0x23`, `0x43` (READ TOC), `0x2F`,
and vendor `0xCB`/`0xCC` ("ADFU_0XCB"/"ADFU_0XCC"). **Confirmed**.

ioctls (`0xC4804C0C`, base `0x4860`, table `0xC480616C`):

| Cmd | Action | Status |
|---|---|---|
| `0x4860` | Set a LUN: index at +44, flags at +48; flag bit 3 opens the backing file | **Likely** |
| `0x4861` | Change LUN attributes; −16 (busy) if the LUN is open | **Likely** |
| `0x4862` | Read status word (`usb.app` reads master/slave status from it) | **Confirmed** |
| `0x4863` | Set master status to 2 (upgrade) | **Likely** |
| `0x4864` | Set a flag and call a gadget operation | **Unknown** |
| `0x4865` | Returns 1 if a state field ≥ 5 | **Unknown** |
| `0x4866` | Returns a global | **Unknown** |
| other | −25 | **Confirmed** |

**Switch to ADFU (firmware upgrade mode)** (`0xC4801C64`). **Confirmed**:
1. A vendor command sets a flag. On the next USB suspend ("adfu suspend comes") it
   prints "MASS PRODUCT SWITCH TO ADFU".
2. Reads NAND sector 0 (MBREC), then the sector at word@128 + word@132.
3. Writes `0x55AA55AA` at +16 and 1 at +20 and writes the sector back.
4. Calls `nand_update` and `update_nand_flash_driver`.
5. Writes `0x40` to AOTG `+0x1A3` (**Likely** soft disconnect), waits 1 s.
6. Resets through the RTC watchdog (`0xC4801D78`: `WDCTL` set to reset mode, 176 ms).

**Likely**: the boot code sees the marker and starts ADFU. See
[ff_fw_boot.md](ff_fw_boot.md).

`hidden_disk.c` adds password-protected vendor commands (change password, get max LUN,
send password, get capacity, read, write, disable access). Its entry `0xC480514C` has
no caller found. **Likely** unused.

## `uvc.ko`: PC camera gadget

Device `register_chrdev(13, "uvc", 0xC4C052A0)` (same major as `msc.ko`; only one is
loaded at a time). fops: open `0xC4C0310C` and release `0xC4C03138` return 0; ioctl
`0xC4C03164`. **Confirmed**.

- Only ioctl `0x48A0` does anything: it calls `do_disconnect` (`0xC4C016C4`), which sets
  a state field to 6. `camera.app` names it `UVC_IOCTL_DO_DISCONNECT`. **Confirmed**.
- Uses `vi_open_inner`, `vi_release_inner`, `vi_ioctl_inner` (`video_in.ko`) for the
  sensor, and the gadget API from `udc.ko`. **Confirmed**.
- Sets the sensor to 640×480 or 320×240 ("set DC640X480!"). **Confirmed**.
- Export: `do_disconnect`. **Confirmed**.

## `ucore.ko`: USB host core

Exports (15): `usb_register`, `usb_deregister`, `usb_alloc_urb`, `usb_free_urb`,
`usb_submit_urb`, `usb_unlink_urb`, `usb_control_msg`, `usb_string`,
`usb_reset_device`, `usb_calc_bus_time`, `usb_hcd_giveback_urb`, `usb_create_hcd`,
`usb_add_hcd`, `usb_remove_hcd`, `usb_poll_port_event`. **Confirmed**.

- Starts a port thread with `OSTaskCreate`. Uses `jiffies`, `kerninfo_put_msg`,
  `enable_usb_interrupt`, `enable_usb_detection`. **Confirmed**.
- Source files `core.c`, `hcd.c`, `message.c`, `config.c`, `urb.c`, `port.c`. **Confirmed**.
  There is no hub driver string; the root port is handled in `port.c`. **Likely** no
  external hub support (the datasheet says the host works without a hub).
- "AddMscDev() idx %d" **Likely** hands mass-storage interfaces to `usb_stor.ko`.

## `uhc.ko`: host controller

Driver "aotg_uhc"; HCD name "AOTG_HCD". Export `aotg_connection_on` (used by
`usb_stor.ko`). Uses from `ucore.ko` the HCD API, from `umonitor.ko` the callbacks,
`enable_usb_interrupt`, `uhc_update_uoc_state`, `otg_get_transceiver`,
`uhost_pin_power_en`, `uhost_pin_vbus_switch`; also `kerninfo_put_msg`, `OSTimeDly`,
`jiffies`. Clock ids `0x0D`, `0x1B`, 8; reset `0x0D`, `0x1B`; `VBUS_SWITCH`; DMA
("request_dma_uhc"). Endpoint errors print `HCIN1ERR`, `HCOUT1ERR`, `HCIN2ERR`.
**Confirmed**.

## `usb_stor.ko`: USB host mass storage

`register_blkdev(0x46, "ustor")`; driver registered. Uses `usb_register`,
`usb_deregister`, URB calls, `usb_reset_device` (`ucore.ko`), `aotg_connection_on`
(`uhc.ko`), `kerninfo_put_msg`, `jiffies`. Posts `0x08000002`–`4`. Has a small SCSI
disk layer (`simple_scsi.c`, "Direct-Access", READ CAPACITY, MODE SENSE) and a quirk
list (Sony memory stick readers, "Miniking Device", "USB Floppy Drive"). No exports.
**Confirmed**. `msg_serv.app` makes `/dev/ustorA`+LUN with minor 8 × LUN
([ff_fw_config_msgserv.md](ff_fw_config_msgserv.md)).

## `uview.ko`: OS event logger

No device node. Uses `OSTCBPrioTbl`, `OSEventTbl`, `OSFlagTbl`, `get_clock`,
`get_voltage`, `get_hook_switch`. Allocates a 1 MB log and stamps events with
`get_ab_timer`. Exports `uview_send_date` (event types `0x80`, `0x90`, `0xB0`, `0x100`),
`uview_flush_sync_data`, `uview_flush_invalid_data`. The kernel's `set_uview_mode`
loads it by name (strings at `0xC0001C84`…`0xC0001CB4`). **Confirmed**. **Likely** a
task/event trace tool for a PC viewer.

## Hardware registers

Cross-checked with the ATJ227X datasheet V1.0. "DS" = described there.

| Address | Name (DS) | Used by | What the code does | DS? |
|---|---|---|---|---|
| `0xB0000020` | `PMU_BDG_CTL` | `rtc` | Bit 12 = "time set" flag | Bit 12 is reserved in DS → **undocumented use** |
| `0xB0000028` | `PMU_CHARGER` | `umonitor`, `uhc` | Bits 18, 23 read | Those bits not described |
| `0xB000002C` | — | `umonitor`, `uhc` | Sets bits 24–27 | Not in DS |
| `0xB0010020`, `0xB0010024` | CMU (divider) | `misc` | Clock dividers | No CMU register map in DS |
| `0xB0010080`, `0xB0010084` | CMU (clock enable) | `mfp`, `umonitor` | One bit per module id | Not in DS |
| `0xB0010088`, `0xB001008C` | CMU (reset) | `mfp` | Reset pulse | Not in DS |
| `0xB0018000` | `RTC_CTL0` | `rtc`, `alarm` | Enable/reset bits | Yes |
| `0xB0018004`, `08` | `RTC_DHMSALM`, `RTC_YMDALM` | `alarm` | Alarm time | Yes |
| `0xB0018010` | `RTC_CTL1` | `alarm` | Alarm IRQ enable/pending | Yes |
| `0xB0018014`, `18` | `RTC_DHMS`, `RTC_YMD` | `rtc`, `alarm` | Time | Yes |
| `0xB001801C` | `RTC_WDCTL` | `watchdog`, `msc` | Values `0x79`, `0x71`, `0x41` | Yes; values match the bit table |
| `0xB0020004` | `INTC_MSK` | `umonitor` | IRQ mask | Yes |
| `0xB0020018` | `INTC_EXTTYPE_CTL` | `mfp`, `umonitor` | ExtIrq0 pin as GPIO for USB pins | Yes |
| `0xB01C0000`–`14` | GPIO A/B out, in, data | `mfp` | Pins | Yes |
| `0xB01C0018`, `1C` | `MFP_CTL0`, `MFP_CTL1` | `mfp`, `card` | Pin mux | Yes |
| `0xB0220000` | DMA | `udc`, `uhc`, `card` | Channels | Not in DS (**Likely** DMA) |
| `0xB0278000` | SD/MMC | `card` | Host controller | Not in DS (**Likely**) |
| `0xB0290000` | AOTG | `umonitor`, `udc`, `uhc`, `msc` | USB controller | DS names the block only |
| `0xB02E0000` | — | `misc` | Bit 4 set | Not in DS |
| `0xB00E01AC`, `AD` | — | `uhc` | Byte access | Not in DS |

AOTG offsets the code uses: device side `+0x01`, `+0x02`, `+0x20`, `+0x100`–`+0x1BF`,
`+0x1E2`, `+0x304`–`+0x348`, `+0x3E2`, `+0x3E4`, `+0x400`–`+0x40C`; host side `+0x00`–`+0xCF`,
`+0x1B4`–`+0x1C7`, `+0x402`–`+0x416`. `msc.ko` reads `+0x1BF` bit 2 as "suspend" and
`umonitor.ko` reports `+0x404` as "USBERES". Register names are **Unknown** (no
public map found).

## Unused or odd

- `oem.ko`: function `0xC9C001B4` reads `kernel_sym("chipid_buf")` ten times and is
  never called. Its fops table is never registered.
- `oem.ko` runs decrypted code from the instruction cache and wipes it from RAM.
- `umonitor.ko`: the bit-30 path (log file `/mnt/udisk/debug_log.txt` plus printk hook)
  can never run here. It posts `0x0400000A` ("pop_up" in `b_fsm.c`), which
  `msg_serv.app` does not handle.
- `msc.ko`: `hidden_disk.c` vendor commands with passwords have no caller found.
- `msc.ko` uses mass-storage subclass 5 (obsolete SFF-8070i) instead of 6.
- `msc.ko` and `uvc.ko` both use char major 13.
- `/dev/udc` (`0x0C00`) is created but nothing registers major 12.
- `alarm.ko` and `card.ko` both use number `0xFE00` (one char, one block).
- `rtc.ko`: four exported time/date functions only print that they are unusable; DRM
  time get/set are empty.
- `rtc.ko` stores a flag in a reserved PMU bit (`0xB0000020` bit 12).
- `mfp.ko` slot 10 is a stub.
- `card.ko` ioctl `0xCAD1` does nothing.

## Not done yet

- Names of the AOTG registers; full `udc.ko`/`uhc.ko` state machines.
- `umonitor.ko` ioctls `0x4820`–`0x482A` in detail; the exact `0x0400000x` meanings.
- `msc.ko` ioctls `0x4864`–`0x4866`; full SCSI table; the `0xCB`/`0xCC` command layout.
- `card.ko` ioctls `0x0383`–`0x0387`; SD controller register names.
- `kerninfo_put_msg` codes from `ucore.ko` and `uhc.ko`.
- `oem.ko`: the meaning of each feature id; the content of `oem.bin`.
- `uview.ko` record format.
- Who uses `/dev/misc` ioctls (callers not searched).

## Sources for outside facts

- Actions ATJ227X datasheet V1.0 (2010-11-26):
  <http://pulkomandy.tk/ATJ227x/Datasheets/ATJ227X_Datasheet_V1.0_101126.pdf>
  (PMU, INTC, GPIO/MFP, RTC and watchdog registers; the AOTG summary).
- USB-IF, *Mass Storage Class Specification Overview* 1.4 (subclass 05h "obsolete, was
  SFF-8070i", 06h SCSI, protocol 50h Bulk-Only):
  <https://www.usb.org/sites/default/files/Mass_Storage_Specification_Overview_v1.4_2-19-2010.pdf>
- USB-IF, *Defined Class Codes* (08h mass storage, 0Eh video, EFh/02h/01h IAD):
  <https://www.usb.org/defined-class-codes>
- Linux `drivers/usb/gadget/file_storage.c`, tags v2.6.19–v2.6.22 (driver version
  string "28 November 2005", INQUIRY format):
  <https://github.com/torvalds/linux/blob/v2.6.19/drivers/usb/gadget/file_storage.c>
- Linux MIPS `cacheops.h` (Fill_I = `0x14`, Hit_Writeback_Inv_D = `0x15`):
  <https://googlers.googlesource.com/maze/linux/+/v2.6.15/include/asm-mips/cacheops.h>
- B. Schneier, Blowfish page (64-bit block, one P-array and four S-boxes initialised
  from the digits of pi): <https://www.schneier.com/academic/blowfish/>
