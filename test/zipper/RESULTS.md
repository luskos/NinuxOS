# The memory zipper (T127): measured

`python test/zipper/zipper_lab.py [image]`. How many times smaller each source becomes, a line of the cache (64 bytes) at a time: as many times as the memory's bandwidth would be stretched if memory carried the coded lines. Every BDI line was undone again and came back byte for byte. At most 4 MB of each, spread evenly over it.

| what | MB looked at | BDI | FPC | the better per line | BDI's forms most used |
|---|---|---|---|---|---|
| the screen of the system (QEMU's pictures of it, test/qemu/out_v3; 4 bytes a dot) | 4.0 | 1.86x | 1.06x | 1.81x | raw 47%, repeat 46%, zero 5% |
| Photon's frames (test/photon_lab/out) | 4.0 | 1.13x | 1.00x | 1.11x | raw 83%, repeat 9%, b4d2 4% |
| the programs' texts (apps/*.asmo) | 0.9 | 1.00x | 1.05x | 1.03x | raw 99%, repeat 0%, b8d4 0% |
| the kernel's source (kernel/*.kasm) | 1.7 | 1.00x | 1.04x | 1.03x | raw 99%, repeat 0%, b8d2 0% |
| Doom's data (assets/doom/doom1.wad) | 4.0 | 1.03x | 1.12x | 1.11x | raw 93%, b4d2 3%, b2d1 2% |
| programs compiled (build/add/*.asmo: machine code and its data) | 4.0 | 1.12x | 1.15x | 1.14x | raw 88%, zero 7%, repeat 3% |
| a whole disk of the system (the image of the build) | 4.0 | 2.27x | 2.15x | 2.21x | zero 55%, raw 42%, repeat 1% |

What it says (Claude):

- A source of TEXT or of CODE hardly shrinks this way - its bytes are letters and instructions, not numbers near each other; for them only a dictionary of words would do, and undoing that is slower than reading memory.
- The screen of the desk shrinks most of the pictures (BDI ~1.9x): its panels are flat colours, and a line of 16 dots of one colour is coded in 8 bytes. Photon's lit frames hardly (~1.1x): every dot differs a little, and BDI with 2-byte differences seldom fits dots of 4 bytes.
- Whole lines of noughts are what BDI wins most on - memory a program took and has not written yet, the empty parts of buffers. That is where a zipper earns its keep: Photon's buffers, the T axis, the database's tables of numbers.
- Undoing BDI is one vector addition a line (about one cycle); FPC walks its marks a word at a time and is slower: if one is made in software, it is BDI.
- Next: the same on a dump of the memory of a running system (QEMU's `dump-guest-memory`), and BDI undone by the processor's wide instructions, timed against a plain copy.
