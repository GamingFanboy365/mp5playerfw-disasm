# ff.fw: buttons and boot keys

This is traced from `key.bin` (the boot-time key driver, boot file type 13) and
`key.ko` (the run-time key driver). Its labelled listing is
`disasm/ff_fw/key.bin.S`.
- **Key names:** `key.ko` still has its debug info, which gives the key names.
- **Register names:** these come from the ATJ227X datasheet, v1.0.

## Key codes (`key_val_e`)

From `key.ko`'s debug info. Its header file is `usdk227c/case_tp/include/drv/key.h`.
Every key is one bit:

| Bit | Key | Bit | Key |
|---|---|---|---|
| `0x1` | `KEY_VADD` (volume +) | `0x200` | `KEY_R` |
| `0x2` | `KEY_VSUB` (volume −) | `0x400` | `KEY_A` |
| `0x4` | `KEY_SELECT` | `0x800` | `KEY_B` |
| `0x8` | `KEY_START` | `0x1000` | `KEY_X` |
| `0x10` | `KEY_UP` | `0x2000` | `KEY_Y` |
| `0x20` | `KEY_DOWN` | `0x4000` | `KEY_HOME` |
| `0x40` | `KEY_LEFT` | `0x8000` | `KEY_LOCK` |
| `0x80` | `KEY_RIGHT` | `0x10000` | `KEY_ONOFF_SHORT` |
| `0x100` | `KEY_L` | `0x20000` | `KEY_ONOFF_LONG` |
| | | `0x40000`–`0x4000000` | `KEY_RESERVED_1`–`9` |
| | | `0x8000000` | `KEY_RESERVED_MAX` |

`config.txt` agrees on volume: `emu_sound_add = 0x00001` and
`emu_sound_sub = 0x00002`.

## Where the keys come from

### 1. Resistor-ladder buttons (`adc_key_map`)

Several buttons share one wire through different resistors. The PMU's 6-bit
"wire control ADC" reads them:
- It's switched on by `PMU_CTL1` (`0xB0000018`) bit 20, `REMOTEADCEN`.
- It's read from `PMU_BDG_CTL` (`0xB0000020`) bits 18–23, `REMOTEADC6`.

Values 61–63 mean nothing is pressed. The table is the same in `key.bin`
(`0xC0D01828`) and `key.ko` (`adc_key_maps`):

| ADC value | Key |
|---|---|
| 0–2 | `KEY_R` |
| 3–9 | `KEY_START` |
| 10–16 | `KEY_SELECT` |
| 17–21 | `KEY_RESERVED_4` |
| 22–28 | `KEY_L` |
| 29–35 | **`KEY_VSUB`** (volume −) |
| 36–43 | **`KEY_VADD`** (volume +) |
| 44–50 | none (`key.ko` also has 51–55 and 56–60, also none) |

### 2. Key matrix (`KEY_CTL`/`KEY_DAT`, `0xB01A0000`)

This is the chip's 4×2 scan matrix. `key.bin` enables it by writing `0x1FF01` to
`KEY_CTL`. It then inverts the low byte of `KEY_DAT`; the datasheet gives key B00 as
`0xFE`, B01 as `0xFD` and so on.

| Matrix key | B00 | B01 | B02 | B03 | B10 | B11 | B12 | B13 |
|---|---|---|---|---|---|---|---|---|
| Key | `KEY_X` | `KEY_Y` | `KEY_UP` | `KEY_LEFT` | `KEY_A` | `KEY_B` | `KEY_DOWN` | `KEY_RIGHT` |

### 3. Power key (`Standby_ONOFF_INT_CTL`, `0xB0000008`)

- Bit 1 (short press) gives `0x8` and the log line "key power onoff press".
- Bit 0 (long press) gives `KEY_ONOFF_LONG` and "key power onoff long press".

`key.bin` first clears both bits and sets the long-press time to 3 seconds
(`Standby_ONOFF_CTL_WK` = 2). Only a press during the scan itself registers.

### 4. Two more sources

Two more sources are empty in this build: they return 0.

### Remote control (`key.ko` only)

