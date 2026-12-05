# NinuxOS Mobile - what each version brought

NinuxOS Mobile is a separate line of the system (the owner, 1 December 2026: "mobile ninux should be a separate version
of the OS"): its own version **M0.x.xx** in `VERSION_MOBILE`, raised with every change to the phone, apart from the PC
system's v3.x.xx. The version is drawn on the phone itself - the lock screen's widget, the control centre, the foot of
Settings - so the owner always knows which build is on the phone. How to get it there: docs/XPERIA_PLAY.md.

Newest first.

- **M0.9.55** (4 December 2026)
  - The owner: play mode froze off the cable and ran on it; once it was swapped (the slide closed: play mode, open:
    the normal icons).
  - **Awake off the cable**: on the cable, USB keeps the processor out of its deep idle sleep (power collapse), and in
    that sleep the screen's update can stick. NinuxOS Mobile now keeps it awake itself at the start: a wake lock
    (/sys/power/wake_lock), the power collapse modes off (/sys/module/pm2/modes/cpu0/...), and a latency of 0 asked
    through /dev/cpu_dma_latency, kept open while it runs. It costs battery - to be made smarter once it is proven.
  - **The slide, only the slide**: every switch (EV_SW) was compared with the start - the headphones' or the cable's
    switched play mode too. Now only the switches that can be the slide count (lid 0, 1, keypad slide 10, unknown
    ones past 16), and a D-pad press while the slide is held "closed" turns the start's state round.
  - Put on the phone with `NX_CARRY_PHONE=1 python tools/mobile2.py internal` (the phone memory and the image);
    the program before it is kept as build/carry/phone_m0954.elf.
- **M0.9.54** (2 December 2026)
  - The owner: "fix my calling and receiving calls first - a phone that can't call or receive calls is nothing";
    the dial button said "Calling needs the modem object". Screacher goes to the mobile TODO (T146).
  - **Calls**, through the modem's AT channel (the telephony process):
    - Dial: the Phone app's green button sends ATD<number>; the call's screen shows Calling, Ringing, then the
      time talking; End hangs up (ATH, or AT+CHUP).
    - Receive: RING / +CRING with the caller's number (+CLIP) bring the call's screen from any page (the screen
      woken), the phone rings and vibrates; Answer (ATA) or Decline. A caller who gives up: "missed" after 9 s.
    - The call's state is asked every second (+CLCC: dialing, ringing there, talking, ringing here); NO CARRIER,
      BUSY, NO ANSWER end it, with the reason on the screen.
    - The voice: when the call talks, the earpiece (handset_rx) and the microphone (handset_tx) are switched on and
      ALSA's "Voice" (rx, tx, 1) joins them to the call; every control with "voice" in its name is logged.
  - **The modem's channel, looked for harder**: DTR and RTS raised on each smd channel before asking (a modem's AT
    port is deaf without DTR), AT asked three times, whatever a channel said is logged; and the RPC programs the
    modem offers (/sys/class/oncrpc, the 3000xxxx ones: call manager, messages ...) are listed - if no channel
    answers AT, these are the other way to the modem. The senses page now shows that log even when none answers.
  - The constructor takes up to 1 MB (it was 512 KB; NinuxOS Mobile is 535 KB now): build/carry/loader.img and
    tools/mobile.py changed with it.
  - Seen in the emulator with a modem simulated: a call dialed, ringing, talking (the time), ended; a call coming
    in (its number), answered, talking, ended. On the PLAY it works only if one of its smd channels answers AT.
- **M0.9.53** (2 December 2026)
  - The owner: "they don't listen to each other well, there is no distinct start listen, end listen tone, like
    hello-bye ... do it proper, design it well"; the PLAY's microphone: "handset_tx on 0, its own 2048 x 8, 8000 Hz".
    That rate was the main fault: half of v1's tones (4000 - 5400 Hz) cannot exist in a recording of 8000 Hz.
  - **Screacher v2**, designed as a conversation:
    - All tones between 700 and 3300 Hz - what a phone's microphone passes, under half of 8000 Hz. 17 data tones
      (1000 + 125 k Hz) and two markers, L 700 and H 3300 Hz.
    - **Hello** (L H L H L) opens a frame, **bye** (H L H L H) closes it. The listener has two modes: waiting for a
      hello (strict - only the trill opens anything) and taking notes (looser, until the length is read, the bye
      comes or 1.2 s pass); after a frame the bye's trill is not taken for a new hello.
    - No clock: a value is sung as the tone (previous + 1 + value) mod 17, so a tone never follows itself and each
      change of tone is exactly one symbol - v1 counted a repeated tone by its length, the first thing echo broke.
    - Each frame: kind and number, length, the text, a CRC-16. Kinds: a message, OK, again. The listener answers
      OK (whole) or "again" (broken); the singer, with no OK in 4 s, sings it again - 3 tries, then "never
      confirmed". A message sung again because its OK was lost is not shown twice.
    - Neither listens to itself while singing (but in the self test); the PLAY's ear is deaf to its own song and
      300 ms after it.
  - The PLAY's ear now asks for 8000 Hz first (its own); the page shows the mode (off, hello?, notes, singing, OK?).
  - Tested: the codec at 8000, 16000, 48000 Hz, quiet and loud, noise, echo: 52 of 54 whole (the two others broken
    and so sung again); 30 s of noise and stray marker-like tones: nothing; a message followed by its OK: both read.
    The PLAY in the emulator: a recording of a chord, talk-like sweeps, the PLAY's song, the page's OK and the
    page's own message - both messages read whole, the OK sung back, nothing false; no OK: tries 1, 2, 3, then
    "never confirmed".
