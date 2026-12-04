# The conversation

`2026-10-11_recovery_to_v3.0.87.zip` is the export of the Claude Code session in which NinuxOS
v2.9.59 was brought back and v3 was started: the whole transcript with every command that was
run and its output. It is the record of how each file of this project was made. It ends shortly
before v3.0.87 was committed. One file holds the whole conversation; a later export replaces it
(the older ones stay in the history of git).

`2026-10-11_v3.0.87_to_v3.2.34.zip` holds the two sessions that followed: the one in which v3.0.87
was committed and the plan after it agreed (its replies kept being stopped, so the owner began anew),
and the one in which the assembler of the project was written (v3.0.88) and seven more processors
were given backs (v3.0.89) the full PyTon was laid over low PyTon (v3.0.90) objects were made to come later (v3.0.91), and the owner's idea of Trainman, the conductor of memory, was talked
through and begun (v3.0.92).

In short, in the order it happened:

1. The project folder turned out to be destroyed: recovered from a lost partition, 237 of 310
   files held foreign data (right names and sizes, wrong contents). Only files under ~700 bytes
   were real. A second copy (Desktop\ppp\Ninux) was the same, byte for byte.
2. A stick made with `puffer GO` was read sector by sector. The first reading was damaged:
   Windows had mounted the stick as FAT12 and written `System Volume Information` over sectors
   19, 44 and 45. With USB write protection on
   (`HKLM\SYSTEM\CurrentControlSet\Control\StorageDevicePolicies`, `WriteProtect` = 1) the second
   reading was clean -> `disk.img`, v2.9.59.
3. The format of an ASMO v4 object was read from the objects themselves, the 165 objects were
   taken out of the cabinet, the PyTon sources and the pages unwrapped.
4. The boot sector was written back by hand (`boot/Boot.kasm`); for the kernel a tool was made
   (`tools/kdis/kdis.py`) that follows the code, writes NASM source and compares the result with
   the original: the same 220000 bytes.
5. The image put together from the recovered parts was run in QEMU: the start, the shell commands,
   the desktop and 30 programs. Found: Bags faults when closed, Support shows Puffer's text,
   the Sentinel reports one changed object.
6. v2.9.60: the build script, Puffus for Windows, the documentation, the backup on GitHub.
7. v3.0.0: py2asm written anew (try / except, lambda, def inside def, *args, sets; no class),
   compared with real Python on Windows; the source container; TODO: winlolz / linlolz, Greek
   file endings.
8. v3.0.01: the folder NinuxOS_v3 and DIRECTIVE.md; the system's functions found in the old
   runtime and connected in py2asm; Calc and ASMONCRAFT compile for NinuxOS.
9. v3.0.02: the rest of the system's functions; 16 of the 20 programs compile.
10. v3.0.03: the build writes the version into the kernel's texts; Socials goes on the list.
11. v3.0.04: the seals of a build read from the image (the extension's SHA-256, the Sentinel's
    list and its key, the table of the cabinet); the build adds objects and signs; every
    compiled object as source.
12. v3.0.05: the kernel's tables found, its source without a byte left unread; the kernel suits
    as source and signed by the build.
