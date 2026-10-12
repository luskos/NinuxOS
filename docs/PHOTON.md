# Photon - the owner's test engine, as read on 12 October 2026 (v3.1.82)

The owner: "this is the test engine ... we are after the most pictures a second that can be squeezed out with no
GPU support from NVIDIA. See what is there and what it can do; the functions stay; build on top of them with
yours as you see fit; you may change the scene itself, but the things we thought out before stay, so that we see
what results in optimisation and architecture they can lead the engine to."

This file is what Claude found by reading the engine in `kernel/Kernel.kasm` (the part from `photon_memory` to
`photon_bar`) and by running it in QEMU. Nothing of it was changed.

## What it is

A whole-screen picture of **points of light**: every body is a cloud of points (spheres of points over a
chequered floor, under a sky), every point is drawn as a small round spot, the nearest spot wins, and what a dot
of the screen shows is the colour of its point times the light that reaches it. No triangle, no graphics driver:
every core of the processor does a part (the SUB-GPU, `cores_do`).

Started three ways: the icon Photon on the desk (`photon_run`, "Photon, the game"), the word `sgpu photon` in the
shell, and `sgpu ptest`, which measures it and says the numbers. META stands on the same engine.

## A picture, step by step (`L_72b69`, the frame)

1. **The camera** (`photon_view_set`, `photon_camera_axes`): two angles and a distance; the keys a/d, w/s, z/x
   change them, r puts them back.
2. **The phase**: the time, in steps of 125, 32 phases to a turn - the lights move by it.
3. **Points -> tiles** (the worker `d_72cdc`, 64 jobs dealt out among the cores): every point is turned by the
   camera, put on the screen, and counted into the tile of 64 x 64 dots it falls in. `photon_bins` turns the
   counts into where each tile's row of points begins; the worker `d_7314a` then writes every spot into the rows
   of all the tiles it touches.
4. **Tiles -> screen** (`photon_core_work`, a tile a job):
   - the tile's own depths (4096 fractions) and its own "whose dot is this" (4096 numbers) are cleared;
   - every spot of the tile is drawn as a disc: a dot of it is taken if it is nearer than what the dot holds;
   - then every dot of the tile is given its colour (below) and written to the screen.

## What a dot's colour is made of (the second half of `photon_core_work`)

- a dot no point reached is **sky**: the colour of its row (`photon_gradient`);
- a dot of a point: the point's colour (three 16-bit levels) **times the light of its column at this phase** - the
  light of the 32 emitters was summed beforehand for every column of a 128 x 96 table and every one of the 32
  phases (`photon_light_mix`, the tables "baked");
- **the floor as a plane**: instead of 250,000 points, the floor is reckoned for a dot from the slope of its
  column and its row (`photon_screen_tables`; the function the listing calls `photon_desk_start` is this - the
  name is wrong, it is "the floor for this dot");
- **over time**: the new colour does not replace the old one but moves towards it by a part (90 of 256 for a
  point, 192 for the sky; all of it at once where the depth of the dot changed much - something else stands there
  now); the old colours are kept for every dot, 16 bits a level;
- at the end each level goes through a table (`d_757a0`) into 8 bits, and the dot is written.

## The switches (the keys of the bar; all on when it starts)

| key | name | bit | what it turns on |
|---|---|---|---|
| 1 | PPCI | 2 | the light from the table worked out beforehand (per column, per phase) |
| 2 | MORT | 4 | the points kept in Morton order - near in space, near in memory |
| 3 | temporal | 8 | the colour moved towards the new one over time, not replaced |
| 4 | depth | 1 | the nearest spot wins (off: the last one drawn) |
| 5 | plane | 16 | the floor as a plane (off: the floor as 250,000 points) |

a/d, w/s, z/x the camera; r back; q or ESC ends. (What PPCI and MORT stand for as words is the owner's to say:
Claude read what they do, not what the letters mean.)

## Measured (QEMU, four cores, 1024 x 768 - not the Y520)

`sgpu ptest`: 269,089 emitters' points, 8,194 spots, 11,015 in tiles; the tables 128 x 96 x 32 phases, baked in
390 ms; one core and four cores give the same picture; **a frame 42.0 ms: points -> tiles 2.3 ms, tiles -> screen
39.7 ms**; with the floor as points 62.0 ms. Running: 21 pictures a second.

So nineteen twentieths of a frame is step 4, and of that the colouring of every dot of the screen: about a
hundred instructions a dot, one level of colour at a time, with the three levels kept on the stack.

## Where pictures a second can be won, keeping every function (Claude's reading; nothing made yet)

1. **The three levels of colour at once** - the same reckoning (colour times light, the move over time, the
   ceiling, the table at the end) with the processor's wide instructions, a new switch beside the five, so that
   the old way stays and the two can be set side by side by a key. The largest gain to be expected.
2. **A tile that holds only sky** drawn by rows, not dot by dot; **a tile nothing changed in** not drawn again
   (the engine already marks every dot it writes).
3. **A measure inside step 4** in `sgpu ptest`: spots drawn, dots coloured - so that it is known, not guessed,
   which half costs what, before and after.
4. **The spots by rows**: for each row of a disc its two ends, instead of a test for every dot of its square.
5. **Half the dots, shown double** as a switch - four times fewer dots to colour, for when speed is worth more
   than sharpness.
6. **Intel's chip** (the one `chips picture` drives) for the colouring of dots: every dot is one formula over
   tables - what its units are for. Blind without the Y520; after the others.

## Built on it (v3.1.83): more ways on the same bar

The owner: "it will be one program - you will build on it." Beside the five switches, on the same bar:

| key | what |
|---|---|
| 6 | the spheres joined smoothly, drawn by rays (no triangles; T97), by all the cores |
| 7 | the same by the graphics chip (Intel's execution units, generation 9: the Y520) |
| 8 | the same, a turn of 64 moments worked out once and kept, then only shown |
| 9 | the same with a veil of light over it |
| 0 | back to the points |

The frames a second on the bar are of whatever is on. Four doors into Photon's own code, each as long as what
stood there, lead to kernel/New.kasm (`photon_frame_way`, `photon_more_keys`, `photon_leave`, `photon_bar_more`);
the drawing is the suit k_words' entry 8. Nothing was taken out of Photon.
