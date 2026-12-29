# vendor/samsung/j13g

Closed files of the Samsung Galaxy J1 3G (SM-J100H) for LineageOS 16.0 on Linux 4.19. Only what the open drivers cannot do without:

| File | What for |
|---|---|
| `brcmfmac43430-sdio.bin`, `.clm_blob` | Wi-Fi firmware from linux-firmware, for normal use and hotspot. Free to pass on under `LICENCE.cypress`, not open source |
| `brcmfmac43430-sdio.txt` | Samsung's Wi-Fi settings for this board |
| `stock/brcmfmac43430-sdio.bin` | Samsung's older Wi-Fi firmware, only used after `setprop persist.vendor.wifi.stock_fw 1` |
| `BCM43430A1.hcd` | Samsung's Bluetooth firmware |
| `sr541.txt` | Settings for the back camera's sensor, from Samsung's camera library. The build makes `sr541.fw` out of them and an open program |
| `sc8830-avcenc.bin` | 3 KB that the video codec chip loads to encode H.264: code tables and a small program. The encoder around it is open |
| `gpsd` | Broadcom's GPS program: starts the receiver and calculates the position. The receiver's protocol is not public |

`gpsd` is the only one of them that runs on the main processor; the others are programs for the Wi-Fi, Bluetooth and video chips, and settings. H.264 decoding and encoding, the GPS library, the modem part of GPS, the front camera's settings and the program for the back camera's sensor are open now: see `docs/closed-files.md` in `android_hardware_sprd_sc7727s-common`.

But for linux-firmware's two files, they come from Samsung's firmware for this phone. `proprietary-files.txt` has their checksums. The branches for the 3.10 kernel hold many more files; none of them is used here.