13. v3.0.06: the list of system tests (docs/TESTS.md).
14. v3.0.07: the fonts; what the system still lacks as an operating system; the owner's notes.
15. v3.0.08: the system measured against macOS, Windows, Linux and Android.
16. v3.0.09: the owner's design written down (no installing, no permissions, no web; NET, relays, vDNA).
17. v3.0.10: the order of work - 35 things in six steps.
18. v3.0.11: the owner's work order - the boot sector, the build, the font tool, Bags, Files, Settings, Alt + *, five users, the protocols.
19. v3.0.12: the project inside the system (the drawer project); the other dialects as an idea.
20. v3.0.13: py2asm compiles all 20 programs; --compare.
21. v3.0.14: the build follows a changed kernel (Kernel.sym.inc); what the functions say; the multiplexer read.
22. v3.0.15: the quick test in QEMU - it starts and the new things work; Settings on the desk.
23. v3.0.16: programs live on when the desktop is left.
24. v3.0.17: can the kernel be moved - tried, not yet; what was found.
25. v3.0.18: the kernel read again; its extension can be moved.
26. v3.0.19: the command tasks.
27. v3.0.20: PyTon programs give memory back.
28. v3.0.21: cores solo and bench; the room for kernel code.
29. v3.0.22: the first real names in the kernel.
30. v3.0.23: the keyboard on the screen of the shell.
31. v3.0.24: the table of the cabinet twice; the keyboard by a click in the corner.
32. v3.0.25: the silent backup and its pool.
33. v3.0.26: the desktop read through and named (docs/DESKTOP.md).
34. v3.0.27: pictures in py2asm; Bags with the real icons.
35. v3.0.28: Desk2 - the desktop written anew in PyTon; desk NAME.
36. v3.0.29: Desk2 - the card, the menus, the start menu, moving icons.
37. v3.0.30: Desk2 - a bag over the desk, the curtain, more desktops.
38. v3.0.31: Desk2 - the system's own menu on an object.
39. v3.0.32: the screen split in 4 or 9.
40. v3.0.33: the dialects - c2asm, c++2asm, c#2asm, java2asm, js2asm.
41. v3.0.34: letters of other sizes; the USB-C link, NET Express, Fast Reels into TODO.
42. v3.0.35: the loader reads the copy of the table; what a program is handed; 91 names, New.kasm.
43. v3.0.36: Socials and the parcel in code; Zipper into TODO.
44. v3.0.37: where Photon, Puffer, Tuner and META really are; the Matrix screen saver into TODO.
45. v3.0.38: the full test in QEMU - what works, what does not; Support and the Sentinel mended.
46. v3.0.39: the decisions of the conversations written into the architecture document.
47. v3.0.40: the description of the system (docs/OPISANIE.md).
48. v3.0.41: META local or global, games streamed as objects - written down.
49. v3.0.42: the supercluster - shared disk, shared computing, finding; written down.
50. v3.0.43: pow-spc and content kept by caches - written down.
51. v3.0.44: the fair trade - information for processor time, verified by a chain.
52. v3.0.45: unallocated space, winlolz and linlolz planned; Desk2 works on the machine as `desk desk2`.
53. v3.0.46: a desk by its name, no read error on a small disk, five people tried.
54. v3.0.47: the image begins with nobody; the disk drivers are there already.
55. v3.0.48: `parts` - the partitions of a SATA disk (the first step of winlolz).
56. v3.0.49: `lolz P` - `files` reads a FAT32 partition of an inner disk.
57. v3.0.50: 92 more names in the kernel.
58. v3.0.51: the test of the guard found a hole (identity 0) - closed.
59. v3.0.52: `acpi`, 51 more names, three things for later (grey mode, layers, dragged icon).
60. v3.0.53: 57 more names (the suits, the Sentinel, ACPI).
61. v3.0.54: pack_git.py - the project to git sealed with a password; 15 more names.
62. v3.0.55: the unread functions placed by the part they lie in.
63. v3.0.56: no fn_ left - about 400 named by what they do, 513 placed and waiting to be read.
64. v3.0.57: the core of the kernel read to the end; the gates named.
65. v3.0.58: the small functions of the extension read and named (160): the multiplexer, the old PyTon's code writer, Ed25519 and SHA-512, USB, install, the GPU, Photon.
66. v3.0.59: the suits' small functions and the extension's mid-size ones read and named (about 115): files and Tuner, the network, xHCI and USB sticks, HID, the old PyTon's expressions, Ed25519's points, the GPU's queues.
67. v3.0.60: the larger functions named from their beginning, what they call and who calls them (74): the loader, the multiplexer's windows, the old PyTon's statements, the network (ARP, IP, TCP, DHCP, Meta Net), update, sound, USB transfers. The project now goes to GitHub sealed (branch sealed).
68. v3.0.61: every function of the kernel and of the four suits has a name for what it does - the last 62 named from their bodies (Photon's tables, Tuner, the network's ARP, IP, TCP and DHCP, HD Audio, update's check of an image). Where a comment in renames.txt begins with 'by its use' or 'by its text' the body was not read to its end.
69. v3.0.62: `tune volt N`; the bare addresses of k_tools mended (the words of tune were lost since v3.0.49).
70. v3.0.63: Tuner and Puffer cut out of k_tools into suits of their own (k_tuner, k_puffer).
71. v3.0.64: `acpi devices` - the first part of the reader of AML; the unsealed tags taken off GitHub.
72. v3.0.65: `battery` - the reader of ACPI written in PyTon and run by the kernel in ring 0.
73. v3.0.66: `acpi i2c`, `acpi touch`, `wifi` - the touchpad on I2C described and asked; the Wi-Fi card found.
74. v3.0.67: files reads NTFS - the object lolz, written in PyTon, asked when the volume is not FAT32
75. v3.0.68: files reads exFAT and ext2/3/4; files get *; kasm lists six suits
76. v3.0.69: the battery's per cent on the desk's taskbar
77. v3.0.70: the guard's refusal seen in a window; All at once 9 seen
78. v3.0.71: TODO: Ask through a relay, an importer, formats for pages, the cable between two computers, a phone as a screen
79. v3.0.72: usbc - what could join this machine to another (USB controllers by kind, UCSI, network cards)
80. v3.0.73: usbc finds the xHCI debug capability - the way one host controller can answer another
81. v3.0.74: link - one machine answers another over a USB cable through the xHCI debug capability (first step)
82. v3.0.75: the start by UEFI written anew (boot/Uefi.kasm -> BOOTX64.EFI in a FAT volume of the image); seen in QEMU with UEFI firmware
83. v3.0.76: the UEFI start reads 64 sectors at a time, finds the extension by its mark too, and says what it read when it is not the kernel
84. v3.0.77: import PATH - a source from another stick comes in as a script object and `build` compiles it; the object lolz reads FAT12/16/32 and finds the volume itself
85. v3.0.78: pictures with see-through dots: the kernel mixes a dot with what is under it, PNG files become pictures at the build (pictures/) and inside the system (import pic.png), the program Layers shows it
86. v3.0.79: install N FREE - the system in the unallocated space of a disk, with no line in the table of partitions; a loader in the first sector starts it or, at a key, the other system
87. v3.0.80: py2asm for many machines and the seed of the kernel: one source in low PyTon compiled for x86-64, x86-32, RISC-V 64/32, ARM64, MIPS, LoongArch, PowerPC64 and s390x, each started in QEMU; x86 written out for NASM, YASM, FASM, MASM and GNU as (Intel and AT&T)
88. v3.0.81: the seed of the kernel on ARM Cortex-M, Xtensa and AVR too: all ten processors of the owner's list (twelve targets) compiled, started in QEMU and compared byte for byte
89. v3.0.82: py2asm --syntax: a program of NinuxOS written for YASM, FASM, MASM and GNU as (Intel and AT&T) too - pyton/asm2many.py reads NASM's opened text and writes the others; the reading proved by assembling it back to the same bytes
90. v3.0.83: the texts for YASM and GNU as (Intel and AT&T) tried with those assemblers: the x86 seed starts from each, two Windows programs run and print the same, four objects of NinuxOS assemble; FASM and MASM still not on this machine
91. v3.0.84: the text for FASM tried with flat assembler 1.73.35: the x86 seed starts from it, two Windows programs run and print the same, four objects assemble; of the five texts only MASM is left unproved
92. v3.0.85: more kinds of the same processors: the seed on MIPS little-endian, MIPS64 (both ends), ARM of 32 bits (Cortex-A15) and a second AVR chip (ATmega1280) - seventeen targets start in QEMU
93. v3.0.86: the seed on PowerPC of 32 bits, SPARC and OpenRISC: twenty targets start in QEMU; the owner's idea of old phones and devices written down with what it takes
241. v3.2.34: the first NinuxOS shell on the Xperia PLAY - on-screen keyboard, battery/memory/uptime/files, fed by the constructor
240. v3.2.33: the constructor on the Xperia PLAY: fastboot once, then programs fed over the USB cable and run with fork+execve
239. v3.2.32: a full packed font and on-screen text on the Xperia PLAY carry, kept under the phone's ~24 KB boot ceiling
238. v3.2.31: a calibrated touch pointer on the Xperia PLAY (multi-touch, two-corner calibration), the accelerometer noted for a future tilt control
237. v3.2.30: the carry runs standalone on the real Xperia PLAY (bootloader unlocked, our kernel + init), the gamepad read over /dev/input, docs/XPERIA_PLAY.md and a recovery pack off git
236. v3.2.29: T125: NinuxOS runs on a real Xperia PLAY over Android (our own adb over WinUSB); draws on the phone screen
235. v3.2.28: T125: Sony kernel boot images for the Xperia PLAY, the backlight, our own fastboot over WinUSB
234. v3.2.27: T125 the carry: NinuxOS as the first program of an ARM Linux kernel; the screen; boot images for the Xperia PLAY
233. v3.2.26: vDNA step 3: strain NAME - updates as signed strains, two phases, inside NinuxOS
232. v3.2.25: vDNA step 2: the constructor in PyTon; the strain's final form
231. v3.2.24: vDNA step 1: genes, the bakery, the update as a signed strain (Python, proved)
230. v3.2.23: A dropdown for every program; Npad's age a dropdown; Readme opens
229. v3.2.22: Objects no longer carry the version: an update writes only what changed (T135, first step)
228. v3.2.21: The curtain slides, its clock ticks; chat history off git; vDNA paper
227. v3.2.20: help lists every word in columns; flat taskbar icons; the bags (B) on the taskbar
226. v3.2.19: Refactoring R2: texts built in linear time; tasks by kind
225. v3.2.18: Refactoring R1: the look helpers in one place (pyton/look.ptn)
224. v3.2.17: Pages: answers visible and kept line by line; v3.2.08 - 16 checked in QEMU
223. v3.2.16: T20 put right (no more clipped switcher); T21 and T22: Wi-Fi/Bluetooth badges in the curtain
222. v3.2.15: T20 finished: a real battery icon on the taskbar, filled to the per cent
221. v3.2.14: QEMU check of the libraries-as-objects (T122) recorded; a stale TODO duplicate closed
220. v3.2.13: T122 closed; the order now is the Relay
219. v3.2.12: Libraries as objects, way 2: a library of compiled code loaded and called directly (py2asm --library, lib_load)
218. v3.2.11: Libraries as objects, way 1: a serving object asked by the relay (serve.py, Notifier)
217. v3.2.10: Interfacer pages shown by Pages (T123 step 3)
216. v3.2.09: Pages: buttons and fields drawn as the theme's element objects (T123 step 2); checked under Python
215. v3.2.08: Pages, the new shower of pages (T123): one click a question - checked under Python, not run in QEMU
214. v3.2.07: T122: Based folded into Base - Base is the engine for other programs, by the relay and by the cabinet; Basetry proves it
213. v3.2.06: T122 step 1: the page of Base an object of its own, its buttons sockets of base; a page of the build is never written by a program
212. v3.2.05: Benchmarks: the processor, the memory and the disk measured on the bare metal beside known Windows/Linux values; the shield mended for programs of the desk
211. v3.2.04: Photon `7 lit`: light on the photon by companies with a meter and True Frames (the lab's best, in the owner's engine)
210. v3.2.03: T122: a page hands typed text to a socket of an object; Interfacer wires a button to object.socket
209. v3.2.02: the word `format`; the whole source in one text file (tools/dump_source.py)
208. v3.2.01: a sum for every table of the database, checked at every start
207. v3.2.00: no source in the clear in the image: source objects taken out and wiped, the papers only among the locked texts
206. v3.1.99: `update GO` takes the whole disk; the kernel no longer lays small new objects over the copy of the cabinet's table
205. v3.1.98: the map of the disk (the object diskmap) with the sums of the fixed stretches, checked at every start
204. v3.1.97: the texts of the project inside the build itself (disk.img, 64 MB in); Source on the desk reads them as text
203. v3.1.96: the source read inside NinuxOS: container NINUXSRC3, pyton/locked.ptn, the program Source, the check of the container at every start
202. v3.1.95: the source container on the stick is locked (OpenPGP AES-256); program sources no longer in the clear inside the image
201. v3.1.94: Reach and relay/relay.py: the outside through the relay program of another machine (QEMU trial wire)
200. v3.1.93: the build places objects as the kernel does: top, then the first drawer with room
199. v3.1.92: Interfacer updated; the road Interfacer > Studio > NET
198. v3.1.91: the theme in every program, drawn by the kernel
197. v3.1.90: the version to test: docs/TEST_3190.md
196. v3.1.89: one look for the whole system, changed in Settings
195. v3.1.88: the theme glass at work: the taskbar, the pages
194. v3.1.87: the system theme glass: elements as objects
193. v3.1.86: docs/PARADIGM.md: the standard everything is written by
192. v3.1.85: T122: the paradigm put right, first trial - Base as a page with a socket
191. v3.1.84: Photon: the switch 6 half
190. v3.1.83: one Photon: points of light, and rays (keys 6 - 9)
189. v3.1.82: docs/PHOTON.md: the Photon engine described
188. v3.1.81: Photon restored; PhotonLab beside it
187. v3.1.80: Photon: all the ways of 3D in one program
186. v3.1.79: pyton/parcels.ptn: the protocols of NET as code
185. v3.1.78: five more programs follow their window
184. v3.1.77: the relay: letter boxes with rights
183. v3.1.76: the relay between programs; Based, the engine of the database
182. v3.1.75: the database as a library of two calls: db_open, db_ask
181. v3.1.74: SQL: dates and sequences
180. v3.1.73: SQL: REFERENCES (foreign keys)
179. v3.1.72: Base: long answers wrap
178. v3.1.71: SQL: DEFAULT, CHECK, ON CONFLICT DO NOTHING, RETURNING
177. v3.1.70: SQL: correlated sub-queries
176. v3.1.69: Base: COPY to / from CSV
175. v3.1.68: Base follows the size of its window
174. v3.1.67: SQL: views, INSERT ... SELECT, SELECT with no FROM
173. v3.1.66: SQL: CASE, BETWEEN, ILIKE, 29 functions, TRUNCATE, savepoints
172. v3.1.65: the database keeps its tables in a place of its own on the disk (pyton/basedisk.ptn)
171. v3.1.64: SQL: sub-queries, IN / NOT IN / EXISTS, UNION [ALL], ALTER TABLE
170. v3.1.63: SQL: indexes (unique or not), NOT NULL / UNIQUE / PRIMARY KEY, EXPLAIN; joins look partners up - 370 times faster on 1500 x 1500
169. v3.1.62: SQL: joins, groups with aggregates, DISTINCT, multi-key ORDER BY, OFFSET; the Y520 saw chips picture and the new programs work
168. v3.1.61: Base speaks SQL (Q): results in place, tables kept at once or at COMMIT; Puffus F1 / F2
167. v3.1.60: USB tethering on a real phone: three stale bare-byte instructions in k_net read the endpoints' max packet size from v2.9.59's address - fixed by name
166. v3.1.59: the A35 starts over USB; frames out, none in - `tether` shows the two pipes' states for the next photograph
165. v3.1.58: the A35 is RNDIS and known; `tether` spoiled `net on` (step 2) by asking through the wrong record - mended
164. v3.1.57: `tether` shows what the last unknown USB device says it is (interfaces, pipes; RNDIS / NCM / ECM named) - for the A35, which the kernel does not take for a network card
163. v3.1.56: unknown USB devices get "set configuration" - the phone's USB tethering switch should no longer be grey; T118 written (NET without IPs)
162. v3.1.55: the A35 starts over USB but gave no DHCP answer: DHCP now asks for fifteen seconds
161. v3.1.54: the database: the owner's six decisions; strict or free tables and BEGIN / COMMIT / ROLLBACK in sql.py
160. v3.1.53: docs/BAZA.md: all 185 commands of PostgreSQL grouped, with proposals for our own database, for the owner to decide
159. v3.1.52: sql.py (T108): the language of PostgreSQL over the tables of the cabinet - the first step of the database based on it
158. v3.1.51: USB tethering (T21): the RNDIS driver of v2.9.59 works in QEMU after one mended question - DHCP and ping; `tether` says how far the phone got
157. v3.1.50: WP and UMIP on at the start; SMEP stops the desk (why, and what must change first); a crossed battery; Base says how to try it
156. v3.1.49: `switches` (T70): the processor's guards reported; `switches on` turns on SMEP, UMIP and WP for the run
155. v3.1.48: packed.py (T54): inflate, ZIP and PNG read, BMP written, in PyTon - 6 of 6 the same under Python and compiled
154. v3.1.47: thirteen planned programs: named places with META, in the drawer `planned` (tools/planned.py)
153. v3.1.46: notices (T19): notify() adds a line to the object `notices`, Desk2 shows it for five seconds
152. v3.1.45: Base: tables of the cabinet looked at and changed (T108); T117, paging and a pager for Vatman, written down
151. v3.1.44: tables.py (T108): the system's own small database as a PyTon library, the same under Python and compiled
150. v3.1.43: QR (T113): a text into the square a phone reads; Reed-Solomon and the layout in PyTon, checked under real Python
149. v3.1.42: Solitaire (T35) and Chess against the machine (T34), their rules proved under real Python
148. v3.1.41: Sudoku (T32) and the Authenticator (T110) on the desk; docs/OBZOR.md, the overview of the project
147. v3.1.40: `chips picture`: 30 s or ESC, a live count, two pictures and the copy timed to the screen's own drawing (no tearing)
146. v3.1.39: the wardrobe: suits that share a place (suit_wear; k_chips and k_rays at 0x96000); `chips picture` with ESC and its times; the Y520: 123.2 pictures a second on the chip against 33.8
145. v3.1.38: `chips picture`: the rays of `shapes` on the execution units; eu_run.py proves the kernel against the processor's formula (T92); the Y520: `chips units` all right
144. v3.1.37: `chips units`: fractions, the root, comparing and a loop tried on the units; eu.py has F, MATH, SEL, CMP, WHILE (T92; the owner: acceleration first)
143. v3.1.36: `autotest` and tools/report.py: all the words' output in one object, taken out of the stick (T116); the Y520 ran `chips sixteen`: 2.4 times a core
142. v3.1.35: the Y520 runs k_chips; 168 threads at once: 4.4 times a core; `chips sixteen`: the circuit sixteen numbers wide (T92)
141. v3.1.34: k_chips: the chip's words in a suit of their own at 0x96000 (the Y520's `mem`: free to 0x9E800)
140. v3.1.33: the Y520 ran `chips circuit` right (4.8 times slower than a core); now with 168 threads at once (T92)
139. v3.1.32: the Y520 ran `chips time` (right; 11.4 times slower than a core); `eu.py circuit` and `chips circuit`: Vatman's adder compiled for the chip (T92)
138. v3.1.31: the Y520 ran `chips xor` right; `chips time`: rows of 1 MB by 2048 threads, timed against the processor (T92)
137. v3.1.30: the Y520 ran `chips kernel` and `chips memory`; `pyton/eu.py` and `chips xor`: 128 threads of a kernel of ours XOR two rows (T92)
136. v3.1.29: `chips memory`: a kernel of ours that writes into memory through the data port (T92); T114, the desk put together from objects, written down
135. v3.1.28: `chips kernel`: the first kernel of ours on the Intel chip's execution units (T92), from the maker's published forms
134. v3.1.27: Npad reads a letter at a time at one place, as the owner meant; Npad on the desk
133. v3.1.26: a double click on a window's bar makes it whole (T106); the shell cleared after the desk; T107 - T113 written down
132. v3.1.25: the update that spoilt acpi, desk2 and files: every object gets its room in the build, the kernel looks before writing in place, update checks the disk itself
131. v3.1.24: the floors made by word, not at the start; a sound when a prompt is done; the owner's report of the update from v3.0.75
130. v3.1.23: Npad pulled by its corner (T05)
129. v3.1.22: begun things carried on: shapes by all cores, the maker of code for every kind of element, memory_ok above 4 GB; Npad and work seen in QEMU
128. v3.1.21: the floors say why (loud / quiet); the Y520 went out when the desk was entered; T104 joined windows, T105 Vatman on the SSD
127. v3.1.20: `chips ring`: a batch of commands, a register written and read back by the chip (T92)
126. v3.1.19: a picture of a program's own shown with one call (T101); Doom at 320 x 200 through it
125. v3.1.18: floors, the first step: the cellar, floor 0, the lift, the machine goes out (T95); T102 MarsCraft, T103 Printer
124. v3.1.17: four faults mended in QEMU: the Sentinel's CHANGED objects, Photon's red screen, memory above 4 GB, a plain name finding the source
123. v3.1.16: Doom, the first piece in PyTon: the WAD read, E1M1 loaded, its walls drawn (T99); T101: a picture of a program's own
122. v3.1.15: Npad: Notepad renamed, with a reader - a word at a time at one place, timed by how known the word is (T100)
121. v3.1.14: what the Y520 showed (the chip carried out our command; Vatman on 4 cores; shapes); `sentinel` lists only what is wrong; T99 Doom
120. v3.1.13: the cycles every program had in its turns, said by `work` (T94); T91 and T95: where they stand
119. v3.1.12: `shapes`: round shapes joined smoothly, drawn by rays - the first piece of the engine (T97)
118. v3.1.11: `chips ring`: our pages in the chip's table of memory, a render ring, the first command (T92)
117. v3.1.10: Vatman: rows cut among the cores, rows of fractions, points turned by a matrix (T96)
116. v3.1.09: the bar `|` between the name of an object and its part (T98)
115. v3.1.08: `vatman` in the shell - a circuit made into machine code by the system, and timed; rows (T93, T96)
114. v3.1.07: the suit k_words; `chips` reads the chip's registers, `chips wake` (T92); T97: the 3D engine and Vatman's own instructions
113. v3.1.06: `work` - energy and work counted by the processor (T94); Vatman's gain measured (T96); `chips` (T92); floors: the machine goes out (T95)
112. v3.1.05: Vatman - circuits in memory, driven and checked (T93); `parts` out of the kernel (T91)
111. v3.1.04: the reader of AML out of the kernel into k_tools (T91); T92 GPU kernels in PyTon, T93 virtual circuits in memory (Vatman)
110. v3.1.03: JSON, CSV and XML in PyTon (pyton/formats.ptn); `from formats import`, isinstance (T12, T13, T14)
109. v3.1.02: Alt + Tab, windows that stick, windows pulled by a corner (Files), the icon that goes with the mouse (T07, T06, T05, T04)
108. v3.1.01: the system's programs into the drawer `system` and the menu (T23); the conversations with DeepSeek catalogued
107. v3.1.00: room at the top of the cabinet (apps/places.txt); the list of protection, 22 tasks
106. v3.0.99: NET begun: a program asks the shell; the Dock; the link-icon; the protocols' second writing
105. v3.0.98: the way back to English (Alt + E, `english`, the menu); GNU Unifont fetched; the gearbox idea
104. v3.0.97: the system speaks Spanish and Russian: texts looked up at three doors on their way to the screen; 125 texts each
103. v3.0.96: languages, the first step: every text of the system in one file (lang/texts.tsv), a file a language
102. v3.0.95: the desk first: the system starts into the desk; the Windows key twice from the shell
101. v3.0.94: windows put together in memory before they are shown: no bands of the desk through a large window that is moved; the owner's list as numbered tasks
100. v3.0.93: the stripes of the split screen: the parts put together in memory and shown in one copy; the owner's long list for the desk, languages, programs and NET written down and put in order
99. v3.0.92: Trainman begun: the conductor of memory in low PyTon - banks with head, seal and end, five words, tickets; the seed loads objects into its banks; the same on 27 targets
98. v3.0.91: objects that come later: a program compiled by itself, sent to a running seed through its serial line, called there - on 25 of 27 targets
97. v3.0.90: the full PyTon over low PyTon: texts, lists, tuples and dicts on every machine - one program prints the same under Python and on 27 targets
96. v3.0.89: seven more processors: ARM9 (A32), MicroBlaze, Motorola 68040, SuperH, SPARC V9, Alpha, PA-RISC - the seed starts on 27 targets in QEMU
95. v3.0.88: an assembler of our own: pyton/asm.py reads NASM's syntax and makes NASM's bytes - 54 sources of the project the same, the build no longer calls NASM
94. v3.0.87: standing on its own, a first step: the x86 back of py2asm for many machines packs its own bytes - the seed for all twenty targets is built with no assembler of anybody's

The transcript holds what was on the screen of this PC during the work (paths, the account name,
the identity of the test machine). Keep the repository private.
