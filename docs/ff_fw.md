# Firmware 1: `ff.fw`

## Source

Uploaded as three pieces, `ff.fwaa`, `ff.fwab` and `ff.fwac` (output of `split`). Join them in order:

```bash
cat ff.fwaa ff.fwab ff.fwac > ff.fw
```

| Item | Value |
|---|---|
| Size | 69,683,200 bytes (0x04274800) |
| SHA-256 | `a10be263a3bd3dc80750d91438f0e0be3ccecb0cb8d571c9e266ad34b74cd886` |
| SoC vendor | Actions Semiconductor (identified from the container format) |
| Container | Actions **FWU**, format version 3 |

## Outer header (0x00–0x29)

```
0000: 11 22 33 44 55 66 77 88 99 aa bb cc dd ee ff 75   signature
0010: 00 48 27 04                                        fw_size = 0x04274800 (matches file length)
0014: 00 02 00 00                                        block_size = 512
0018: 7e                                                 version byte
0019: e1                                                 unk
001a: 3f ad f8 b0 2e af 67 49 b9 85 5f 63 4e 5e 8e 2e   sig2 -> FWU v3
```

Parse it with `python3 tools/fwu_header.py ff.fw`.

The signature, the version byte, `unk` and `sig2` all match the v3 entry in the
`g_version[]` table of Rockbox's `atjboottool` (`utils/atj2137/atjboottool/fwu.c`).

## Payload

- Entropy is 8.000 bits/byte in every 2 MiB window, and there are no zero bytes.
- No 8-byte or 16-byte block repeats anywhere in the file, so it is not ECB.
- Comparing bytes at distances 1–4096 shows no repeating-key XOR.
- There are no readable strings, and the last 512 bytes are not a plain `FwuTail` block.

So everything after the header is encrypted. Rockbox's `atjboottool` handles FWU v3:
it derives the key with an elliptic-curve step from sector 0 and then decrypts the
image into an AFI or FW container.

## Next steps

1. Decrypt with `atjboottool --fwu` to get the inner AFI/FW image.
2. Unpack the AFI/FW archive into its files (bootloader, system code, resources, games).
3. Identify the CPU core (Actions players are usually MIPS32, sometimes ARM) and load the code into a disassembler.
