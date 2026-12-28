# vendor/samsung/j13g

Closed files of the Samsung Galaxy J1 3G (SM-J100H) for LineageOS 16.0 on Linux 4.19. Only what the open drivers cannot do without:

| File | What for |
|---|---|
| `brcmfmac43430-sdio.bin`, `.txt` | Wi-Fi firmware and board settings, for normal use and hotspot |
| `BCM43430A1.hcd` | Bluetooth firmware |
| `sr541.fw`, `sr200pc20.fw` | Settings for the back and front camera sensors, converted from the tables in Samsung's camera library |
| `gpsd` | Broadcom's GPS program: starts the receiver and calculates the position. The receiver's protocol is not public |

`gpsd` is the only one of them that runs on the main processor; the others are programs for the Wi-Fi and Bluetooth chips, and settings. H.264 decoding, the GPS library and the modem part of GPS are open now: see `docs/closed-files.md` in `android_hardware_sprd_sc7727s-common`.

They come from Samsung's firmware for this phone. `proprietary-files.txt` has their checksums. The branches for the 3.10 kernel hold many more files; none of them is used here.
