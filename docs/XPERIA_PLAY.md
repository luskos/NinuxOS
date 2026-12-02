# The Xperia PLAY (R800i) - NinuxOS on the owner's own phone (T125, the carry)

Everything this one phone needs, in one place, so the device can be rebuilt and recovered without any
website. Written 15 October 2026, the day NinuxOS first booted standalone on it. Keep it current.

The big Sony blobs it refers to (firmware, kernel) are **not in git** - they are large and Sony's. They live
beside this repo in `Ninux/phone/R800i/` (same place as `zadig-2.9.exe`), and go on the stick with the build.
`Ninux/phone/R800i/MANIFEST.txt` lists them with their SHA-256 so a copy can be checked.

## The device

| | |
|---|---|
| Model | Sony Ericsson Xperia PLAY, **R800i** (2011) |
| Chipset | Qualcomm **MSM7x30** (Snapdragon S2, Adreno 205), ARMv7 |
| Android | **2.3.4** Gingerbread, firmware **4.0.2.A.0.69** (World) |
| Kernel | Linux **2.6.32.9-perf** (Sony), taken from `kernel.sin` |
| Screen | **480 x 854**, 32-bit, msm_fb; the red/blue order is opposite to QEMU |
| IMEI | **357302042916709** |
| Serial (fastboot) | **CB5A1DHEGD** |
| Bootloader | unlock-allowed, and **UNLOCKED** on 15 Oct 2026 |

## What the phone itself says it has (seen on it, 1 December 2026 - M0.6.01's senses page)

