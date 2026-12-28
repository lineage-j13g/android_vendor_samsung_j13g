# vendor/samsung/j13g

Closed files of the Samsung Galaxy J1 3G (SM-J100H) for LineageOS 16.0 on Linux 4.19. Only what the open drivers cannot do without:

| File | What for |
|---|---|
| `brcmfmac43430-sdio.bin`, `.txt` | Wi-Fi firmware and board settings, for normal use and hotspot |
| `BCM43430A1.hcd` | Bluetooth firmware |
| `libomx_avcdec_hw_sprd.so` | H.264 decoding on the phone's codec |
| `sr541.fw`, `sr200pc20.fw` | Settings for the back and front camera sensors, converted from the tables in Samsung's camera library |
| `gpsd`, `gps.default.so`, `libsprd_agps_agent.so` | Broadcom's GPS software; the receiver's protocol is not public |

They come from Samsung's firmware for this phone. `proprietary-files.txt` has their checksums. The branches for the 3.10 kernel hold many more files; none of them is used here.
