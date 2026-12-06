# QC - what the next test batch must try

The owner (4 December 2026): no QEMU run for every step - finish a group of tasks, then test it all in one batch. Each
release adds here what it changed and how to see it; the batch takes the list from the top, writes the result next to
each line, and the lines that pass are moved to test/qemu/RESULTS.md.

**v3.4.39 (T183): the open points of this page, by program, in the order of one pass, in Bulgarian - docs/QC_RUN.md.
The batch is done from there; the results are carried back here.**

## Security (v3.3.23 - )

- [x] **v3.3.22 - a program of the store with a wrong SHA-256 is not started** - a debug build only (never committed):
  Keeper's `start` hands the kernel a sum with one letter changed; expected "[keeper] a program of the store whose SHA-256
  is not the one kept with it: not started" and Explorer "was not started".
  **Result:** PASSED (QC 4 Dec 2026, test/qemu/qc_security.txt, a debug Keeper that tries a wrong sum first): the log line, then started with the right sum.
- [ ] **v3.3.23 - the Sentinel fails closed**: (a) with the list object `sentinel` dropped from the cabinet (a test build
  only), a program the build signed asks for power (Desk2 -> switch off) - refused, said in the log; (b) the normal image:
  nothing changed - power, the extension's services and closing programs work for the desk and the system's programs.
  **Result:** (b) PASSED - the desk, Deskoff's `sys` lines, power and restart work as before. (a) not run: needs an image without the list.
- [x] **v3.3.23 - who is refused is said**: a program of the store (Storetry from the store) asks to close another
  program (`kill`) - the log: "[shield] ... refused - @storetry".
  **Result:** PASSED: "[shield] ... refused - @storetry" (kill explorer -> -1).
- [x] **v3.3.23 - the keeper's refusals said**: Storetry from the store asks for a step back - the log "[keeper] refused
  @storetry: undo".
  **Result:** FOUND AND FIXED in v3.3.25: the line was never said (main compared 22 letters with a 21-letter start); after the fix "[keeper] refused @storetry: undo".
- [x] **v3.3.23 - secrets compared in even time**: `key make` / `key open` with the right and a wrong PIN, Auth with the
  right and a wrong passphrase, the vault opened at the start - all as before (right: opens; wrong: refused).
  **Result:** PASSED for the key (test/qemu/qc_key.txt): key make, key close, a wrong PIN refused, the right one opens, `key` says open and bound to this stick. Auth's passphrase: not run.
- [ ] **v3.3.24 - the Ask relay checks memory** (T71): a debug program asks `ask` with a question pointer of 0x10 and an
  answer pointer in the kernel - refused (-1), the system goes on; Ask from Copycat as before.
  **Result:** not run - a PyTon program cannot hand the relay a raw pointer; needs a small assembler object.
- [x] **v3.3.24 - the keeper's hold** (T86): Storetry from the store (a test build: a loop of 250 `sh_save`) - after 200
  "held: too many things ...", the log "[keeper] held @storetry" once; after a minute it writes again; Explorer and
  Files are never held.
  **Result:** PASSED: 205 saves -> 8 refused, "[keeper] held @storetry" once; the cabinet's Storetry (whole): 205 saves, 0 refused. The minute after: not waited for.
- [ ] **v3.3.24 - keys forgotten at power-off** (T84): `key open`, then `restart` - the machine restarts as before; a
  test build that skips the port writes - after power-off the key says locked, `key open` opens it again.
  **Result:** PASSED in part: `sys restart` resets (QEMU runs with -no-reboot and ends there); `sys shutdown` powers off with the key open. The locked-after-a-failed-power-off case: not run (needs a build that skips the ports).

## Interface (v3.3.26 - )

- [x] **v3.3.26 - windows that follow their size** (T05/T106): Cloud (drawer planned), Notifier and Storetry - pulled
  by the lower right corner, bigger and smaller: drawn anew to the new size, nothing outside the window; a double click
  on the title makes it whole and back; ESC and the close button still close.
  **Result:** PASSED for Storetry (test/qemu/qc_interface.txt, `start storetry` - `run` draws it inside Deskoff's own
  task, which has no window of its own): pulled bigger and smaller, laid out anew; a double click on the title makes it
  whole, another (on the title at the top) gives it back its size and place. Cloud and Notifier: not opened (the same
  code). Seen in passing: the red button closes only a program whose META names its buttons (four, all locked texts);
  for the others a press there is taken as a pull of the title - the window moves. Left for the owner (written in T150).
- [x] **v3.3.27 - a window closes into its middle** (T150): ESC on Storetry - four outlines shrink, nothing left on the
  desk after. **Result:** PASSED (qc_interface.txt, i_05_closed).

- [x] **v3.3.34 - Bags show the programs' own icons** (T164; test/qemu/qc_bags.txt): two programs dragged from the
  desk onto the B of the taskbar, the bags opened. **Result:** PASSED: Reader and Picture in their places with the
  drawings they have on the desk (before: a bare blue letter); the panel 9 x 3 places of 58 dots fits the screen.

- [x] **v3.3.33 - no ghost when a window closes** (T163; test/qemu/qc_shadow.txt): Langs (960 x 600) and Storetry
  started from Deskoff and closed with ESC. **Result:** PASSED: before, Langs left a pale ghost of its whole window on
  the desk (seen in the SMEP run of v3.3.32); now the desk is as it was. Not tried: minimising.

- [x] **v3.3.40 - Engine, Printer, Npad's reader, Layers** (T126, T103, T100, T106; test/qemu/qc_engine.txt,
  qc_printer.txt with test/qemu/printer_listen.py on the host). **Result:** PASSED: Engine drew the scene (the floor,
  the boxes lit by the sun, the axes), the arrows turned the camera, Tab and D moved Pickup by 60, Space played
  (Pickup floated and turned) and stopped, the Profiler tab, ESC left - 190 ms a frame at first, 70 ms with floor tiles
  of 200. Printer: `net on`, a printer added by its fields (10.0.2.2), the test page - the host's listener took 363
  bytes, lines ended by CR LF and a form feed after. Not tried: Npad's other languages (no Cyrillic keyboard in the
  script), Layers pulled bigger (the same code as Storetry's), a real printer, PCL.

- [ ] **v3.3.41 - two programs in one window** (T104; test/qemu/qc_join.txt, the listener test/qemu/printer_listen.py).
  To try: Alt + J on the window in front - the highest window under it stands beside it; Alt + J below; Alt + J apart;
  either moved by its bar takes the other along; the divider (the last 8 dots of the first) pulled; Npad F6 hands
  its text to a joined Printer, which prints it. Seen by Claude before the owner took the testing over: the join, the
  move together, the divider, below and apart worked with Npad and the console Deskoff; Printer as the other half
  and its print through the channel were not seen (the script joined the console).
- [ ] **v3.3.41 - Engine Studio as the owner's picture** (T126; test/qemu/qc_engine.txt). To try: every menu opens its
  list, the tools switch, Hierarchy chooses, Game / Blueprint / Profiler, Inspector - and +, Metallic, Roughness,
  Settings - Upscale 2x and 3x, Undo, Save and Open. Not seen yet.

- [ ] **v3.3.42 - the divider drawn, the console as a joined half; SMEP for the desk; Interfacer, Deskoff by their size**
  (T104, T70, T106; test/qemu/qc_join.txt, qc_smep.txt). To try: Alt + J with Deskoff - the console takes the other's
  height (beside) or width (below), a bar with a violet middle stands between them; the desk with programs opened and
  closed (SMEP on for its turn - `sys switches` says it); Interfacer and Deskoff pulled by their corner.

- [ ] **v3.3.43 - several joined pairs; a window dropped onto another** (T104). To try: two pairs at once (Alt + J on
  two windows, then on two others) - each moves as one, each has its divider; Shift held while a window is dragged by
  its bar and let go over another - beside it, or below it over its lower quarter; Alt + J on a joined window turns
  its own pair (below, apart), not the other.

## Formats (v3.3.28 - )

- [x] **v3.3.28 - more formats in Reader** (T54): pyton/examples/formats_more_example.py the same under Python and
  PyTon (gzip with its sum, HTML, RTF, .xlsx, .pptx, .epub, the refusals). **Result:** PASSED; and in QEMU
  (test/qemu/qc_formats.txt) Reader shows the samples of assets/samples - book.epub, log.txt.gz, memo.rtf, page.html,
  sheet.xlsx, slides.pptx, beside letter.docx, notes.odt, readme.md, welcome.pdf - each as written. Not tried: a real
  .xlsx / .pptx / .epub of the world (the samples are small and plain).
- [x] **v3.3.29 - UTF-8 in the system's letters** (T54): the example (Cyrillic, quotes, dash, euro, a BOM, a text not in
  UTF-8 kept as it is, entities, RTF \uN and \ansicpg1251) the same under Python and PyTon. **Result:** PASSED; in
  QEMU Reader shows zdravei.txt in Bulgarian, "Здравей, свят!", quotes, dash, euro and No. as written.

