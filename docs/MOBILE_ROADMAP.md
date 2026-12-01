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
| 4 | Clock: alarms that ring, timer, stopwatch | the clock is real | the vibrator (/sys/class/timed_output/vibrator), the speaker (#7); a timer object | low |
| 5 | Calculator | REAL, whole numbers | decimals (fixed point), % and +/- as a real one | low |
| 6 | Calendar | the month is real | events: an object with dates, written with the sideways keyboard | low |
| 7 | Music (PyNamp) | picture | the sound out (msm_pcm / the audio of the MSM7x30 in Sony's kernel), files from #3 | medium |
| 8 | Photos | picture | pictures from #3, decoded (JPEG) | medium |
| 9 | Health | picture | steps from the accelerometer (already read); the rest is not measurable here | low |
| 10 | Settings | switches kept, brightness real | Wi-Fi / Bluetooth / cellular made to switch the real radios (#11-#13) | - |
| 11 | Messages (SMS) | picture | the modem: Qualcomm's AMSS behind the shared-memory channels (smd) - AT commands for SMS | high |
| 12 | Phone (calls) | picture | the modem as #11, plus the call's sound path | high |
| 13 | NET, Mail, Weather, Maps | picture | the network: Wi-Fi (the chip's driver and firmware in Sony's kernel, WPA) or the modem's data; then NinuxOS's own NET | high |
| 14 | Camera | picture | the MSM camera driver - closed and complicated | very high |
| 15 | Wallet | picture | the NinuxOS key (T140) as the phone's own: the key, not money | medium |

Shared, all along: text input everywhere a field is (the sideways keyboard of Notes, made one object); the pinch
zoom; the cast taking news from every object (a new message, an alarm, a low battery).