`key.ko` also has an `ir_key_map` for a remote. It isn't used at boot.

| Code | Key | Code | Key |
|---|---|---|---|
| `0x23` | `KEY_RESERVED_4` | `0x29` | `KEY_DOWN` |
| `0x24` | `KEY_RESERVED_3` | `0x2A` | `KEY_VSUB` |
| `0x25` | `KEY_UP` | `0x2B` | `KEY_VADD` |
| `0x26` | `KEY_LEFT` | `0x2F` | `KEY_HOME` |
| `0x27` | `KEY_A` | `0x30` | `KEY_X` |
| `0x28` | `KEY_RIGHT` | | |

## Boot keys (`boot_key_scan`, `0xC0D01354`)

`key.bin`'s entry registers `boot_key_scan` as BREC API group 13, function 0. BREC
calls it once while booting. Here is what it does:
1. Sets up the power key, the matrix and the ADC, and waits 1 ms.
2. ORs together all the sources above.
3. Checks the result in this order; the first match wins:

| Key held | Result | BREC's response |
|---|---|---|
| `KEY_HOME` | −2 | normal boot |
| **Volume +** (`KEY_VADD`) | −1 | **"NOW ENTER ADFU": USB recovery / firmware-upgrade mode** |
| **Volume −** (`KEY_VSUB`) | 2 | "WILL ENTER STUB": run mode 2, the kernel's USB debug mode ([details](ff_fw_boot.md#usb-debug-mode)) |
| `KEY_LOCK` | 3 | "NOW ENTER LOCK": shows `lock_pic.bin`, then `shutoff.bin` mode 2 |
| `KEY_RESERVED_MAX` | 100 | "WILL DISABLE_KERNEL_PRINT" |
| none of these | runs `goto_encrypt_check` (below): 0 = normal boot, −1 = USB recovery | |

**Only two boot keys work in this build.** Volume + gives USB recovery, and
Volume − gives the USB debug mode. Nothing produces `KEY_HOME`, `KEY_LOCK` or
`KEY_RESERVED_MAX`:
- The ADC table doesn't have them.
- The matrix doesn't have them.
- The power key gives only `0x8` or `KEY_ONOFF_LONG`.

So the "home", "lock" and "disable kernel print" paths in `key.bin` and BREC can't be
reached. They're listed in [`ff_fw_unused.md`](ff_fw_unused.md).

Both volume keys sit on the same ADC wire, so they can't be pressed together. Volume +
would win anyway.

## Hardware check (`goto_encrypt_check`, `0xC0D011FC`)

If no boot key is held, `key.bin` checks for an extra chip before letting the device
boot:
1. Prints "Start encrypt".
2. Sets GPIO A13 to input (clears its bit in `GPIO_AOUTEN` (`0xB01C0000`), sets it in
   `GPIO_AINEN`).
3. Up to 6 times:
   1. starts the software I2C bus (`i2c_init`);
   2. writes 1 to register 3 of the device at I2C address **`0xA6`** (7-bit `0x53`);
   3. releases the bus;
   4. reads `GPIO_ADAT` bit 13.
   - If the pin reads 1, it prints "解密成功" ("decryption succeeded"), remembers
     the pass and returns 0.
   - Otherwise it prints "peter 重试" ("retry") and waits 10 ms.
4. After 6 failures it returns **−1**. BREC can't tell that apart from the Volume +
   key, so it **drops into USB recovery mode instead of booting**.

So the firmware only boots on a board where a chip at I2C `0xA6` answers by raising
GPIO A13. **Likely:** this is an anti-cloning check that ties the firmware to the
original board. Which chip it is isn't known.

The I2C pins come from `gpio_cfg.bin`, which has entries named `SDA` and `SCLK`.

## Sources

- ATJ227X Datasheet v1.0 (2010-11-26): `Standby_ONOFF_INT_CTL`,
  `Standby_ONOFF_CTL_WK`, `PMU_CTL1`, `PMU_BDG_CTL`, Key Matrix, GPIO:
  <http://pulkomandy.tk/ATJ227x/Datasheets/ATJ227X_Datasheet_V1.0_101126.pdf>