| event | role | name |
|---|---|---|
| 0 | keys | msm_pmic_pwr_key (Power) |
| 1 | pad | keypad-game-zeus (the slide-out game keys) |
| 2 | pad | synaptics_touchpad (the two round touchpads) |
| 3 | touch | **cy8ctma300_touch** (Cypress; multi-touch protocol B) |
| 4 | pad | keypad-zeus (Back, Home, Menu, Search, volume) |
| 5 | tilt | **bma150** (1 g = about 117; X runs along the long side) |
| 6 | keys | gp2ap002a00f (the proximity / light sensor) |
| 7, 8 | keys | simple_remote, simple_remote_appkey (the headset's buttons) |
| 9 | sensor | compass |

Ten input devices - more than the image's event0..7, which is why the tilt was never heard before M0.3.02.
Battery: **max17040** (/sys/class/power_supply/max17040/capacity). Sound: /dev/msm_audio_dev_ctrl lists
**speaker_stereo_rx (id 6)**; routing the PCM session to it answers 0; **AUDIO_START answers -5 (EIO) at every rate** - until both buffers are written first (M0.6.03). The kernel logs "power on amplifier", "AFETASK: READY" and an ALSA card "msm-audio (MSM-CARD)".

## Bootloader unlock (done - permanent)

The owner chose to unlock and boot our own kernel (not to root Android). It is done and cannot be undone.

- The unlock code for **this IMEI** is `0xAA830D42BA88DFC0`. It came from Sony's generator at
  **opendevices.sony.net** (`.../get-started/unlock-bootloader`, still live; "Xperia PLAY" is in the device
  list; enter IMEI 1; no CAPTCHA appeared). A different phone needs its own code for its own IMEI.
- It was applied with our own fastboot: `python tools/fastboot.py oem unlock 0xAA830D42BA88DFC0` -> `OKAY`,
  which **factory-resets** the phone and erases the DRM keys in the TA partition. The phone was second-hand
  with nothing to keep.

## The three USB modes, and the key for each

Power the phone fully off first (pull the battery 5 s if it will not die).

| Mode | How | Light | Used for |
|---|---|---|---|
| **Fastboot** | hold **Search** (the magnifier) while plugging the cable | **blue** | `fastboot boot`, `oem unlock` |
| **Flashmode** | hold **Back** while plugging the cable | **green** | restoring the FTF firmware (un-brick) |
| **ADB** | normal Android, USB in MSC mode | - | `adb` (NinuxOS over Android, the old way) |

Driver (Windows 11): Google's drivers will not bind these, so **Zadig** (`Ninux/phone/zadig-2.9.exe`) puts
**WinUSB** on the interface. Fastboot interface is **"S1Boot Fastboot", USB ID 0FCE 0DDE**; the ADB interface's
ID ends **615D**. Our `tools/fastboot.py` and `tools/adb.py` then find the phone by Sony's VID 0FCE - no
Google driver, nothing to install. `python tools/fastboot.py devices` should answer `product R800i`.

## NinuxOS Mobile has its own version

Since M0.1.01 the phone's system has its own version line - `VERSION_MOBILE` (M0.x.xx), its history in
docs/MOBILE_CHANGELOG.md - apart from the PC's v3.x.xx. The version is on the phone's lock screen (the right widget),
in the control centre and at the foot of Settings.

## Step by step - NinuxOS Mobile onto the phone

Nothing below writes to the phone: `fastboot boot` runs from RAM once; a restart brings Android back.
Commands are typed in a console in `C:\Users\Vatlot\Desktop\Ninux\NinuxOS_v3`.

**THE RULE (M0.2.00): the PC script runs FIRST, then the phone goes in.** Sony's bootloader keeps the blue light only
while the PC talks to it; if nothing answers the moment the cable goes in, it blinks blue once and leaves. So the script
must already be waiting. Every command of tools/fastboot.py now waits up to 90 s for the phone, and one script does all:

**0. First: does Windows see the phone at all?** `python tools/usbwatch.py`, then plug the phone in (Android running,
or switched off) and pull it out. A `+ came: 0FCE:...` line must appear. If nothing comes at all: the cable carries
no data (a charge-only cable - use the one that worked in October, or any cable that shows a phone's files on a PC),
or the port (try each port of the laptop, no hub). Only when a 0FCE line comes is fastboot worth trying.

**1. One command - NinuxOS Mobile onto the phone**
1. Unplug the cable from the phone (it may stay in the laptop). Battery out, 10 seconds, battery in. Do not press Power.
2. In the console: `python tools/mobile.py` - it says "waiting for the phone".
3. NOW hold **Search** (the magnifier) and put the cable into the phone. Keep holding until the console says
   **found the phone** (the light is blue and stays). Let go.
4. The script boots the constructor (`fastboot: boot - OKAY`, the light goes off), waits for it on the cable and sends
   NinuxOS Mobile (`pipe_send: write ok`). The phone shows the calibration cross.
5. Calibrate: tap the red cross twice (top left), then twice (bottom right). The lock screen says M0.2.00.
6. Back on the lock screen returns to the constructor; `python tools/pipe_send.py build/carry/phone.elf` sends it again.

The one image instead (NinuxOS Mobile inside it, nothing sent after; new, not yet tried on the phone):
`python tools/mobile.py --image build/carry/ninux_phone.img`, then steps 3 and 5.

**While it waits it says what Windows sees**: `Windows sees 0FCE:0DDE FASTBOOT` = right (with driver WinUSB; if
not, Zadig at that moment); any other 0FCE:xxxx = the phone is in Android / charging, it did not go into fastboot;
nothing at all = Windows sees no phone (the cable, the port).

**If it still blinks once**, with the script waiting: the battery (NinuxOS does not charge it yet - charge it in
Android an hour), the key let go too soon, a USB 3 port (try another port / a USB 2 hub), or the driver (Device
Manager while blue: "S1Boot Fastboot" with WinUSB; if not, Zadig on it). If the console says found but the boot fails,
send its words.

**3. Back to Android**: take the battery out and put it back, press Power.

## Boot NinuxOS on it

`fastboot boot` loads to RAM and runs once - **nothing is written to the phone**. A reboot brings Android back;
re-enter fastboot (Search + cable) to boot NinuxOS again.

```
python tools/fastboot.py boot build/carry/ninux_play.img
```

## NinuxOS Mobile (M0.6.01) - the owner's mockup as the phone's face

Three files make it: `build/carry/loader.img` (Sony's kernel + the constructor), `build/carry/phone.elf` (the program,
57 KB - pyton/examples/carry/phone.py) and `build/carry/mobile.res` (its look, 2.2 MB - the mockup's screens, Inter,
the slots). `python tools/mobile.py` sends all three in order. The phone keeps the look as /res.pack while the
constructor runs, so `python tools/pipe_send.py build/carry/phone.elf` alone starts it again after Back.

Rebuild (here, not on Windows - it needs playwright and Chromium):
```
python3 tools/mobile/build_res.py                     # the mockup -> build/carry/mobile.res
python3 tools/mobile/preview.py build/carry/mobile.res /tmp/pv --hits    # every page as a PNG, the tap regions outlined
python3 pyton/py2many.py pyton/examples/carry/phone.py --target armlinux --out build/ph
```
Two fingers: pinch to zoom, it comes back by itself. Sideways (in Notes): the keyboard. The island: the cast (tap: notifications).
On the phone: the lock screen - swipe up (or Start); the top of the screen - down from the left: notifications, from the
right: the control centre (a tap there works too); up from the bottom bar: back; Back - back, on the lock screen to the
constructor; Home - home. Long pages (Settings) scroll by dragging. Settings - Display & Brightness: the touch again.

**Use the `.img`, not the `.elf`.** This bootloader refuses the Sony-form ELF with `FAIL Not an android image`;
it wants the Android boot image (`ANDROID!` header). `boot - OKAY` and the phone draws NINUXOS / CARRY and it
stays, because there is no Android to redraw over it. (The unlock/boot cycle drops the phone out of fastboot -
give it a moment on the Sony logo and re-enter.)

## Screacher - talking to another device by sound (v2, M0.9.53)

1. Copy `tools/mobile/screacher.html` to the other device (the A35, a laptop) and open it in Chrome. Tap **Listen**
   and allow the microphone. **Self test** there first: it sings and hears itself - then its microphone works.
2. On the PLAY: home, second page, **Screacher** -> **Listen**, then **Self test** (the PLAY hears its own speaker).
3. Then between the two: "Sing hello" on one; the other takes notes after the hello trill, shows the message and
   sings OK; the singer shows "confirmed" - or sings it again (3 tries). Both sides must be v2 (M0.9.53 and today's page).
   10-30 cm apart, speaker to microphone, a quiet room, the volume up.

Other sounds move the page's bars a little but are never read: only the call (A B A B) opens a message. If the PLAY's
microphone does not open, its steps are on the Screacher page - photograph it. If Chrome will not give the microphone
to a file, put the page on any https address (GitHub Pages) and open it there.

## Rebuild the boot image from source

The init program is `pyton/examples/carry/screen.py`, compiled for `armlinux` (A32 as a Linux program).

```
# 1. our program -> the init ELF  (build/carry/armlinux/ninux_arm)
python pyton/py2many.py pyton/examples/carry/screen.py --target armlinux --out build/carry

# 2. the kernel out of Sony's kernel.sin  (once; play.zImage is kept in the pack)
python tools/carry.py kernel ../phone/R800i/kernel.sin build/carry/play.zImage

# 3. the kernel + our init -> ninux_play.elf (Sony form) and ninux_play.img (Android form)
python tools/carry.py bootimg build/carry/play.zImage build/carry/armlinux/ninux_arm build/carry/ninux_play
```

Hardware constants (already baked into `tools/carry.py`, MSM7x30): kernel loads at **0x00208000**, ramdisk at
**0x01000000**, page **4096**, base **0x00200000**, cmdline `console=ttyMSM1 androidboot.hardware=semc`.

## If it ever bricks - restore stock Android

Right now **we cannot brick it**: we only ever `fastboot boot` (RAM), and nothing is flashed. The one permanent
change made so far is the bootloader unlock. Bricking becomes possible only if we later *flash* NinuxOS into the
phone (our `fastboot.py` has **no `flash` on purpose** - only `boot`).

To restore if a future permanent flash goes wrong:
1. Enter **flashmode** (power off, hold **Back**, plug the cable -> **green** light).
2. Flash the stock firmware **`Ninux/phone/R800i/R800i_4.0.2.A.0.69_World.ftf`**. Today that means a third-party
   flasher (Flashtool / newflasher); a NinuxOS flashmode writer is not built yet (it would be the counterpart of
   `fastboot.py boot`). The FTF is the whole stock image - flashing it returns the phone to 2.3.4 as it shipped.
3. The bootloader stays unlocked (unlock is not undone by a firmware flash).

## The recovery pack - `Ninux/phone/R800i/` (off git, on the stick)

| File | What | Replaceable? |
|---|---|---|
| `R800i_4.0.2.A.0.69_World.ftf` | stock firmware (289 MB) - the un-brick image | no - keep it |
| `kernel.sin` | Sony's kernel wrapper - source of the zImage | no - keep it |
| `play.zImage` | the kernel extracted from kernel.sin | yes (step 2 above) |
| `ninux_play.img` | the ready boot image | yes (steps 1-3 above) |
| `../zadig-2.9.exe` | the WinUSB driver installer | download again if lost |

See `Ninux/phone/R800i/MANIFEST.txt` for SHA-256 sums.

## Roadmap - the mobile version, in order

The way from a demo to the real NinuxOS on the phone. Each step is tried on the phone the same way:
`python tools/fastboot.py boot build/carry/ninux_play.img` (re-enter fastboot first: off, hold Search, plug in -> blue).

- [x] **The screen** - NinuxOS draws, the screen is ours, no Android (v3.2.29).
- [x] **The keys** - the gamepad and slide keyboard read over /dev/input; the D-pad moves a cursor, the game
      buttons colour it (v3.2.30).
- [x] **The pointer** - the touchscreen (multi-touch ABS_MT_POSITION_X/Y) moves the cursor, calibrated by tapping
      two opposite corners (twice each, averaged); Select re-runs it. (The touch range is ~966x853, not the 480x854
      of the panel, so calibration is needed.) NOTE: keep the carry's init ELF lean - a ~25 KB build with deep
      nested ifs would not boot on the real phone (it ran in QEMU but reset to Android); ~24 KB boots.
- [ ] **Tilt** - the accelerometer (plain ABS_X/Y/Z: lift the Sony-logo end and the cursor drifts right, etc.) as a
      control the owner wants kept - a tilt-to-steer or tilt-to-scroll mode, separate from the touch pointer.
- [ ] **Text** - a full font (all letters, digits, punctuation - today only the ten letters of NINUXOS CARRY and the
      digits), lines of text, a scrolling console on the framebuffer.
- [ ] **A shell** - type on the slide-out keyboard, see the words, run one; the phone's first NinuxOS prompt.
- [ ] **PyTon over armlinux** - the full PyTon runtime built for `armlinux`, so NinuxOS programs (not just this one
      hand-written low-PyTon screen) run on the phone. The big step: it turns the carry into the real system.
- [ ] **The seed and objects** - the object system and a first real program (calc, notepad) on the phone.
- [ ] **The desk** - windows, the theme, the taskbar, drawn on the phone and driven by the gamepad and the touch.
- [ ] **Storage** - read and write the phone's own flash, a place for NinuxOS's files and database.
- [ ] **The rest of the hardware** - sound, the cameras, Wi-Fi/Bluetooth/the phone radio, the sensors - each later.
- [ ] **Permanent install** - a flashmode writer (the counterpart of `fastboot.py boot`) to put NinuxOS into the
      phone for good, instead of booting from RAM; the FTF in the recovery pack stays, to restore Android if wanted.


## The card: a part for NinuxOS (the owner's choice, 1 December 2026)

The owner: "give NinuxOS an allocation, just in case - if it can re-allocate from the inside, nice". So the card is
shared: Windows' own part (exFAT - music, photos, PlayStation discs later) and NinuxOS's part (its cabinet, the same
format as the PC's, locked as the PC's disk is). NinuxOS will **only ever write into space no partition uses** - it
adds its own partition there and never touches Windows' part.

Making the room (in Windows - it cannot shrink an exFAT part, so the card is laid out again; **copy off what is on
the card first**, everything on it is lost in step 3):
1. The card in the PC (a reader, or the phone as a card reader under Android).
2. Win + X - Disk Management; find the card (125 GB, removable) - be sure it is the card.
3. Right click its volume - Delete Volume.
4. Right click the free space - New Simple Volume - size **111 000 MB** (leaves about 16 GB at the end), exFAT.
5. Leave the rest **Unallocated**. Copy the files back.

The phone's senses page then shows "free after it: about 16 000 MB". The next NinuxOS Mobile asks (with a
confirmation on the phone) to make NinuxOS's part there. Growing it later from inside NinuxOS: into free space after
it, always; into Windows' part only where exFAT's own map says its last clusters are empty - checked first, never
guessed.