- **M0.9.52** (2 December 2026)
  - The owner, Screacher on the PLAY: "mic: handset_tx on -16, no msm_pcm_in -13". The 7x30's recorder
    (qdsp5v2 audio_pcm_in) takes only a read-only open - read + write is refused with -13 ("non tunnel encoding
    is not supported"); it is now opened for reading only. -16 on the microphone: it was on already (the second
    Listen) - said so, and nothing else changes.
- **M0.9.51** (2 December 2026)
  - The owner: "call the Ninux Tones Screacher; it should listen for its own tonalities ... any sound is making it
    dance; Screacher on the phone should be able to listen too". Renamed: **Screacher** (the app, the page:
    tools/mobile/screacher.html; the protocol Screacher v1, unchanged from M0.9.50's).
  - **The PLAY listens**: an ear process opens the microphone (msm_pcm_in: the handset's "tx" device switched on,
    16000 Hz mono asked for, its session routed to the microphone - the ioctl's way and ALSA's "Record" - then
    started). Every 10 ms the 18 tones' strengths over 30 ms, in integers; a tone counts only when it stands 3 times
    over the others and 4 times over the room's noise - speech, music, a knock read as nothing. A B A B opens a
    message; its length and CRC close it. The page shows the tone heard, the tones as they come (< > for the
    markers), the last message (whole or garbled) and the microphone's steps when it does not open.
  - Self test (phone and page): sing and listen at once - the device hears its own speaker. Answer: on sings back
    "OK: ..." (never to an "OK:" - no endless ping-pong).
  - The page: the bars are measured against the room's noise, not against the loudest sound - noise stays low,
    only its own tones light; "a call heard - reading" when A B A B comes.
  - Tested: in the emulator the PLAY's ear read a recording of noise, a chord, a knock, the PLAY's own song and the
    page's answer: 2 messages, both whole, nothing false. The page: the same, and 20 s of noise and sweeping tones
    gave no message.
  - Wi-Fi (the owner's photograph of M0.9.44: START 0, CSCAN 0, 0 networks): Broadcom's scan answers at once and
    takes 2 - 4 s; the results were read before it ended. Now they are waited for (up to 12 s, until there is
    something), and their size and time logged. The PLAY's Wi-Fi is 2.4 GHz only: the A35's hotspot must be on 2.4 GHz.
  - Bluetooth (the inquiry starts, its end never comes): after the patch the chip's sleep mode is switched off
    (Broadcom's 0xFC27, mode 0) - asleep, it waits for a wake line nothing drives here; and the bytes heard during
    the inquiry are counted (none at all, or some not understood).
- **M0.9.50** (2 December 2026)
  - The owner: Wi-Fi and Bluetooth keep tripping on their age - "like in Transformers, the ninux sends a melody and
    the A35 listens and gives a melody back ... in time this page could be a relay page". **Ninux Tones**: devices
    talking by sound, speaker to microphone. NinuxTone v1: 16 tones of 4 bits each (2000 + 200 k Hz), two markers
    (A 1600 Hz, B 5400 Hz), 80 ms a tone with 5 ms ramps; a message is A B A B, then its bytes (the length, the
    text, a CRC-8 of both - the high 4 bits first), then B A. About 6 letters a second, checked end to end.
  - The phone: a new app on home's second page (Tones): write a text, "Sing it" (or "Sing hello", "Sing a test");
    the sound process got a data mode that sings the tones exactly (22050 Hz, the same sine as the melodies),
    the 18 bars show which tone sounds. The speaker must open at 22050 Hz or more (at 8000 Hz the high tones
    cannot exist - the page says so).
  - The other end: tools/mobile/tones.html, one page with no server and nothing to install, for any phone or PC
    with Chrome: Listen (the microphone, its echo cancelling and noise suppression off), it decodes what it hears
    and answers in tones ("OK: " and what it heard), Sing to send its own text. Tested in simulation: the PLAY's
    exact samples, fitted to 44100, 48000 and 22050 Hz as the phone does it, quieter, with an echo and noise -
    decoded whole each time.
  - Next: the PLAY listens (its microphone, msm_pcm_in) - then both ways; later the page relays (to the internet,
    to the PC).
- **M0.9.44** (2 December 2026)
  - The owner's photograph of M0.9.43: **Wi-Fi is up** - bcm4329.ko loaded with its firmware and Sony's calibration
    (0), the interface eth0 came (00:90:4c:11:22:33), brought up (0) - but every scan answered -22. Broadcom's
    Android driver (dhd, built with CSCAN) refuses the standard SIOCSIWSCAN on purpose: it takes only the private
    commands Android's wpa_supplicant sends through SIOCSIWPRIV. Now: "START" (the chip woken, once), then
    "CSCAN " with its TLV head ('S', 1, 0, 0) and the broadcast SSID ('S', 0); the results are read as before
    (SIOCGIWSCAN). The standard scan is tried first and dropped once CSCAN works; a failing scan is logged three
    times only (it filled the log).
- **M0.9.43** (1 December 2026)
  - The owner's photograph of M0.9.42. Wi-Fi: the driver was never loaded since M0.9.41 - the firmware search
    listed its folders into the same name list the modules were then read from, so the module loop saw /system/etc's
    names; now the search runs first. The calibration is Sony's /system/etc/wifi/calibration (the folder's other
    file is wpa_supplicant.conf): given as nvram_path.
  - Bluetooth: the patch went in (bcm4329.hcd, 103 records), the chip answers after it (HCI 4, Broadcom, its
    address), the inquiry starts - but its end never came. Now every reply during the inquiry mode and the inquiry
    is written to the log (e14/0: a command done, e15/0: started, e47 / e34 / e2: a device, e1: the end), and if the
    end does not come, whether the chip still answers at all.
- **M0.9.42** (1 December 2026)
  - The owner: "the typing keyboard is missing backspace - push it inside". Its delete sat at the end of the third
    row, at the screen's very edge, where the PLAY's touch hardly reaches. A second delete is in the bottom row,
    well inside, between space and return (space a little shorter).
  - The radios (the owner's photograph of M0.9.41): fw_bcm4329.bin and bcm4329.hcd found in /system/etc/firmware;
    the driver's load gave nothing to log - it was in already, loaded by M0.9.40 in the same power-on without its
    paths (17). Now a module that is in already is taken out (delete_module) and loaded again with them, each step
    logged. Every name in /system/etc/wifi is written (the calibration is one of its two files), and a .txt there is
    taken as the calibration. The senses page shows 12 lines of the radios' log (the newest 700 letters), and the
    telephony's conversation only while it is still looking.
- **M0.9.41** (1 December 2026)
  - The owner: writing a message - "the keyboard is hidden but a keypress on the right spot gives the letters".
    It was: the system's own pages were drawn before the keyboard was looked for, so the keyboard worked unseen
    (the alarm's and the event's names too). Now the keyboard is drawn first, on whatever page it was opened.
  - **The number: by the keys, or "People >"** - the people already in Messages (who wrote, to whom was written),
    newest first, a tap picks one.
  - **Send from the keyboard**: writing a message, its bar's right word is "Send" (green); the **Search key** sends
    too (on the keyboard and on the message's page; Menu as well); Back keeps the text.
  - **The radios, from the owner's photograph of M0.9.40**: the chip is **Broadcom's BCM4329** (Bluetooth answered:
    HCI 4, maker Broadcom, its address), not TI's. Its Wi-Fi driver (bcm4329.ko) loaded but no interface came:
    Broadcom's driver must be given its firmware and calibration when it loads - now found in /system's firmware
    folders (fw_bcm4329*.bin, not the access point's; nvram / .cal / .txt) and given as "firmware_path= nvram_path=";
    the interface may be wlan0 or eth0. Bluetooth found nobody: Broadcom's chips work on a patch loaded first
    (Android's hciattach does it) - now the .hcd file is found and sent (download minidriver, then its HCI records),
    the chip reset, then the inquiry; its end (done / refused) is in the log. Each step's folders and files are in
    the radios' log on the senses page.
- **M0.9.40** (1 December 2026)
  - The owner: "I want to test Bluetooth and Wi-Fi".
  - **The radios, a process of their own.** At the start (only reading): the SDIO cards and their maker (TI 0x0097:
    the WL1271; Broadcom 0x02d0), the radio switches (rfkill), the network interfaces - the senses page's "Radios"
    and the radios' log (blue).
  - **Wi-Fi switched on (Settings - Wi-Fi):** Android's /system (the NAND partition "system" in /proc/mtd, yaffs2)
    mounted read only; from its modules only the Wi-Fi ones loaded (by name: compat, cfg80211, mac80211, wl12xx /
    wl1271 / dhd), over a few rounds as they need one another; a helper answers the kernel's firmware requests
    (/sys/class/firmware - the name from its uevent, the file from /system's firmware folders); wlan0 brought up;
    a scan (SIOCSIWSCAN / SIOCGIWSCAN) and its results taken apart: each network's name, signal (dBm), channel,
    locked or open - listed on the Wi-Fi page, searched again every 20 s. Nothing is joined yet.
  - **Bluetooth switched on:** its power (the rfkill of type bluetooth), its UART (ttyHS0) raw at 115200 with RTS/CTS,
    and HCI spoken straight to the chip: reset, its version and maker, its own address, the inquiry mode with names
    (extended results), an inquiry of 10 s, the names asked of those that sent none - listed on the Bluetooth page
    with their addresses and signals, every minute. Nothing is paired yet. Tried against a fake chip (a pseudo
    terminal answering HCI as a chip does).
- **M0.9.30** (1 December 2026)
  - The owner: "the file manager need not show anything of the OS, only the user's stuff".
  - **Files shows the owner's things only**: the card, Notes, Messages, Calendar events, Alarms (each with how many,
    each opening its app). The system's own tree (/, /proc, /sys) is gone from it.
  - **The card read as exFAT, read only** (TODO T145, its first part): the partition's boot sector (its fields, not
    its jump - the owner's card has "RRaA" where the jump should be), the FAT followed cluster by cluster (or a run
    when a file says it has no chain), the directories' entry sets (file, stream, names in UTF-16), hidden and system
    entries left out (Windows' "System Volume Information"); folders first, by name; a file's size and kind (text,
    picture, music, a PlayStation disc, video, archive) and a text file's first 8000 bytes. Tried on a test card
    made by mkfs.exfat and tools/mobile/exfat_testcard.py.
  - The owner's photograph of M0.9.20: no smd channel answers AT (smd0, smd7, smd36 silent; smd21, smd27 refuse) -
    Sony's modem speaks only Qualcomm's RPC; that is telephony's next step.
- **M0.9.20** (1 December 2026)
  - The owner: "refactoring and optimisations - it feels sluggish; maybe sub-GPU tricks from the mother system?"
  - **A bug found on the way, there since M0.9.00**: the table of decoded pictures (IMGP) held 64, and the switches'
    recorded frames brought the pack to 79 pictures - the ones past 64 wrote over the memory after the table,
    which is where the switches' states live (VARS). Now it holds 512, and the pack builder refuses more.
  - **The kernel's copy instead of a word at a time** (the PC system's way: its blits are the hardware's own copy):
    the screen takes a block written to its device (pwrite on /dev/fb0 - tried at the start, read back), and the
    page buffers (the zoom's, the slide's two, the sideways page, the menu's background, the wallpaper, the clean
    page) live in one memory file of the RAM disk mapped shared - "the arena" - which a pwrite fills the same way.
    A page's picture is one call instead of 410 000 stores; a slide's frame a row in two calls; a full-width box
    is one row filled and doubled (a dozen calls); an opaque card is one row filled and copied; the zoom copies a
    row that repeats the one above.
  - **Effects over a saved page**: after a page is drawn it is kept (one copy); the ripple's nine frames and the
    press's darkening put back only the rectangles they covered and draw over them - no whole page drawn again.
  - **All pictures decoded at the start by a process of their own** into one shared memory (about 50 MB): no page
    stops to decode itself the first time it is shown.
  - The scrolling cast draws only the letters inside its window (it drew its whole line every 30 ms); the game
    menu's gradient and the wallpaper are made once and copied; the senses page refreshes every 0.6 s, not 0.15 s;
    the tap's dot of the calibration days is off by default (Settings - Display - Show touches).
  - In the emulator a page change now completes in 0.05 - 0.09 s (0.11 - 0.12 s before).
- **M0.9.10** (1 December 2026)
  - The owner: "writing SMS is a must ... it's enough to have pins matching - tell me that telephony is up".
  - **Telephony, a process of its own** (as the sound's): it looks for the modem's AT channel - the MSM7x30's modem
    talks over shared-memory channels (/dev/smd0 first, then every smd channel in /sys/class/tty) - each opened
    without waiting, made raw, asked "AT"; the one that answers OK is the modem. Then: echo off, errors as numbers,
    the radio on if it was off (AT+CFUN), text mode; every 15 s the SIM (AT+CPIN?), the signal (AT+CSQ), the
    registration (AT+CREG?), the operator (AT+COPS?), and the messages that came (AT+CMGL "REC UNREAD" - into
    Messages, then deleted from the SIM). The senses page: "Telephony: the modem answers on smd0", the SIM, the
    operator, the signal and the whole conversation (blue) - or that no channel answers.
  - **Writing an SMS**: Messages' corner has a pencil: the number with the keys of the page, the text with the
    sideways keyboard (160 letters), Send - AT+CMGS, the modem's ">" prompt, the text, Ctrl-Z, its answer; a sent
    message shows in Messages as "To <number>". With no modem reached, Send keeps it in Messages ("Not sent").
    Tried here against a fake modem (a pseudo terminal answering as a modem does): the whole conversation, a
    message received, one sent.
  - Back (or Home) while writing closes the keyboard first on every page (it left the alarm's page before).
  - If no smd channel answers AT on the phone, Sony's modem speaks only Qualcomm's RPC (ONCRPC / QMI) - the next step.
- **M0.9.00** (1 December 2026)
  - The owner: "OK, sound works" (M0.8.03: the stream routed again after the start - that was it).
  - **Calendar events.** "+ New Event" at the right of EVENTS, or a tap on a day of the month: an event page (its
    name written sideways, the day: a day / a week either way, the time: an hour / ten minutes, the sound: Bells,
    Lullaby, Beeps, vibration only, silent), saved in time order; the list under the month, a red dot under every
    day that has one; at its minute it rings as an alarm does (the phone woken). Kept in /events.dat.
  - **The life of the interface** (the owner's list): pages slide in and settle with a little bounce (deeper from
    the right, back from the left, the curtains from above, unlocking from below - the old page drifts a third);
    the place pressed darkens while the finger is on it; a ripple from a tap; a page scrolls past its ends with
    resistance and springs back; the lock screen's picture follows the tilt a little (the clock stays still over
    it); the switches flip in three frames between off and on, recorded from the mockup's own CSS at build time
    (Settings' switches by their knob and colour, the control centre's tiles by their own CSS transitions). The
    slides can be turned off: the game menu - Settings - Page slides.
  - **The zoom for reading**: two fingers zoom any upright page (the system's own too: Files, Themes, the senses);
    zoomed past 1.15 times it stays, one finger moves the page, taps land where they point; pinch back to leave
    (a page change leaves it too).
  - The plan: SMS writing, Wi-Fi, exFAT / FAT / NTFS and the cabinet on the card (TODO T145 - for the PC's Files
    too), the camera, and why a virtual SIM cannot be: docs/MOBILE_ROADMAP.md.
- **M0.8.03** (1 December 2026)
  - The owner's photograph of M0.8.02: session 5 (the host PCM's), routed 0, started 0, Volume set 0 (accepted) -
    and still 0 writes taken: the DSP asks for no buffer. Qualcomm's PCM out joins its stream to the speaker when the
    device-ready news (DEV_RDY) comes while the stream RUNS; we routed before the start, so the news came too early.
    Now, after the start, the stream is routed again both ways - ALSA's "Stream" control (session, device, 1), which
    sends DEV_RDY itself, and the routing ioctl - each answer on the blue line.
  - The speaker's line tells how long the first write has waited ("0 taken, waits 12 s").
  - The texts can be 126 letters long (they were cut at 62).
  - The card: the owner's partition 1 begins "52 52 61 41 58 46 41 54 20 20 20": exFAT's name ("XFAT   ") with its
    first four bytes (the jump, EB 76 90, and the "E") overwritten by "RRaA" - FAT32's FSInfo mark. It is now named
    exFAT by its name alone; the four bytes are noted (Windows' own check of the card may repair them).
- **M0.8.02** (1 December 2026)
  - The owner's photograph of M0.8.01: the speaker started, but **0 writes taken** - the DSP takes nothing; the
    card's mixer has 53 controls, "Volume" has THREE values and was set (session, 100, 0): msm7kv2's Volume is
    session, volume, factor - the kernel divides by the factor, so 0 made the stream silent even if it ran.
    Now: (session, 100, 1). And the PCM out is opened **write only** and started in Android's own order (fill both
    buffers, the session asked, the speaker switched on again, the stream routed, started): opened read + write,
    Qualcomm's decoders take "non-tunnel" mode - the sound goes back to the reader instead of to the speaker, and
    writes wait for a reader that never comes. The session's number is now on the yellow line too.
  - The card (the owner's: mmcblk0 SD "APPSD", 125 GB, partition 1 from sector 32768, its file system not known):
    the senses page now shows how many partitions, partition 1's type and size, how much of the card is free after
    it, and the first 16 bytes of partition 1 - what it really is. The owner chose a part of the card for NinuxOS
    (kept apart from Windows' files, able to grow later): docs/XPERIA_PLAY.md - "The card: a part for NinuxOS".
- **M0.8.01** (1 December 2026)
  - The owner: the D-pad is "swapped up and down with left and right" in the menu and does not work in the games.
    The PLAY's keypad names its keys as the phone stands upright; held sideways they are a quarter turn off. Now,
    sideways, the D-pad is turned back (by the side the picture is turned to); the game menu's Settings has "Turn
    the D-pad" (a quarter more each time, kept) in case the guess is the wrong quarter.
  - The waves: a slow drift of their own when nothing is pressed, pushed faster by the D-pad, slowing again (with
    inertia); they never take more than a third of the phone's time (each frame's drawing is timed), and rest after
    90 s untouched.
  - **The SD card, found and read - nothing written.** /sys/block's first mmcblk whose device is an SD card; its node
    made with the number the kernel gives (the old probe of v3.2.33 guessed it - its ENXIO, errno 6); opened read
    only; its size, name, partition table and file system (exFAT, FAT32, FAT, NTFS, ext) on the senses page; the
    Bench reads 16 MB of it and tells the speed. Writing NinuxOS's cabinet comes next, and only with the owner's word
    on where (the whole card is erased, or a part of it is given).
  - The sound: the owner reports the player stays at 0:00 - the sound process's first write never returns: the DSP
    takes nothing. The senses page (its yellow and blue lines, "writes taken") is what decides the next step.
- **M0.8.00** (1 December 2026)
  - The owner: "I heard nothing" (M0.6.04) - and "it is primarily a gaming phone": a slide-only mode, a PSP-like
    interface. The order agreed: the sound and the slide mode, then the SD card, then a PlayStation (1) emulator.
  - **The sound's volume.** Everything that can be checked starts (speaker on, routed, started, the DSP's audpp
    enabled) - and Android's audio layer for the 7x30 does one thing more: it sets each stream's volume and the
    device's through ALSA's controls (/dev/snd/controlC0, the "msm-audio" card the kernel told of). Now, right after
    the start, every control with "volume" in its name (not the voice's, the microphone's, the recording's) is set to
    its most - a stream's volume with its session, the device's with the speaker's id - and all the card's control
    names are written on the senses page (blue lines) with each answer.
  - **The slide: the game menu.** The gamepad slid out (the kernel's switch, EV_SW; until one is heard, any D-pad or
    cross / square / triangle press means it is open) turns NinuxOS sideways into a menu of its own for the D-pad:
    Settings, Music, Games, Phone across (as the PSP's), their items down, in the theme's colours with a wave. Games:
    Snake, Blocks (PlayStation games and a jumping game shown as coming); Music: the three classics, Stop; Settings:
    the theme, the wallpaper, turning the picture over (if it stands on its head), the senses. Cross opens, Back or
    closing the slide returns to the phone. Also on the second home page: "Games".
  - **Snake and Blocks sideways**: a wide board (36 x 18) for Snake, the well in the middle for Blocks with the score
    at the left and the next piece and the keys at the right. Any page can be drawn sideways now: it is made in a
    buffer of 854 x 480 with the same drawing as everywhere and turned onto the screen; a touch is turned back.
  - The senses page: the slide's switch (its number, its value, open / closed).
  - Security note: there is no PIN yet, so the slide opens the menu as a swipe opens the phone; with the PIN
    (MOBILE_CORE must 2) the slide will ask it first.
- **M0.7.00** (1 December 2026)
  - The owner: "what else can come handy? ... different themes from this Japanese book about colours that complete
    each other ... wallpapers to browse a gallery, a file manager ... a game, Tetris, a Mario-like, Snake". Five new
    apps on the second home page, all drawn by the program (no pictures added to the pack):
    - **Snake**: steered by a swipe, a tap on the side to turn to, or the PLAY's D-pad; faster as it grows; paused when
      left, the best kept while the program runs.
    - **Blocks** (falling blocks): the seven pieces, turns with a step aside at the walls, the landing place shown,
      rows cleared 100 / 300 / 500 / 800 x the level, faster every 10 rows. Touch: drag sideways to move, down to fall,
      tap the well to turn, the four buttons; the PLAY's keys: D-pad left / right / down, up / cross / triangle turn,
      square drops. Both games print "the last key" - if a PLAY button does nothing, its number is there.
    - **Themes**: the colour combinations of **Sanzo Wada** (Haishoku Soukan, 1933-34 - "A Dictionary of Color
      Combinations"): eleven of his four-colour combinations chosen for a dark screen, plus NinuxOS's own. The
      darkest colour of a combination becomes the background, the others the accents. It colours the system's own
      pages (the games, Files, Themes, Metronome, Bench); the mockup's pictures stay as they are.
    - **Gallery**: 24 wallpapers made on the phone from the same combinations (gradients with soft moons, and blocks
      the way Wada's own plates set colours side by side); "Set as background" puts one behind the system's pages.
    - **Files**: the phone's whole file tree (/, /proc, /sys, the ramdisk), folders first, a file shown as text (the
      first 8000 bytes). Read only, and devices, descriptors and the kernel's message pipe are never opened (reading
      them could take the cable's pipe or wait for ever).
    - The theme and the wallpaper are kept (/prefs.dat, while the constructor lives).
  - The sound (the owner's photograph of M0.6.04: "start 0", the DSP's audpp enabled): the senses page named no
    speaker and said 22050 Hz because those lived in the sound process only. Now that process publishes its speaker,
    its rate and **how many writes the speaker has taken** - a number that grows means the DSP takes the sound.
- **M0.6.04** (1 December 2026)
  - The owner: "the phone hanged when I tried to play anything". A write to the PCM out waits until the speaker takes
    the sound - and it waited in the one process that also draws the screen and reads the touch. Now **the sound is a
    process of its own** (forked at the first play): it opens the speaker, fills, starts and writes; a write that
    waits, waits there. The screen's side tells it what to play through a shared page (the tune, the metronome, the
    volume, a new start) and reads back where it is (the place, the beat, the end of a song) and its log. Leaving to
    the constructor ends it first (it holds the speaker).
- **M0.6.03** (1 December 2026)
  - The kernel's words (the owner's photograph): "msm_snddev_poweramp_on: power on amplifier", "module AFETASK:
    READY", the ALSA card "msm-audio (MSM-CARD)" - the speaker and the DSP are up (the enable's -16 is "already on").
    The -5 at AUDIO_START is Qualcomm's audio_out refusing to start before both its buffers hold sound (Android's HAL
    writes first, then starts). Now both buffers (the device's own 4800 x 2) are filled with silence first, then
    started; the senses page shows "fill 4800 4800" before "start".
- **M0.6.02** (1 December 2026)
  - The owner's photograph of the senses: touch cy8ctma300 (protocol B), tilt bma150, battery max17040 100% - all
    found right; the sound: the speaker speaker_stereo_rx (id 6) found, routed (0), but AUDIO_START refuses with -5
    (EIO) at every rate. The answer to switching the speaker on is now written too ("on N"), and the senses page shows
    **the kernel's own words about the sound** (its log, the last lines about audio / adsp / audpp / snddev / pcm /
    codec / acdb / afe) - the driver says there why it refuses. docs/XPERIA_PLAY.md: the phone's ten input devices.
- **M0.6.01** (1 December 2026)
  - The owner: "The speaker: it would not start". The PCM out opens but refuses AUDIO_START. Now a ladder: the
    device's own settings, then 44100, 22050, 48000, 8000 Hz - each opened, set, routed to the speaker, started; the
    first that starts plays (the program makes 22050 Hz and fits it to the rate and the channels taken). Every step's
    answer (the speaker found, its id, the device's own buffer / channels / rate, set / route / start with their
    error numbers) is written on Settings - General - The phone's senses, in yellow - one photograph says what to mend.
  - docs/MOBILE_CORE.md: the owner's security answer (the cable lifted and the "cable flipper", updates from NinuxOS
    as the repository) and the ecosystem (old phones given a maintained system: the bootloader is the gate, each model
    its carry once, newer kernels easier).
- **M0.6.00** (1 December 2026)
  - **The keyboard the right way round**: the owner saw it upright and closing when turned sideways - this phone's
    accelerometer has its X along the long side. The axes are swapped; Edit / Write (and an alarm's name) now wait for
    the phone to be turned ("Turn the phone sideways to type") and the keyboard comes level whichever side it is
    turned to; without the tilt (or with it off in Settings) it comes at once, turned as Settings says.
  - **The sound, the 7x30's way**: the PCM out's commands were numbered wrong (their size is an int, not the
    32-byte settings), and the MSM7x30 plays nothing until a sound device is switched on and the stream routed to it.
    Now /dev/msm_audio_dev_ctrl lists the devices, the speaker ("speaker ... rx", else the handset) is switched on, the
    PCM session routed to it, then started. The Music page, the Metronome and the senses page say which device plays,
    or which step failed.
  - **Metronome** (home's second page): 30 - 240 beats a minute, the first beat higher, four lights, vibrate on the
    beat (it works even if the speaker does not).
  - **Bench** (home's second page): what the phone does in a second - additions, MB copied, whole screens drawn; the
    SD card once the storage object mounts it.
  - The stopwatch's buttons: rounded rectangles.
- **M0.5.00** (1 December 2026) - the owner's second list
  - **Battery**: the icon's bar filled to whole pixels (no empty row); the battery found where the kernel keeps it
    (the first power supply of type Battery - its name differs by phone), "--" if none (never a made-up 82%); the
    senses page says where it reads it.
  - **Airplane and the radios**: a radio switched on turns airplane mode off.
  - **Sliders follow the finger** (brightness, volume) - press and drag.
  - **Vibrate on tap**: 35 ms (15 ms was too short to feel).
  - **Holding a finger: a menu** (a note: Delete; a message: Archive / Delete; an alarm: Delete).
  - **Notes: Write and Edit** in the header open the sideways keyboard at once - no tilt needed. Settings - Display:
    "Sideways keyboard by tilt" (on / off) and "Keyboard turned" (left / right): the keyboard comes level whichever
    way the phone is held.
  - **Messages, real on the phone**: the messages kept (two from the system to start); swipe one left: to the archive
    (and back); the box icon at the top right: the archive; tap: read it; hold: Archive / Delete. Sending and
    receiving come with the modem object.
  - **Phone: a real dial pad** (the number typed, delete); the call says plainly it needs the modem object.
  - **Alarms, a real app**: as many as eight, + Add, each with a name (written sideways), a time, a tune (Bells,
    Lullaby, Beeps, vibration only); the switch on each row; hold: Delete; at its time: the phone wakes, the alarm's
    page, its tune and the vibrator.
  - **PyNamp plays**: Brahms' Lullaby (1868), Beethoven's Ode to Joy (1824), Mozart's Variations K. 265 (1781) -
    made by the phone itself (a soft bell, note by note), sent to the MSM7x30's PCM out; play / pause, next, previous,
    the time and its bar; the control centre shows what really plays (nothing at a fresh start). If the speaker does
    not open, the Music page and the senses page say why.
  - A toast for short answers (as the mockup's own), the swipe up from the bottom works on every page, and long
    pages no longer take that swipe for a scroll.
- **M0.4.00** (1 December 2026) - the owner's list, gone through
  - **Settings' switches sat wrong**: the mockup animates a switch's knob, and its ON picture was taken mid-way (the knob
    still at the left). Now nothing moves when the pictures are taken - every switch is where it is.
  - **A press before the touchscreen was known** was lost (when its name is not one we know) and the lift then looked
    like a swipe from the top: Notifications. The first device with a finger is the touchscreen at once; a lift with
    no press seen is a plain tap.
  - **Settings only what is real**: Airplane (turns the radios off), Wi-Fi and Bluetooth (On / Off shown live, their
    pages say plainly that finding networks comes with the network object), Cellular; **Display & Brightness** (the
    backlight slider, dark by itself after 30 s / 90 s / 5 min / never, calibrate the touch, show touches); **Sounds &
    Haptics** (volume, vibrate on tap, test the vibration - the real vibrator); **General** (the phone, the version,
    the kernel, free memory, uptime, battery - all live; the phone's senses; back to the constructor). The rows
    without anything behind them are gone.
  - **The island is gone**; the cast runs right to left in the status bar, from the clock to the signal.
  - **The torch**: the Xperia PLAY has no camera flash - the screen itself, white at full light (the lock screen's
    button, the control centre, home's second page); a tap turns it off.
  - **Home's second page** (the dots): swipe left - Torch, Senses, Stopwatch, Constructor; swipe right: back.
  - **The calculator is exact to the hundredth**: decimals, 7 / 2 = 3.5, 1.23 x 4 = 4.92, overflow and / 0: Error.
  - **Alarms ring**: their times live and set (an hour or ten minutes either way); at the minute the phone wakes, a
    full screen and the vibrator until tapped. **A stopwatch** (the control centre's Timer, Clock - Stopwatch).
  - **The camera page says plainly** that the camera needs its driver object (on the road map).
- **M0.3.02** (1 December 2026)
  - The owner: "almost nothing runs 100% ... the keyboard doesn't arise because the phone doesn't recognise rotation".
    The image makes only /dev/input/event0..7 and the PLAY has more input devices (touchscreen, keypad, the two game
    touchpads, accelerometer, compass, proximity ...): the accelerometer was likely never opened, and the compass's
    X/Y/Z or the touchpads' fingers could pass for the tilt or the touch. Now every device the kernel has is found
    (/sys/class/input), its node made when missing, and given its ROLE by its NAME: touchscreen, accelerometer,
    touchpad, other sensor - each read only for its role.
  - **Settings - General: the phone's senses**, live: the touch (raw, on the screen, fingers, protocol), the
    calibration, the tilt (X Y Z, upright / sideways), every input device with its role, its events and its name. A
    photograph of it tells what to mend.
  - **Power**: the screen dark / awake; **a double tap on the dark screen wakes it**; Home, Back, Start wake it too;
    90 s untouched: dark by itself. Awake, it is the lock screen.
- **M0.3.01** (1 December 2026)
  - The owner on the phone: "it opens different stuff when I click somewhere, not what is intended; whatever I touch
    sometimes I get into Notifications". The cause was ours: the phone sends "touched" BEFORE "where", and the press
    was taken at once - with the PREVIOUS touch's place. A tap then looked like a swipe from there (a swipe down from
    the top = Notifications). Now the touchscreen is read frame by frame: a press, a move and a lift are handled at the
    frame's end, with the place that frame told (and the lift with the last place the finger had).
  - A tap must stay put (under 36 px); a slide that is no gesture does nothing. The lock screen unlocks only by the
    swipe up (or Start) - a tap at its bottom no longer does.
  - Calibration: three taps on each cross (averaged, the two crosses checked far enough apart, else again).
  - A dot shows for 0.4 s where the phone felt the finger - so a faulty screen and a wrong tap can be told apart.
- **M0.3.00** (1 December 2026)
  - The owner: "the form factor is a bit small ... 2 fingers to zoom the canvas before tapping, elastic zoom back after
    1.5 - 2 sec; the phone would be good to know horizontal from vertical ... in horizontal there's plenty of space for
    a comfortable keyboard; the black rectangle has no meaning ... quality space that can be used for CASTS, where
    something rotates as a new message or notification, like in Wall Street". So:
  - **Two-finger zoom**: pinch any page up to 3x around the fingers; taps then land where they point; 1.6 s after the
    fingers go it eases back. Both multi-touch protocols of Linux (A and B) are read.
  - **Upright / sideways** from the accelerometer (the device that also reports Z; held a quarter of a second, Rotation
    Lock in the control centre keeps it upright). Sideways is for typing.
  - **The cast**: the island is a ticker now - the time and date, the battery, airplane mode, the notes (how many, the
    last one), free memory, uptime, and news first (Note saved, Note deleted ...). Tapping it: the notifications.
  - **Notes, the first app with nothing mocked**: the list is the notes you write (up to six for now); New note, or a
    note, then turn the phone sideways: a full keyboard (letters, 123, shift with capitals after a full stop, delete,
    space, return), Delete and Done; upright again: saved and shown. Kept in /notes.dat while the constructor runs (a
    store that survives the power is the SD-card object, next).
  - The mockup's sample badges (2, 3, 4) taken off the icons: only real counts come back.
  - The constructor (loader.py) takes constructs up to 512 KB now (its file is the same 22 KB - the room is memory);
    NinuxOS Mobile is 92 KB. **loader.img is new: mobile.py boots it.**
- **M0.2.00** (1 December 2026)
  - **The look is the owner's mockup itself.** tools/mobile/build_res.py opens tools/mobile/mockup.html in a browser at
    the phone's size (480 x 854) with the font **Inter** (open, SIL OFL - close to Apple's SF) and **Noto Color Emoji**
    (open), the names NinuxOS's (NET, not Safari; nothing of Apple's), and photographs every screen: the lock screen,
    home, the control centre, the notifications, all 16 apps, the pages of Settings. What is live is left empty and
    written down as a slot: a text (time, date, weekday, battery, memory, uptime, calculator, calendar days), a fill
    (battery bars, sliders, today), a patch (a switch ON), a hit (what a tap does). The pack: build/carry/mobile.res
    (2.2 MB: QOI pictures, Inter as alpha, 204 slots). tools/mobile/preview.py draws it on the PC.
  - phone.py written anew as the pack's player: it gets the pack over the cable right after itself (mobile.py sends
    both) and keeps it as /res.pack; decodes the pictures, draws the slots with Inter; long pages scroll by dragging.
    Live: the clock and date, battery, free memory, uptime, the calendar of the month (today marked), the calculator,
    brightness (the backlight) and volume sliders, the switches (one state for the control centre and Settings;
    airplane turns the radios off), Settings - Display & Brightness calibrates the touch again.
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
