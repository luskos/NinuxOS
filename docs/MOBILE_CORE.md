# NinuxOS Mobile - one core with the PC: what is a must, what is optional

The owner, 1 December 2026: "let's revise what we need, what is a must and what is optional, security before it all;
can we use for files databases as in non-mobile, making both compatible to one another will be nice and a must; we
are building an ecosystem - Ninux devices should handshake alright when joined and be accommodated alright ... in
its core the mobile Ninux must resemble the core of the non-mobile, at least for security reasons."

This paper sets NinuxOS Mobile (today: one program, phone.py, over Sony's kernel) against what the PC system already
is, and says the order of work. **Nothing below is decided until the owner says so** - it is the proposal.

## Where Mobile stands against the PC core - honestly

| The PC core has | Mobile today | Gap |
|---|---|---|
| **The Sentinel**: every kernel suit and object checked at the start against a list signed with Ed25519 | the constructor runs ANY construct sent over the cable - unsigned | **the biggest hole**: anyone with a cable and a PC can run their code on the phone |
| **The key (T140)**: the data locked to the stick + a PIN (KEK = SHA-256 x 100 000; each sector its own stream), a recovery code, master / guest | a swipe unlocks; notes, messages, alarms lie open in RAM | no lock, no encryption |
| **The cabinet**: objects (ASMO: DATA + META + sockets) in a table at sector 481, drawers, no file system | notes.dat, msgs.dat, alarms.dat - plain files in the ramdisk, gone at power off | not ASMO, not a cabinet, not kept |
| **The database** (docs/BAZA.md): tables as objects, SELECT / INSERT / UPDATE / DELETE, all-or-nothing writes | none | |
| **Parcels and handles** (docs/PROTOCOLS.md): `name@machine`, Ed25519-signed ASMO parcels | none | |
| **Memory set aside at the start** (api_memory over the kernel's own pool) | mmap asked of Linux piece by piece | different, and Linux's |
| **Floors (T95)**: the kernel guarded below, programs above | phone.py runs as root, as Linux's first child | everything is one floor |

The last row is the honest core of it: on the phone **Linux is the kernel, not NinuxOS** - Sony's 2.6.32 drives the
hardware, and NinuxOS Mobile is a program on top. So "the same core" means: the same security rules, the same object
and storage formats, the same protocols - carried out by a NinuxOS layer that sits over Linux and lets nothing past it.

## MUST - in this order (security first)

1. **Signed constructs (the Sentinel on the phone).** The constructor refuses any construct and any pack whose
   Ed25519 signature is not by the NinuxOS build key - the same key and the same check the PC's Sentinel uses
   (tools/sign, the kernel's own ed25519 - ported to the constructor in PyTon/ARM). The loader is then the phone's
   Sentinel; the key never leaves the PC. *Small, and it closes the biggest hole.*
2. **A real lock: the PIN.** The lock screen asks a PIN (a key pad as the mockup's dial pad); wrong 5 times: a wait
   that grows. Double tap / Power still wake it - to the PIN, not past it.
3. **Storage: the SD card, as a cabinet.** The card mounted (it failed with errno 6 in v3.2.33 - find its mmc host)
   and NOT used as a FAT/ext file system: a raw NinuxOS cabinet on the card, **the same format as the PC's** (the
   table at its sector 481, drawers, ASMO objects). Notes, messages, alarms, settings become ASMO objects in it.
   *This is what makes the two compatible: a card written by the phone reads in the PC and the other way round.*
4. **The card locked with the key's own scheme (T140).** The cabinet on the card is a locked volume exactly as on
   the PC's disk: a data key wrapped by KEK = SHA-256 x 100 000 ("NinuxOS key 1" | salt | the phone's secret | PIN),
   a recovery code, each sector its own stream. The phone's secret is kept in its RAM-less place (to be found: the
   TA partition is gone with the unlock; a file on the card wrapped by the PIN is the fallback). Lose the phone: the
   card is unreadable without the PIN or the recovery code.
5. **The database on the card**: the same tables (docs/BAZA.md's core: SELECT / INSERT / UPDATE / DELETE, all-or-
   nothing writes) - Messages, Notes, Alarms, Calendar's events become tables, not my ad-hoc files.
6. **The handshake: Ninux devices meet.** A device is a handle `name@machine` with an Ed25519 key pair (docs/
   PROTOCOLS.md). Two meet (first over the USB cable we already have, later the network): each shows the other's
   key's fingerprint on its screen, the owner confirms once, the PC's key signs the phone's (master / guest of T140),
   and from then on they exchange signed parcels: a note, a message, a cabinet object, an update strain (vDNA).
7. **Memory set aside at the start**, as the PC does: one pool asked once, NinuxOS's own allocator over it - no
   piecemeal mmap; a program cannot grow past its share.
8. **The floors on the phone**: phone.py split - a small guarded part (the key, the PIN, the signatures, the
   cabinet's writes) and the apps above it that can only ask it. Linux's own users and permissions do the guarding
   (the guarded part as root, the apps as an unprivileged user that cannot open the card or the key).

## SHOULD - after the musts

- **The sound** (in progress - see below), the **modem** (SMS, calls), **Wi-Fi** - the phone's hardware objects.
- **Updates as vDNA strains** (T136) - the same strains as the PC, signed, applied by the constructor.
- **Interfaces from HTML + CSS** for every new page, as now (the mockup pipeline), so the PC's desk and the phone
  share one way of drawing.

## OPTIONAL - worth it, not before the musts

- **The GPU (Adreno 205)** for games - see the next part.
- **Vatman on the phone** - circuits as ARM code, NEON rows (docs/MOBILE_ROADMAP.md, the last part).
- Health from the accelerometer, Weather / Maps / Mail with the network, the camera.

## Faster rendering for games: banked memory as a 2D / 4D matrix (the owner's question)

**What is real in it:** laying memory out as blocks of blocks IS how fast graphics is done. A picture kept line after
line is slow to read in 2D (a step down jumps a whole line - out of the cache). Kept as **tiles of 2 x 2, tiles of
those, and so on** (the "Z-order" / Morton layout: a 4D index - block row, block column, row in block, column in block
- or deeper), neighbours in both directions sit close in memory, so a texture read, a blur, a 3D sampler or a sprite
blit stays in the cache. Every GPU does this to its textures ("swizzling"). On the PLAY's single Scorpion core with
256 KB of cache it can make texture-heavy drawing noticeably faster for 2D access in any direction - how much is to be measured on
the phone (the Bench page), not promised; nothing for plain line-by-line copies (those are already the best case).

**What it does not do:** stacking banks does not add memory bandwidth - the chips deliver what they deliver; the
matrix only stops wasting it. And the screen itself must be fed line after line (msm_fb), so the last step is always
a linear copy.

**The real lever for games on the Xperia PLAY is its GPU, the Adreno 205** (OpenGL ES 2.0 class). Sony's kernel has its
driver (kgsl: /dev/kgsl-3d0) - what is closed is Qualcomm's user part. The open freedreno project worked out the
Adreno 2xx command stream from exactly this kind of chip: so NinuxOS can drive it itself, as T142 does for the PC's
GPU - a large job, optional, after the musts.

So, if wanted: (a) a tiled (Z-order) picture format for NinuxOS's textures and sprites - a small, measurable step
(the Bench page can show before / after); (b) the Adreno path later.

## The sound - still silent

M0.6.00 switches the speaker on and routes the stream the 7x30's way - and the owner hears nothing yet. Which step
fails is written on the phone: **the Music page's last line, or Settings - General - The phone's senses ("The
speaker: ...")**. That one line decides the fix: no device msm_pcm_out (the node), not routed (the device list's
layout or the session), or "playing to speaker_..." but silent (the volume / the amplifier - then the next step is
the codec's volume, which the Sony kernel sets through the same control device).
