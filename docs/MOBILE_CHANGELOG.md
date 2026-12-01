# NinuxOS Mobile - what each version brought

NinuxOS Mobile is a separate line of the system (the owner, 1 December 2026: "mobile ninux should be a separate version
of the OS"): its own version **M0.x.xx** in `VERSION_MOBILE`, raised with every change to the phone, apart from the PC
system's v3.x.xx. The version is drawn on the phone itself - the lock screen's widget, the control centre, the foot of
Settings - so the owner always knows which build is on the phone. How to get it there: docs/XPERIA_PLAY.md.

Newest first.

- **M0.1.04** (1 December 2026)
  - tools/usbwatch.py: what Windows sees on USB, live (every device that comes or goes, ID, name, driver) - the first
    test of the cable and the port, before fastboot (the owner: "I don't get new devices on the computer").
- **M0.1.03** (1 December 2026)
  - The owner: the script waited, the phone started Android by itself. While it waits, tools/fastboot.py (and so
    mobile.py) now prints every Sony USB device Windows sees, its ID and its driver: 0FCE:0DDE = fastboot (it needs
    WinUSB - Zadig), anything else = Android / charging (the phone did not go into fastboot: the key).
- **M0.1.02** (1 December 2026)
  - The single blue blink: the bootloader is answered only if the PC is already listening. tools/fastboot.py now WAITS
    up to 90 s for the phone (run it first, then Search + cable); **tools/mobile.py** does it all in one command - waits,
    boots the constructor, waits for its pipe, sends NinuxOS Mobile. The step-by-step in docs/XPERIA_PLAY.md rewritten.
- **M0.1.01** (1 December 2026)
  - Its own version line: VERSION_MOBILE, this file; the version on the lock screen, the control centre and Settings.
- **M0.1.00** (1 December 2026; it was shipped inside the PC's v3.2.73)
  - The owner's mockup as the phone's interface: lock screen, home screen, control centre, notifications, Settings
    (switches, brightness, time zone, CALIBRATE TOUCH), Clock, Calculator; build/carry/ninux_phone.img.

Before the split - the carry's first steps, inside the PC's versions:
- v3.2.34: the first shell on the phone (shell.py), the constructor with a first construct inside (ninux_shell.img).
- v3.2.33: the constructor (loader.py) - constructs sent over the cable (pipe_send.py), no fastboot between.
- v3.2.32: a full font and text. v3.2.31: the calibrated touch. v3.2.30: standalone over Sony's kernel (unlocked).
- v3.2.29: first seen on the phone (over a running Android, adb). v3.2.28 / v3.2.27: the boot images, our fastboot.