## Languages (v3.3.30 - )

- [x] **v3.3.30 - the languages reach the programs; Langs** (T68, T156 - T159): `sys language es`, then Deskoff's help,
  Explorer, Desk2's line; `sys language ru`, Reader, help; Langs - a line changed, F2; `sys language en`
  (test/qemu/qc_languages.txt). **Result:** PASSED: the language is found (the drawer `locales` at the top); Deskoff's
  help, Explorer's lines and Desk2's line in Spanish, then in Russian - the programs' own texts too (they ask the
  kernel, programs function 0x11 with 1). Langs: the trees of es and ru, the programs with "written / all", a line
  changed ("QC hola") and kept in the tree; its own words in the system's language, the English column as written.
  F2 asks for the administrator's password before the table of a system language is written (a fresh image has none
  yet - the dialog to choose one came; not typed in the run). Not tried: the table written and spoken after F2 (needs
  the password typed), a real document's words (a text that is not a whole line of the table stays English).

## Kernel (v3.3.31 - )

- [x] **v3.3.31 - the cellar watches the call tables; update takes no older system** (T75, T76;
  test/qemu/qc_kernel.txt - STICK is an image built with the same throwaway key and VERSION 3.3.29).
  **Result:** PASSED: `floors on` makes the floors and `floors` has the new line (the tables changed, still into the
  kernel: 0 times - the desk had put its functions in before the floors stood); Explorer and Reader run and close,
  the cellar looks 44 times and more, the machine goes on. `update GO` with the older stick: "update: the system on
  the stick is OLDER than this one - refused". Not tried: a table line made to lead out of the kernel (the stop
  itself), `floors on` before the desk starts.
- [x] **v3.3.39 - the doors read only, the network's rings closed** (test/qemu/qc_shield.txt, qc_bags.txt).
  **Result:** PASSED: Libtry, Storetry, Paint, Explorer through the moved doors as before; `net on`: the e1000 card,
  an address by DHCP, frames in and out; `switches`: the kernel's pages closed to ring 3, "the doors programs call
  the system by: read only to ring 3"; the bags as before; no stop. Not tried: a program that writes into the doors.

- [x] **v3.3.38 - the closed kernel heap** (test/qemu/qc_nx.txt, qc_bags.txt, qc_heap.txt - q35, the disk on AHCI).
  **Result:** PASSED: all programs, the desk and the bags as before, no stop and no wrong free in the log; `switches`:
  1562 of 4096 pages (1564 on q35) used, closed to ring 3 - on q35 the pool is made before the shield (the AHCI rings)
  and stays closed after it. Not tried: USB and the GPU from the pool (a USB keyboard in QEMU takes the typed keys
  before USB is started), a program that reaches for these pages.

