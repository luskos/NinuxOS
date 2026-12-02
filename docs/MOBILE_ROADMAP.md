# NinuxOS Mobile - from zero to hero: nothing mocked up

The owner, 1 December 2026: "I expect making it from 0 to hero, nothing mocked up - everything packed in it workable."
Every app of the mockup is today either REAL (its object works) or a PICTURE (the mockup's page, waiting). This is the
order to make them real on the Xperia PLAY (R800i, MSM7x30, Sony's 2.6.32 kernel under us), easiest and most useful
first. Each line: what the object needs from the phone, and the risk.

| # | App / part | State | What it takes | Risk |
|---|---|---|---|---|
| 1 | Lock screen, home, control centre, cast | REAL (M0.3.00) | - | - |
| 2 | Notes | REAL (M0.3.00), kept while the constructor runs | a store that survives power: #3 | - |
| 3 | **Storage** (the SD card / the flash) | not yet | the microSD did not mount (errno 6 in v3.2.33): find its block device and mmc host; or a partition of the internal flash of our own | low |
| 4 | Clock: alarms that ring, timer, stopwatch | REAL (M0.5.00): up to 8 alarms, named, tunes, stopwatch | the sound of an alarm (#7); a countdown timer | low |
| 5 | Calculator | REAL (M0.4.00), exact to the hundredth | more places, a memory | low |
| 6 | Calendar | the month is real | events: an object with dates, written with the sideways keyboard | low |
| 7 | Music (PyNamp) | REAL player (M0.5.00), three classics synthesised; the speaker to be confirmed on the phone | the sound out (msm_pcm / the audio of the MSM7x30 in Sony's kernel), files from #3 | medium |
| 8 | Photos | picture | pictures from #3, decoded (JPEG) | medium |
| 9 | Health | picture | steps from the accelerometer (already read); the rest is not measurable here | low |
| 10 | Settings | REAL rows only (M0.4.00): display, sounds, general, the senses | Wi-Fi / Bluetooth / cellular made to switch the real radios (#11-#13) | - |
| 11 | Messages (SMS) | REAL on the phone (M0.5.00): kept, archive, delete; sending / receiving | the modem: Qualcomm's AMSS behind the shared-memory channels (smd) - AT commands for SMS | high |
| 12 | Phone (calls) | dial pad REAL (M0.5.00); calls | the modem as #11, plus the call's sound path | high |
| 13 | NET, Mail, Weather, Maps | picture | the network: Wi-Fi (the chip's driver and firmware in Sony's kernel, WPA) or the modem's data; then NinuxOS's own NET | high |
| 14 | Camera | picture | the MSM camera driver - closed and complicated | very high |
| 15 | Wallet | picture | the NinuxOS key (T140) as the phone's own: the key, not money | medium |
| 16 | Search (home) | picture | search the apps and the notes by name (the sideways keyboard) | low |
| 17 | Torch | REAL (M0.4.00): the screen (the PLAY has no flash) | - | - |
| 18 | Snake, Blocks (falling blocks) | REAL (M0.7.00): touch and the PLAY's own D-pad / cross / square / triangle | - | - |
| 19 | Themes | REAL (M0.7.00): eleven of Sanzo Wada's colour combinations + NinuxOS's own, for the system's own pages | the mockup's pages (pictures) in a theme: the pack made once per theme (its size) | low |
| 20 | Gallery | REAL (M0.7.00): 24 wallpapers made on the phone from the combinations; one as the background of the system's pages | photos: Photos (#8) | - |
| 21 | Files | REAL (M0.7.00): the phone's whole file tree, read only (devices not opened) | the card (#3); copy / delete only after the PIN (security) | low |
| 22 | The slide's game menu (PSP-like) | REAL (M0.8.00): sideways, D-pad, Snake and Blocks sideways | PlayStation games in it (#29) | - |
| 29 | PlayStation (1) games | not yet | the SD card (#3), the sound (#7), PCSX-ReARMed (open, made for ARM Linux handhelds without a GPU: the framebuffer, evdev) built for the PLAY; the owner's own discs and BIOS (or its own HLE BIOS). PSP games: no - MIPS, they need PPSSPP and the Adreno's closed user driver, and God of War is too heavy for this phone even on Android | medium |
| 31 | Calendar events | REAL (M0.9.00): + New Event or a tap on a day; name, day, time, sound; they ring at their time | events repeating (each week, each year) | - |
| 32 | Messages: writing an SMS | REAL (M0.9.10) over the modem's AT channel, if this modem has one (tried against a fake modem); kept when no modem answers | if Sony's modem has no AT channel: Qualcomm's RPC (ONCRPC / QMI) to the modem - larger | medium |
| 33 | Wi-Fi: finding networks (the owner's hotspot from his A35) | M0.9.40: to be tried on the phone - /system mounted, the modules and firmware, wlan0 up, a scan; next: joining (WPA2) | the PLAY's Wi-Fi chip (TI wl1271 in Sony's kernel, its firmware file from the phone's own Android), switched on, a scan through the kernel's wireless calls, then WPA2 (the four-way handshake, written in NinuxOS) and DHCP | high |
| 34 | exFAT, FAT, NTFS, the native cabinet on the card | not yet - TODO T145, a must for the PC too | read first, then write; the cabinet in its own partition (docs/XPERIA_PLAY.md) | medium |
| 35 | A virtual SIM (eSIM) | no. The eUICC's workings are public (GSMA SGP.22), but a profile is sent only to a chip holding a key certified by the GSMA, and a modem of 2011 reads only a SIM on its contacts - a SIM in memory would be neither; copying a real SIM's secret would be fraud | a real SIM, full size (a micro SIM in an adapter) | - |
| 36 | The life of the interface | REAL (M0.9.00): pages slide in and settle, a press darkens, a ripple, scrolling springs past the ends, the lock screen follows the tilt, the switches flip in frames recorded from the mockup's own CSS, the zoom stays for reading | icons shrinking when pressed (needs the icons apart from the wallpaper in the pack) | - |
| 30 | A jumping game (platformer) | not yet | tiles, a scrolling world, the D-pad - code only, the Bench shows if it keeps 30 frames | low |
| 37 | Talking by sound (Screacher) | REAL both ways (M0.9.51, the PLAY's ear seen in the emulator): the PLAY sings and listens, tools/mobile/screacher.html on any phone or PC listens and answers | the page as a relay (to the internet, to the PC); faster tones | low |
| 23 | Sound recorder + player | not yet | the sound out first (#7), then the microphone (msm_pcm_in, the same driver family) | medium |
| 24 | Archive | not yet | NinuxOS's own (ASMO objects packed into one, as the PC) - after the cabinet (MOBILE_CORE must 3) | low |
| 25 | Messenger (Ninux to Ninux) | not yet | the handshake (MOBILE_CORE must 6); over the cable first, the network later | medium |
| 26 | SIM manager | not yet | the modem (#11): the SIM is reached only through it (PIN, contacts on the SIM, the operator) | high |
| 27 | Security manager | not yet | the musts' own page: signed constructs, the PIN, the cable lock, the log of refused tries | low |
| 28 | QR reader | not yet | the camera (#14) | very high |

Shared, all along: text input everywhere a field is (the sideways keyboard of Notes, made one object); the pinch
zoom; the cast taking news from every object (a new message, an alarm, a low battery).

## The 128 GB card and Vatman (the owner, 1 December 2026: "use the memory card for Vatman, to speed the system up?")

Answered plainly: **no speed comes from the card.** Vatman's gains (test/vatman/RESULTS.md) come from a circuit turned
into machine code (13 times), rows given to all the cores (4 times) and wide instructions (2.8 times) - and for rows far
larger than the caches, "the memory is the limit". A microSD card behind this 2011 phone's controller reads perhaps 10 -
20 MB a second; the phone's own RAM copies hundreds of MB a second (the Bench page measures it): computing out of the
card would be tens of times SLOWER than out of RAM, and wear the card. What does fit the Xperia PLAY: Vatman's circuits
as ARM code, and NEON (the Scorpion core's 128-bit wide instructions) for rows - one core only, so no cores to share.
**The card IS worth having for storage**: the notes, messages and alarms that survive the power, music and pictures,
Vatman's circuits and data kept between runs. That is #3 above (the card did not mount in v3.2.33 - errno 6), next.