- [x] **v3.3.37 - the kernel's own pages out of ring 3** (test/qemu/qc_nx.txt, qc_bags.txt). **Result:** PASSED after
  one fix (the pool read its size from the wrong place of its stack: the desk's kernel stack was given again, RIP 3):
  Deskoff, Libtry, Storetry, Paint, Explorer, Langs and the bags as before; `switches`: 373 of 1024 pages used, closed
  to ring 3. Tried and left: SMEP for the desk's turn - QEMU resets after the first program starts (twice). Not
  tried: a program that reaches for its tables (none of ours does).

- [x] **v3.3.36 - code closed to writing, a fence under every stack** (T69, T72; test/qemu/qc_nx.txt, the same
  run). **Result:** PASSED: Libtry, Storetry, Paint, Explorer and Langs as before, no fault in the log; `switches`:
  Deskoff 11 pages to run (10 closed to writing), Libtry 12 (8), Paint 9 (8), Storetry 16 (0: a program of the store
  has no 'CODE' - only NX), each with one fence. pyton/test.py: 15 of 16 as before. Not tried: a stack that truly
  runs over, a program writing into its own code (no program of ours does it).

- [x] **v3.3.35 - NX on a program's own memory** (T69; test/qemu/qc_nx.txt): Libtry (a library linked by libload),
  Storetry (a program of the store), Paint and Langs started beside Deskoff, Explorer inside it, then `sys switches`.
  **Result:** PASSED: all ran as before, no fault in the log; `switches`: NX ON, programs 1 - 4 with 14, 15, 12 and 16
  of their 2048 pages to run, the rest data. Not tried: a program that jumps into its own data (the processor stops it
  by the bit, as the bits show; no program of ours can do it to try).

- [x] **v3.3.32 - SMEP for the programs' turns** (T70; test/qemu/qc_smep.txt). **Result:** PASSED after one fix: the
  first run stopped with a page fault in the object keeper (ERR 0x11 - the kernel carried out an object's code in
  ring 0 during Storetry's turn, as hw_call does); hw_call now lowers SMEP around the build's own objects. Then
  Storetry (the store, through the keeper), Langs, Explorer ran and closed, the floors' beat with them (99 looks),
  nothing stopped. Seen in passing: Langs left its soft shadow on the desk after it closed (T163). Not tried:
  `cores all` (the other cores' turns), the GPU core, a guest.

## Switches (T169, built on the branch t169-switches - not tried)

- [ ] **Switches opens on the desk** (its icon, two ticks drawn): the rows are drawn in the look of Settings; the window
  pulled bigger and smaller follows (rows scroll with the arrows when it is small); ESC and the cross close it.
  **Result:**
- [ ] **greyed with the reason**: in QEMU (no NVIDIA card) the GPU row is grey, "no NVIDIA card on the PCI bus here";
  the backup row is grey, "always on ..."; on the Y520 the GPU row is NOT grey (`pci` shows 10de:).
  **Result:**
- [ ] **now**: tick "now" on the network row - `net on` is carried out, its first line shown green at the bottom; the
  floors row on and off (`floors on` / `floors off`); a word that fails is shown red and the tick stays as it was.
  Keys: arrows, left / right between the columns, space and Enter turn the tick.
  **Result:**
- [ ] **at every start = autorun**: tick "at every start" on the network and the cores rows; Npad shows the text
  `autorun` with `sys net on` and `sys cores all` after its first line; lines written there by hand (run NAME ...)
  are kept; unticking takes only its own line away. `deskoff show` says the same lines.
  **Result:**
- [ ] **the start carries them out**: with Desk2 as the desktop (first line off), restart - the log
  "[switches] at the start: net on", the network is up; leave the desk for the shell and come back - NOT run again
  (the relay box desk2.autorun). With the Deskoff row ticked (first line on) the start goes to Deskoff, which runs them.
  **Result:**
- [ ] **the GPU at every start on the Y520**: the GPU row ticked - after a restart the guest runs (`guest status`).
  **Result:**

### v3.3.50 - the shell's capture and the relay's boxes in the closed pool (T70, SMAP step 1) - to try
- [ ] **the relay still carries**: Npad F6 to a joined Printer (or any two joined windows) - the text arrives; Switches
  ticks "now" and the shell runs them (the relay box desk2.autorun). `log` shows "[kpool]" at the start.
  **Result:**
- [ ] **the shell's said words still come back**: a program that asks the shell (Deskoff's run line, `ask`) gets what
  the line said, as before.
  **Result:**

### v3.3.51 - install's copy and the FAT reader in the closed pool (T70, SMAP step 1) - to try
- [ ] **a stick read**: a FAT stick put in - its files listed and one taken into the cabinet, as before.
  **Result:**
- [ ] **install / the copy (Puffer)**: on a spare stick only - install runs to the end and the copy starts.
  **Result:**

### v3.3.52 - the Sentinel's read, USB 1/2, GPU and sound rings in the closed pool (T70, SMAP step 1) - to try
- [ ] **the start**: the Sentinel checks the kernel and says it is whole, as before (`log`).
  **Result:**
- [ ] **USB 1/2**: an old stick or keyboard on a USB 2 port (on the Y520 too) - it answers, a stick's files read.
  **Result:**
- [ ] **sound and the GPU**: a sound plays; Chips' ring starts (`chips` as before).
  **Result:**

### v3.3.53 - `ownpages on`: a program sees only its own pages (T70, SMAP step 2) - to try
Off at every start; nothing changes until it is turned on. In the shell (or the last row of Switches):
- [ ] **`ownpages`** says off; **`ownpages on`** says on.
  **Result:**
- [ ] **programs started after it**: Npad, Engine, Printer, Langley, Switches, a game - each opens, draws, saves,
  reads an object. One that stops with a fault of the page: its name and the address in `log` - that is something it
  reaches outside its own (to be opened for it, one by one). The machine must not stop, only that program.
  **Result:**
- [ ] **`ownpages off`**: programs started after it are as before.
  **Result:**

### v3.3.55 - Engine: Temporal 2x (T126, the DLSS road) - to try
- [ ] **Settings - Upscale: temporal 2x**: the console says "[render] temporal ..."; turning the camera (arrows,
  mouse) the view is soft (a quarter of the dots, shown 2x) and quick; let go - within two frames it is sharp, as
  Native; the Profiler counts "still frames shown with nothing drawn" going up while nothing moves.
  **Result:**
- [ ] **changes wake it**: choose another thing, move one in the Inspector, Play (things float) - the view follows
  at once (soft while moving), never an old picture left; the Game tab the same; the window made bigger - right.
  **Result:**
- [ ] **the axes in the corner** are the same size in Native, 2x, 3x and Temporal.
  **Result:**

### v3.3.57 - Engine: the frame between two (T126, reprojection) - to try
In a window of up to 300 000 dots (e.g. 760 x 390 for the view; bigger: as v3.3.55, the small picture while moving):
- [ ] **Temporal 2x, turn the camera** (arrows / mouse): the view stays sharp while turning (carried), the things
  at the point stand, far and near move opposite ways; the edges new to the eye filled (no black, no old stripes);
  let go - within 4 frames exact. Profiler: "carried frames" goes up while turning.
  **Result:**
- [ ] **a thing moved / chosen while turning**: the small picture for that frame, then sharp again.
  **Result:**
- [ ] **big floor tiles at a low angle** may wobble a little while turning (one depth a face) - say how much.
  **Result:**

### v3.3.59 - memory_ok looks at every page (T71) - to try
- [ ] **programs as before**: Npad (open, save a long text), Engine (Save), Doom, Langley - nothing refused that was
  not before (a big picture, a long text handed to the system pass).
  **Result:**
- [ ] **(v3.3.60) a refusal is said**: `log` after the session - no "[shield] a program handed the system memory
  that is not its own" line when all ran well; if there is one, its name says which program to look at.
  **Result:**

### v3.3.62 - the doors walk a program's texts to their end (T71) - to try
- [ ] **programs that write and log**: Npad, Engine (its console), Printer, the shell's words from Deskoff - texts
  shown and names found as before; `log` has no "[shield]" refusal for them.
  **Result:**
- [ ] **(v3.3.63) memory given back**: a program run long (Engine Play a minute, Doom a level) - no "[shield]"
  refusal in `log`, memory in `tasks` does not keep growing.
  **Result:**
- [ ] **(v3.3.64) pictures through the door**: the desk's icons and pictures, a picture object opened, Doom's
  pictures - all drawn as before, no "[shield]" refusal in `log`.
  **Result:**
- [ ] **(v3.3.65) objects through the door**: the desk opens objects (double click), a program run from the desk,
  the shell's `run` - as before, no "[shield]" refusal in `log`.
  **Result:**

### v3.3.66 - keys: a program finds only the kinds of objects it has a key to (T73) - to try
No program has a `keys` line yet, so nothing changes until one is given. To try: in apps/Npad.asmo's META add
`"keys": "text"`, build, open Npad:
- [ ] **its own kinds**: text objects are found and opened as before.
  **Result:**
- [ ] **the others are not there**: asking Npad to open a picture or a program by name says there is none; `log`
  has "[keys] a program asked for an object its keys do not fit" with Npad's name (the first 16).
  **Result:**
- [ ] **what it needs besides** (its letters, the look, its settings `npad_reader`): if one stops working, its
  type goes into the keys too (`"keys": "text, data"`) - say which.
  **Result:**
- [ ] **(v3.3.67) drawers**: with `"drawers": "texts"` (a drawer of yours) in Npad's META - Npad finds only what
  lies in that drawer (and its own object); `"drawers": "top"` - only the top of the cabinet. Without the line - all.
  **Result:**
- [ ] **(v3.3.68) Switches, K**: a page of the programs with their kinds (keys) and drawers; "every kind (no keys)"
  for those without; K again - the switches. A program given keys (as above) shows them.
  **Result:**

### v3.3.69 - a fence under every task's kernel stack (T72) - with `ownpages on` - to try
- [ ] **`ownpages on`, then programs started**: they run as before; the machine does not stop. Close them and start
  others several times (the fence lifted and set again).
  **Result:**
- [ ] **without `ownpages on`**: nothing is different (no fence made).
  **Result:**

### v3.3.70 - the screen kept only for known programs (T79); a new keyboard held 3 seconds (T80) - to try
- [ ] **Npad, Desk2 menus that keep what is under them** work as before (they are the build's, the Sentinel knows
  them).
  **Result:**
- [ ] **a USB keyboard put in while the desk runs**: the screen says "[usb] a new keyboard - its keys are taken in
  3 seconds"; keys typed at once are lost, after 3 seconds they come. The keyboard in at the start: no wait.
  **Result:**

### v3.3.71 - the first sectors only from the shell itself (T74) - to try
- [ ] **`install`, `update GO`, `install N BESIDE` typed in the shell** work as before.
  **Result:**
- [ ] **in the desk**: saving files, `strain` of a signed kernel, the cabinet's compact - as before; nothing says
  "[disk] a write to the first sectors ... refused". An `install` asked from a desk window is refused with that line.
  **Result:**

### v3.3.72 - the cellar watches the processor's guards (T75) - to try
- [ ] **`floors on`, then the desk, a game, `switches`, the Linux guest**: nothing says "THE CELLAR: the processor's
  guards (WP, NX, SYSCALL) were changed"; the machine runs on as before.
  **Result:**

### v3.3.73 - the processor's guesses forgotten at each turn (T82) - to try
- [ ] **the desk with several programs, a game, the Engine** on the Y520 and in QEMU: everything runs as before, no
  stop at the first program (IBPB is only done where CPUID says the processor has it); `tasks` - the speed as before.
  **Result:**

### v3.3.74 - memory cleared when it is given back (T84) - to try
- [ ] **a long run: the desk, programs opened and closed many times, the Engine, the Network, a guest**: nothing stops
  or draws wrong. (If something does, a piece of the kernel read a block after giving it back - it read old data
  before and zeros now: the log's last lines say where.)
  **Result:**

### v3.3.75 - one that rewrites many objects fast is held (T86) - to try
- [ ] **Npad, Painter, games saving as usual**: nothing held. A program that saves in a loop (a test of the store
  kind): after 30 in 10 seconds "[guard] a program rewrites many objects fast - held for 10 seconds" with its name.
  **Result:**

### v3.3.76 - the network measures what came and believes no ARP liar (T77, T78) - to try
- [ ] **the network as usual** (QEMU's and the Y520's card): DHCP gives an address, a page opens, the inbox works;
  the log has no "[net] a machine says it is one already known (ARP)" at home.
  **Result:**
- [ ] **a router started again / another machine taking an address** (if it ever happens): one that changed its card
  keeps the old word until the network is started again - said in the log.
  **Result:**

### v3.3.77 - the data closed after 15 minutes away (T88) - to try
- [ ] **`key open`, then nothing typed for 15 minutes**: `key` says locked; a program's Base gives nothing until
  `key open` again. Typing now and then (PS/2 and USB) keeps it open. NOTE: a program that writes to Base by itself
  while nobody types loses that write after the 15 minutes - to be watched.
  **Result:**

### v3.3.78 - the bouncer walked (T71a) - to try
- [ ] **a store program in a window behind that asks for keys in a loop (poll), and typing into Npad in front**:
  does every letter reach Npad, none the program behind? If letters go missing in Npad or the one behind gets
  them, door 8 behind the shield reads the keyboard itself - T71a's fix is then due.
  **Result:**

### v3.3.79 - QC run in QEMU of the security pass (v3.3.70 - v3.3.78), by Claude at the owner's word
- [x] **v3.3.72 (T75), v3.3.73 (T82), v3.3.74 (T84)**: `sys floors on`, `sys ownpages on`, Explorer, Npad with
  typing - all ran; the cellar looked 24 times (the processor's guards with it) and stopped nothing.
  **Result:** OK in QEMU (-cpu max, 2 GB).
- [x] **v3.3.76 (T77, T78)**: `sys net on`, `sys ping 10.0.2.2` - an address by DHCP, the gateway answers.
  **Result:** OK in QEMU.
- [x] **keys to the window in front**: letters typed went to Npad in front, none lost.
  **Result:** OK in QEMU (the store-program-behind trial of v3.3.78 still open).
- [x] **v3.3.71 (T74) found in the QC script**: `sys update GO` / `sys install` from the desk's console go through
  the shell asked by a program - T74 refused their writes. Fixed in v3.3.79: maintenance mode (the administrator's
  password, which update and install need anyway) opens the first sectors.
  **Result:** fixed, built; not run (needs a newer stick image).
- [ ] still for the owner: T80 (a USB keyboard put in), T86 (a store program saving in a loop), T88 (15 minutes
  away), v3.3.78 (a store program behind asking for keys), `update` from the desk with a newer stick.
  **Result:**

### v3.3.80 - the keys fix for programs behind (T71a) tried and taken back
- [x] **door 8 to the task's own queue**: the desk heard nothing (fixed: the desk kept on the keyboard); then
  Deskoff took its first letter and no more - taken back, the keys as in v3.3.79.
  **Result:** NOT GOOD in QEMU - taken back; T71a says what to read before the next try.

### v3.3.81 - the keys of a program behind the shield from its own queue (T71a) - to try
- [ ] **door 8 through the desk's own poll (p_554d2)**: a program behind the shield (Deskoff, Npad) and another
  window - typing goes only to the window in front, every letter, not only the first. Built in a copy, not run.
  **Result:**
- [x] **the Xperia PLAY (T125)**: the constructor in the boot image finds NinuxOS Mobile (card, memory, the image,
  or the PC by `mobile2.py stream`). **Result:** the owner saw it start on its own.

### v3.3.82 - chance from the moments of keys and of the network (T90) - to try
- [ ] **keys, the network, Source and the data key** work as before (chance_stir is called at every key and frame).
  Built in a copy, not run.
  **Result:**

### v3.3.83 - refusals say who (T87) - to try
- [ ] **a knock on a closed port**: from another machine `nc NINUX-IP 80` - the log names the port and that machine.
  Built in a copy, not run.
  **Result:**

### v3.3.84 - another's object only with keys that fit (T73) - to try
- [ ] **a program with `"keys": "text"`**: its texts open; the META of a picture's object is refused and logged.
  Programs without keys as before. Built in a copy, not run.
  **Result:**

### v3.3.85 - Printer lays a text out in sheets (T103) - to try
- [ ] **a long text to a printer on 9100** (or test/qemu/printer_listen.py): a margin, lines broken at a space, every
  sheet numbered at its foot. Checked under Python; built in a copy, not run.
  **Result:**

### v3.3.86 - a printer on USB (T103) - to try
- [ ] **a USB printer plugged in** (on a USB 3 / xHCI port), the shell `mnt`: the log says "[usb] a printer on USB".
  In Printer add one with the address `usb`; the test page comes out. Unplugged: Printer says so, `mnt` finds it
  again. Built in a copy, not run.
  **Result:**

### v3.3.87 - three programs in one window (T104) - to try
- [ ] **Alt + J two windows, then Shift-drag a third over one of them**: it joins on a free side (beside or below);
  taking any of the three by its bar moves all three; each divider pulls on its own. Built in a copy, not run.
  **Result:**

### v3.3.88 - Doom, Gpu3d, Unlock follow their size (T106) - to try
- [ ] **a double click on the title of Doom** (and Gpu3d, Unlock): the window takes the screen, the view is as big as
  fits (a whole number of times), in the middle; pulled by its corner the same. Built in a copy, not run.
  **Result:**

### v3.3.89 - Base reads a file of SQLite (T108) - to try
- [ ] **a .sqlite / .db file brought into the cabinet** (`files get`), in Base: `import sqlite NAME` (first screen or
  Q) - its tables are there, the rowid as id; `select * from ...` shows them. Tried under Python
  (test/sqlite/sqlite_read_test.py: 3000 rows, overflow pages, UTF-8, reals, blobs); built in a copy, not run.
  **Result:**

### v3.3.90 - Printer: PostScript, pictures, the box "Printer" (T103) - to try
- [ ] **a printer added as PS**: the test page comes out in Courier with its number; a picture object's name in "Print
  it": the picture in grey on the sheet. From another program: relay_put("Printer", text) prints it. Built in a copy,
  not run (the PostScript made under Python looked right; no Ghostscript here to draw it).
  **Result:**

### v3.3.91 - `vatman disk`: a row that lies on the disk (T105) - to try
- [ ] **the shell: `vatman disk`** (and `vatman disk 1024` on the Y520): MB read, ticks, MB a second from the disk,
  the sum, and the same work in memory. Nothing is written. Built in a copy, not run.
  **Result:**

### v3.3.92 - Radio: FM out of a recording of the air (T115) - to try
- [ ] **a recording of an RTL-SDR stick** (`rtl_sdr -f 99.6M -s 2400000 -n 24000000 radio.cu8` on a PC with one;
  ten seconds, 48 MB - or a shorter one) brought as the object `radio`; Radio, Enter: "Listening ... %", then Space
  plays the station. Under Python a made station of 1 kHz came back at 1000 Hz (test/radio/fm_test.py); built in a
  copy, not run.
  **Result:**

### v3.3.93 - the relay: rights and the sender known (T120) - to try
- [ ] **Printer open, a program puts a text into the box "Printer"**: it prints and says "(handed in by NAME)". A
  program that calls relay_allow("Npad") gets texts only from Npad; another's put is refused and the log says
  "[relay] a text refused (T120) ...". Base's box and the rest as before. Built in a copy, not run.
  **Result:**

### v3.3.94 - the memory zipper, measured (T127) - nothing to try in the system
- [x] **a lab under Python**: `python test/zipper/zipper_lab.py [image] [compiled programs]` - test/zipper/RESULTS.md.
  Nothing in the system changed.

### v3.3.95 - `vatman engine`: the engine's own instructions (T128) - to try
- [ ] **the shell: `vatman engine`** (QEMU and the Y520): five lines - root, 1 / root, dot of points, mix, smooth least -
  each with millions a second one at a time and eight at once, and " - right" after every number (none may say
  "THE ROW IS WRONG"); on the Y520 eight at once should be several times the one at a time. Built in a copy, not run.
  **Result:**

### v3.3.96 - T129 talked through (it is the store, T154) - nothing to try in the system
- [x] **a paper**: the answer is written at T129 in TODO.md. Nothing in the system changed.

### v3.3.97 - the mouse and the keyboard as in v3.3.79 (v3.3.81's poll route out) - to try
- [ ] **the mouse and the keyboard** on the desk, in the shell, in Deskoff and Npad, in a plain window: every letter and
  click as with v3.3.79. If still wrong: where, and what it does (stuck, late, letters lost, the arrow jumps).
  Built in a copy, not run.
  **Result:**

### v3.3.98 - the taskbar's bubble puts away and shows (T178) - to try
- [ ] **two programs open**: a click on the bubble of the one in front puts it away, the next click brings it back;
  a click on the bubble of the one behind brings it to the front. Again and again, always the same. Built in a copy,
  not run.
  **Result:**

### v3.3.99 - the bubble's menu: Close (T178) - to try
- [ ] **the right button on a program's bubble**: a menu with Close over the taskbar; Close ends that program and its
  bubble goes. Two windows of one program: only the one clicked closes. Built in a copy, not run.
  **Result:**

### v3.4.00 - an empty part of the split screen asks for a program (T03) - to try
- [ ] **"All at once: 4", then a click on an empty part**: the desk shows the system's programs with "A program for the
  empty part"; one opened starts and the screen is split in 4 again with it in a part. A part with a program: a click
  makes the screen whole with it in front, as before. Built in a copy, not run.
  **Result:**

### v3.4.01 - six old programs by the new py2asm, following their size (T05) - to try
- [ ] **Console, Search, Mail, Ask, Device, Projector**: each works as before (compiled anew - say anything different),
  and pulled by its corner or made whole each lays itself out for the new size. Built in a copy, not run.
  **Result:**

### v3.4.02 - a list slides by the hand (T08) - to try
- [ ] **Files**: hold a row and pull - the list goes with the hand; a quick pull let go glides on and slows down; a
  short click chooses a row, a second click opens it. Under Python: test/slide/slide_test.py. Built in a copy, not run.
  **Result:**

### v3.4.03 - the desk slides (T09, T10, T11) - to try
- [ ] **Shift held, an empty place pulled**: the desk follows the hand; by pages, far enough to a side - the next desktop;
  the desk's menu "Slide: freely" - it stays where let go, icons still open and move; "Parallax: on" - the wallpaper
  goes slower. Without Shift as before. Desk2 is 115 KB (past its old ~104 KB note - to see that it starts). Built in a
  copy, not run.
  **Result:**

### v3.4.04 - a window drawn from XML, JSON or CSV (T12 - T14) - to try
- [ ] **Forms**: F1 / F2 / F3 - the same form, its title naming the format; type into the field, tick, OK - the bottom
  line says what the form holds; F4 and the name of a text object with a description - it is drawn. Under Python:
  test/uiform/uiform_test.py. Built in a copy, not run.
  **Result:**

### v3.4.05 - no shadows after putting away, nor after `run` in Deskoff (T163) - to try
- [x] **a window put away** (its middle button, the bubble, the desk key): nothing of it or its shadow stays.
- [x] **Deskoff in a window, `run calc`, ESC in Calc**: Deskoff's own frame whole again, nothing of Calc left. Built in a
  copy, not run.
  **Result:** the owner, 5 December 2026: "no traces are left any more" - T163 closed (v3.4.40).

### v3.4.06 - the first widget, an analog clock (T176) - to try
- [ ] **the desk's menu, "Widget: the clock"**: an analog clock in the upper right, the second hand moving; windows go
  over it; "Widget: no clock" takes it away; the choice stays after a restart. Built in a copy, not run.
  **Result:**

### v3.4.07 - the phone's play-mode bugs written down (T125) - nothing to try on the PC
- [ ] **the mobile line**: lines and artifacts in play mode; sometimes no refresh; once play mode swapped with the
  slider (closed: play mode, open: the normal icons). The phone was reinstalled with ninux_card.img (flash OKAY).
  **Result:**

### v3.4.08 - the phone back on M0.9.52 (T125) - to try on the phone
- [ ] **the slider**: M0.9.52 starts with Power; open the slider (play mode) - no freeze; close it - the normal icons.
  Written into the boot partition (flash OKAY).
  **Result:**

### v3.4.09 - NinuxOS Mobile M0.9.55: play mode off the cable (T125) - to try on the phone
- [ ] **off the cable**: open the slider - play mode, no freeze; Tetris plays; close it - the normal icons; again a
  few times; Settings, the phone's senses: M0.9.55. Built in a copy, put on the phone with mobile2 internal.
  **Result:**

### v3.4.10 - the bounce at the end of a pull (T150) - to try
- [ ] **Files**: pull the list past its end - it gives and comes back when let go; a fast pull let go glides, hits
  the end, bounces and settles; the same at the top. Built in a copy, not run.
  **Result:**

### v3.4.11 - T150 in every list: slid by the hand, with the bounce - to try
- [ ] **each of Explorer, Zipper, Codex, Search, Device, PyNamp, Switches, Source, Reader, Reach, Projector**: the
  list (or the page) held and pulled goes with the hand; past an end it gives and comes back; a fast pull glides,
  bounces and settles; a click on a row still chooses / opens it. Built in a copy, not run.
- [ ] **PyNamp** (compiled by the new py2asm for the first time): it lists the songs, plays, pauses, next / previous.
  **Result:**

### v3.4.12 - the desk put together from its parts (T114, first step) - to try
- [ ] **Deskset** (the desk's menu, "The desk's parts ..."): untick the icons - none on the desk; "2 The middle" - the
  N, >_ and the bubbles stand in the middle and still work; "3 One bar" - only the bar; "1 Desk2" - all back; the desk
  stays so after a restart. Desk2 is 117 KB now. Built in a copy, not run.
  **Result:**

### v3.4.13 - more widgets (T176) - to try
- [ ] **Deskset, Widgets**: Clock, Calendar, Battery, Note each put on and off the desk; the calendar shows today, the
  battery its level, the note the text `note` (written in Npad). Built in a copy, not run.
  **Result:**

### v3.4.14 - a desk part as a program of its own (T114 step 1) - to try
- [ ] **Deskset, the tray's row, "its own program"**: the tray looks as before (drawn by trayp, once a second), no
  bubble "trayp" on the bar, the desk does not stutter; off again - the desk draws it itself. Desk2 is 121 KB. Built
  in a copy, not run.
  **Result:**

### v3.4.15 - widgets as programs of their own (T114) - to try
- [ ] **Deskset, widgets: "its own program"**: they look as before, the clock moves; a click on the clock opens
  Chronos, on the note Npad with `note`. The build placed interfacer behind the UEFI volume. Built in a copy, not run.
  **Result:**

### v3.4.16 - the desk as a grid - to try
- [ ] **an icon let go between cells** goes to the nearest cell; on another icon - the next free one; Deskset "grid"
  off - it stays where let go; places kept after a restart. Built in a copy, not run.
  **Result:**

### v3.4.17 - widgets dragged, own parts placed - to try
- [ ] **a widget dragged** snaps to a cell (grid off - stays where let go), kept after a restart; a click without a drag
  still works; `place clockw -300 40 132 132` in desk_layout - drawn there, a click opens Chronos. Built in a copy, not run.
  **Result:**

### v3.4.18 - the META card's live values - to try
- [ ] **rest the mouse on an icon**: a line near the card's bottom; under it "on disk ... (N sectors)" and the size
  with its DATA. Built in a copy, not run.
  **Result:**

### v3.4.19 - the bar at the top - to try
- [x] **Deskset, The bar's edge: top**: the bar at the top, icons and widgets under it, the start menu and the bags
  open downwards; back to bottom - as before. Built in a copy, not run.
  **Result:** the owner, 5 December 2026: the bar at the top works - T114 closed (v3.4.41).

### v3.4.20 - the mouse's wheel - to try
- [x] **the wheel in Files / Explorer** scrolls three rows a notch, stops at the ends; the mouse moves and clicks as
  before (also one without a wheel); the Y520's touchpad. Kernel changed - built in a copy, not run.
  **Result:** the owner, 5 December 2026: NOT tried - his mouse's wheel is broken; T08 closed with that warning (v3.4.41).

### v3.4.28 - a part of the split screen that works - to try
- [ ] **split in 4**, Deskset "double": a double click on a part, then keys and the mouse work in it; one click -
  whole with it as before; ESC - whole with the active one in front. "click": one click makes it active. Kernel
  changed - built in a copy, not run.
  **Result:**

### v3.4.30 - windows made whole under a top bar - to try
- [x] **Deskset, the bar at the top**: a double click on Files' bar - whole, under the bar; again - back; pulled by
  its corner - it reaches the bottom edge. Kernel changed - built in a copy, not run.
  **Result:** the owner, 5 December 2026: the bar at the top works - T114 closed (v3.4.41).

### v3.4.31 - a program's language pack out and in - to try
- [ ] **Langley**: a program chosen, E - the object pack_es_NAME made; a text changed in it with Npad, I - taken in,
  F2 - the program speaks it. Built in a copy, not run.
  **Result:**

### v3.4.34 - the keys kept awake - to try
- [x] **leave the machine idle** a long while (the time it used to hang), then type and move the mouse: they answer.
  The log (`log` in the shell) may say `[ps2] a byte waited in the port with no interrupt - taken` - then that was
  the hang. Kernel changed - built in a copy, not run.
  **Result:** the owner, 5 December 2026: the machine stands long while we write - no hang any more; T180 closed (v3.4.41).
### v3.4.36 - Figlet, the first port - to try
- [ ] **Figlet**: in Deskoff `put figlet_in Hi`, `call figlet render` (v3.4.39), `show figlet_out`;
  figlet_out holds `Hi` in big letters (6 lines). With figlet_set `justify center` they stand in the middle.
  Checked against the original pyfiglet on the PC (722 cases the same); built in a copy, not run.
  **Result:**
### v3.4.37 - Figlet, a slot per caller - to try
- [ ] **Figlet slot**: in Deskoff `put figlet_in_7 Me`, `call figlet render 7`, `show figlet_out_7`;
  figlet_out_7 holds `Me` in big letters, figlet_out stays as it was. Built in a copy, not run.
  **Result:**
### v3.4.38 - pup, the packages of PyTon - to try
- [ ] **pup** in Deskoff (the console, its icon on the desk): `pup` lists `pup_strings`; `pup show strings`
  lists its functions (words, rtrim ...) with a line each on what it does; `pup needs figlet` says
  pup_strings is built in and its source is here; `pup needs calc` says it stands alone. Built in a copy, not run.
  **Result:**
### v3.4.41 - side by side; the widgets in the start menu - to try
- [ ] **Side by side**: open 3-4 programs (Files, Npad, Calc ...), the start menu (the N) - "Side by side: 4":
  each window in a quarter at its own size, the letters sharp; typing and clicks go to the window clicked;
  open one more - it is laid in too; "Side by side: off" - each back where it was. "Side by side: 9" the same.
  Kernel changed - built in a copy, not run.
- [ ] **Widgets from the start menu**: the N - "Widget: the clock" puts the analog clock on the desk ("Widget: no
  clock" takes it away); "Widgets ..." opens Deskset with the widget rows (Clock, Calendar, Battery, Note).
  **Result:**
### v3.4.42 - Interfacer's forms; Printer tried by Claude in QEMU - to try
- [ ] **Interfacer**: put a few parts, Save - besides the page, the text object NAME_form is there (Npad shows
  its XML); Forms F4 + NAME_form draws it. A new name typed, Load with a form's name - its items become parts.
- [x] **Printer in QEMU (Claude, test/qemu/qc_printer2.txt)**: the printer set up by Deskoff (`put printers ...`),
  Printer lists it; the Test page goes out but the listener got an old DHCP frame, not the page; a text handed to
  the box Printer is not taken. **Result:** two bugs - T184.
  **Result:**
### v3.4.43 - the security list T69 - T90 gone through; the tray's icons from the mobile - to try
- [x] **T71a in QEMU (Claude, test/qemu/q_t71a_keys.txt)**: two Npads, letters typed into the one in front;
  the one behind brought forward. **Result:** all 38 in front, none behind - closed.
- [x] **Security scripts in QEMU (Claude)**: q_v3_guard, q_v3_guards, q_v3_guard_window, q_v3_floors,
  q_v3_keyboard, qc_security, qc_shield, qc_smep, qc_nx, qc_key, qc_kernel. **Result:** clean - nothing refused, no fault; q_v3_floors stops at `floors test` as it
  must; qc_key (now through Deskoff): a wrong PIN refused, the right one opens, the power goes cleanly; q_t82_switches:
  no fault (QEMU's processor has no STIBP / SSBD). Not run here: qc_security (a debug build with a store), qc_kernel
  (an older image as STICK).
- [ ] **`switches`** in the shell: three new lines - IBPB, STIBP, SSBD. `switches leaks`: STIBP and SSBD ON
  where the processor has them; `switches leaks off`: off. Nothing stops.
- [ ] **The tray** (Desk2 and Trayp): Wi-Fi, Bluetooth and the battery drawn as on the mobile; the battery's
  level fills it inside.
  **Result:**
### v3.4.44 - T88 the login - to try
- [x] **In QEMU (Claude)**: q_t88_login (away a minute: the login, a wrong PIN asked again, the right one
  opens) and q_t88_login_start (locked in the shell, `desk desk2`: the login first; ESC - the desk, the data
  locked). **Result:** both as they must.
- [ ] **On the machine**: `key make` (once), restart - the PIN before the desk; `key away 1`, a minute without
  key or mouse - the PIN again; moving the mouse alone keeps it open.
  **Result:**
### v3.4.45 - T77 a ceiling per stranger, T72 a fence at the end of every block - to try
- [ ] **Daily use**: the network (pages, mail, a download), several programs opened and closed - `log` has
  no "[guard] a block of memory was written past its end" and no "[net] one machine sent more than 3000
  frames". If one is there: its words and the program named go to Claude.
  **Result:**
### v3.4.46 - T86 the backup pool closed to programs - to try
- [ ] **Saves and the pool**: save in Npad a few times; `backup` lists the saves, `backup get N` brings one
  back; Base (a table, a few rows) as before; `log` has no "[disk] a write into the backup pool refused".
  **Result:**
### v3.4.47 - T78 a machine known by its key - to try
- [ ] **Two NinuxOS machines on one net**: mnet between them works as before (pages, objects); after a
  restart of either they still know each other; `log` has no "[mnet] a machine came with another key".
  The network's own key (netkey) made anew on a fresh disk: mnet still works.
  **Result:**
### v3.4.48 - T73 pup_relay - to try
- [ ] **Deskoff**: `pup` lists pup_relay and pup_strings; `pup show relay` shows ask, question, answer,
  lines_part with what each does.
  **Result:**
### v3.4.49 - T75 the floors at every start - to try
- [ ] **The Y520, no autorun written**: the desk starts; a little later `floors` (Deskoff) says they stand;
  Switches shows the floors ticked "at every start". `floors off` says they stand until the next start.
  If the desk does not come or the machine goes out: untick the floors in Switches and tell Claude.
  **Result:**
### v3.4.50 - T74 a start not as built - to try
- [ ] **A start as usual**: the shell's first lines say the map is whole; the desk comes by itself as before.
  (Not as built - CHANGED in red - the desk stays away and the shell says why; `desk` goes on.)
  **Result:**
### v3.4.51 - T76 what may travel by the net - to try
- [ ] **get between two machines**: `serve on` on one, `get IP NAME` of a shared page on the other - kept;
  a name not there says 'There is no object of that name there.' (not a wrong line); a program's name is refused.
  **Result:**
### v3.4.52 - T69 the code of store programs and libraries closed to writing - to try
- [ ] **Libtry and Codex**: they load their libraries and work as before (Wordkit's words come); a store
  program starts and works; no '[shield]' or page fault in `log`.
  **Result:**
### v3.4.53 - T70 every program sees only its own pages, from the start - to try
- [ ] **A fresh stick (no autorun yet)**: `ownpages` says on; Npad, Engine, Printer, Base, a game - each runs
  as before. A program that stops with a fault of the page: its name and the `log` lines to Claude.
- [ ] **Switches, the last row unticked, a restart**: `ownpages` says off.
  **Result:**
### v3.4.54 - T70 an ended program's memory stays closed to the others - to try
- [ ] **With `ownpages on`**: start Npad and Engine, close Npad, start Base and a game; work a while -
  nothing stops, no page fault, no '[shield]' in `log`.
  **Result:**
### v3.4.55 - the programs run again; the red line names the program - tried in QEMU
- [x] **A fresh start, deskoff, `start npad`**: Npad opens and works (ownpages off by default again).
- [x] **`sys ownpages on`, `start npad`**: stopped, the red line says 'Npad', not 'test object'.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: desk mode, several programs.
### v3.4.56 - T187 Aparathus, the prototype - seen in QEMU
- [x] **`start aparathus`**: the phone opens on the home screen; a click into it, Left - the news, Right Right -
  the pinned ones; Messages - the talks, Maria's, `hello` + Enter sent; Settings - Sea chosen; the bar - the shade.
  **Result:** OK in QEMU (docs/aparathus_v3456.png). To try on the Y520: the drag with the mouse, a pinned program
  sent out to the desk, the icon on the desk.
### v3.4.57 - T70 the cabinet read through copies; ownpages on by default - tried in QEMU
- [x] **A fresh start (ownpages on), deskoff**: Npad, Engine, Aparathus, Libtry, Switches, Base, Printer started -
  all run, no '[shield]' refusal, no fault. NET (an old program) pinned in Aparathus and started from it - runs.
- [x] **Desk mode**: Engine from its icon - runs.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: desk mode, every program in turn; the log.
### v3.4.58 - T188 written (the kernel anew, NinuxOS 4) - only TODO changed
- [x] Nothing in the system changed: the code and the stick as v3.4.57.
### v3.4.59 - T126 the meter and the True Frame; the runtime keeps every picture - tried in QEMU
- [x] **Engine, Temporal 2x, a slow pull**: 12 carried frames, the meter 21 - 23 dB, no True Frame at 20 dB, 50 FPS.
- [x] **Two arrow keys**: the meter 19 dB - one True Frame. Settings shows Meter 40 / 20 / off.
- [x] **Npad, Aparathus, Base, Solitaire** started after it: run, no fault, no refusal.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: Engine as above; programs with pictures.
### v3.4.60 - T189 - T191 written - only TODO changed
- [x] Nothing in the system changed: the code and the stick as v3.4.59.
### v3.4.61 - T126 Photon draws the Engine's view - tried in QEMU
- [x] **Settings - Photon light**: 10 587 photons, lit in 4 companies; shadows behind the barrel, the player, the crate, the pickup.
- [x] **The view pulled**: 50 FPS, the light kept on the photons; Profiler shows photons and companies.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same, and the DirectionalLight moved.
### v3.4.62 - T126 ARGBTW levels on the photons; T192 - T198 written - tried in QEMU
- [x] **Photon light**: 10 587 photons, 6 407 living - the floor wet in drops, the hedge turning, the pickup glowing; 100 FPS.
- [x] (found on the way) 40 000 photons of 12 numbers ran out of memory ("PyTon: no memory left") - 24 000 now.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same; Component - Live on other things.
### v3.4.63 - a program's own memory 32 MB; the levels' rules as small programs - tried in QEMU
- [x] **Npad, Aparathus, Base, Solitaire at once**: each gets its 32 MB (0x4600000, 0x6800000, 0x8C00000, 0xAE00000), all run.
- [x] **Engine, Photon light**: 4 rules read (built in), the crate chars at its mark (150 triggers), 50 FPS.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: several programs at once; NET (an old program).
### v3.4.64 - T126 Photon: no gaps near the eye, metal, spread and heat - tried in QEMU
- [x] **Photon light**: the near wall whole (no teeth), the barrel with the sky in it, the crate burning at a place and creeping, char left.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same.
### v3.4.65 - T126 Photon: true neighbours for spread - tried in QEMU
- [x] **Photon light**: the crate catches at a place, the fire goes every way and round the edges, the whole crate char; no fault, no "no memory".
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same.
### v3.4.66 - T126 Photon: the light companies in asm - tried in QEMU
- [x] **Photon light**: the same light and shadows as before, 50 FPS while it is made (20 before), the fire on the crate as before; no fault.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same, and how fast.
### v3.4.67 - T126 Photon: the rules as textures in Engine's memory, a socket trigger - tried in QEMU
- [x] **Photon light**: the barrel browns, then dark flakes on it; the console: the textures live in Engine's memory, 1 with a socket; no fault.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same.
### v3.4.68 - the kernel draws smooth letters (deskoff's) - tried in QEMU
- [x] **The shell**: `help` - the letters smooth, the columns as before; the desk's letters as before; the log says the kernel draws smooth letters.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the shell, the boot's words, the classic letters in Settings.
### v3.4.69 - T200: a started program calls another program's socket (ownpages on) - tried in QEMU
- [x] **Engine -> a test object, figlet**: 2 and 1 with ownpages on and off (before: -1 on); Engine, Aparathus, Npad, Solitaire, Base - no refusal, no fault.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: programs as usual; the serial log with no refusals.
### v3.4.70 - T126 Photon: the levels in asm (picture_live) - tried in QEMU
- [x] **Engine, Photon, Lighting on**: fire spreads over the crate, rust on the barrel, Wall_04's autumn, the pickup's glow - as before; Profiler: 6647 living photons, 5 ms a frame (was about 20 ms).
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same scene, the FPS with lighting on.
### v3.4.71 - T126 Photon: models as clouds of points (.obj -> model_NAME) - tried in QEMU
- [x] **Engine, Photon**: the Ship of the sample scene - hull, canopy, red fin, wings, two engines with a glow; console "[models] ship: 8579 points"; the frame the same with it and without it (10 ms in that run).
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the ship seen, moved and turned.
### v3.4.72 - T126 Photon: a model's shadow, a model chosen in the Inspector - tried in QEMU
- [x] **Engine, Photon, Lighting**: the ship's shadow on the floor, the ship not dark on itself; PlayerCharacter, Mesh click: SM_ship (points) - a ship of its sizes; again: SM_Box.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same.
### v3.4.73 - T126 Photon: the texture sockets live and variant - tried in QEMU
- [x] **Engine, Photon**: glints come and go over the wet floor (20 s apart: 131 of about 2800 bright dots in the same place); the pickup pulses in patches; console: sockets 1 trigger, 1 live, 1 variant.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same.
### v3.4.74 - T126 Photon: the textures in the Hierarchy, kept with the scene - tried in QEMU
- [x] **Engine**: Hierarchy, Textures (5) opens - Wet 5625, Autumn 758, Glow 24, Burn 150, Rust 90 photons; Burn in the Inspector: its ops, worn by Crate. Save, Revert: 16 objects, 5 textures (no twice). A scene bringing a texture Engine has not got: added (tried on the functions alone).
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same.
### v3.4.75 - T126 Photon: a texture made and changed in the Inspector - tried in QEMU
- [x] **Engine**: Glow, Wear - PlayerCharacter pulses, Glow 232 photons; + on Textures: Texture6, Wear - a blue pulse, 208 photons; fold - : 255 -> 245; the Hierarchy's counts at once.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same, and Save, a restart - the change kept.
### v3.4.76 - T126 Photon: more levels - X, H and alpha - tried in QEMU
- [x] **Engine, Photon**: PlayerCharacter with Glow (A 150) - the floor's glints seen through it; with Pulse - bubbling out (X), yellow patches (H), see-through coming and going (A); no fault.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the same, the FPS with see-through things.
### v3.4.77 - T126: X and H kept as they are (the owner's yes) - written only
- [x] Nothing changed in the system: the meaning of X (out along the normal) and H (free) written as decided (TODO, docs/ENGINE_IDEAS.md). Nothing to try.
### v3.4.78 - T201: the taskbar's flicker - tried in QEMU
- [x] **Desk2**: the taskbar the same in three frames a second apart (glass); Engine started - its button on the bar, the tray in place; no fault. A notice going away: not seen in QEMU.
  **Result:** OK in QEMU (-cpu max, 2 GB). To try on the Y520: the bar watched for a minute; a notice going away.
### v3.4.79 - T206 written: the light and physics of Unreal and Unity against Photon - written only
- [x] Nothing changed in the system: the TODO's T206. Nothing to try.
### v3.4.80 - T206 (a): the sky by the sun, exposure, tone, bloom - tried in QEMU
- [x] **Engine, Photon light**: by day a glow around the light and the white ship, 100 FPS as before; a test copy with the sun low (not released) showed the orange sky going to dark above, the sun with a halo, the scene graded warm, 100 FPS.
  **Result:** OK in QEMU (-cpu max, 2 GB). Not seen: the Settings switches (Exposure + tone, Bloom) clicked, the Profiler line. To try on the Y520.
### v3.4.81 - T206 (c): soft shadow edges and ambient occlusion - tried in QEMU
- [x] **Engine, Photon light**: with both on the ship's shadow has a soft rim, the base of the back wall and of the barrel darker; Settings - Soft shadows and Ambient occlusion switched off (the console says so) and the picture compared: the rims and the corners lighter. FPS the same with them on and off (the lighting is worked out only when the scene changes).
  **Result:** OK in QEMU (-cpu max, 2 GB). Not seen: how long the lighting takes when an object is moved. To try on the Y520.
### v3.4.82 - T206 (d): the bounced light baked into the photons - tried in QEMU
- [x] **Engine, Photon light**: the bake runs over 32 frames after the light, then 100 FPS as before (50 in some runs - the same with it off: QEMU's noise). A test copy with the bounce strong and the exposure off showed the floor around the white ship lit from it; Settings - Bounce light off (the console says so) takes it away.
  **Result:** OK in QEMU (-cpu max, 2 GB). The bounce at its released strength is soft (shadows a little lighter, colour from near walls). To try on the Y520: how long the bake takes.
### v3.4.83 - the carry-in (the user's things into the store, not the cabinet), the hero, Demo: hero
- [x] **Build**: assets/carry.txt - the hero made of the FBX and its textures (23 942 points, 766 448 bytes, 2 parts) behind the texts at 128 MB, only `carry_list` in the cabinet; the image 135 MB.
- [x] **Engine, File - Demo: hero**: the scene (stand, orbs Glow and Pulse, pillars Rust and Autumn, wet floor), Photon on, the eye round her, 100 FPS; with no model in the store the ship stands in her place (seen).
- [ ] **The store's way** (keeper `carry`, kernel hw 41 - 42, Engine loading from the store): NOT seen - in QEMU the store gives 0 sectors (the size of the disk the kernel takes from the loader is the image's, not the disk's) also without this change. To try on the stick (more than 4 GiB).
  **Result:** the build and the demo OK in QEMU; the carry into the store to be seen on the stick.
### v3.4.84 - the store opens for the keeper; the hero from the FBX; round, finer points
- [x] **The store's way** (QEMU, a disk of 5 GB): the store 1 377 017 sectors; the keeper `carry` took 2 parts (524 288 and 242 160 bytes, checked by SHA-256) into Engine's drawer; Engine: "girl: from the store (766448 bytes)", 23 942 points.
- [x] **Engine, File - Demo: hero**: the hero from the FBX on the stand (not the ship); round points, the model's three times as fine; 50 FPS (100 before).
- [ ] **On the stick** (the owner): the same; the second start without "carried in".
  **Result:** OK in QEMU; the stick to be seen.
### v3.4.85 - photons as discs on their surface, soft edges, the back not drawn
- [x] **Engine, Demo: hero** (QEMU): the floor flat ellipses, the hero sharper, no holes.
- [ ] **On the stick** (the owner): the look and the FPS.
### v3.4.86 - photons scattered, fewer and bigger far off
- [x] **Engine, Demo: hero** (QEMU): no grid on the floor, no holes, 50 FPS.
- [ ] **On the stick** (the owner).
