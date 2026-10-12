NEW = '3.1.28'
TODO = '''**`chips kernel`: the first kernel of ours for the execution units of the Intel chip (T92 - the owner's priority).**
*Read first, as promised*: the forms of the commands and of the units' instructions are the maker's own, from his
open code - Mesa's `src/intel/genxml/gen9.xml` (PIPELINE_SELECT, STATE_BASE_ADDRESS, MEDIA_VFE_STATE,
MEDIA_INTERFACE_DESCRIPTOR_LOAD, GPGPU_WALKER, MEDIA_STATE_FLUSH, INTERFACE_DESCRIPTOR_DATA; they also confirm the
three commands `chips ring` already used) and `src/intel/compiler/brw_inst.h` (where every part of a 128-bit
instruction lies). *Not read from the paper but remembered, and so marked as such*: the value for the cache's shares
(0x60000060 in register 0x7034) and the way the maker's driver ends a compute thread (a message to the thread
spawner, 0x82000010). **What the word does** (k_words; `chips kernel`): eight pages of ours into the chip's table;
the ring as before; a batch - the cache's shares, the general-purpose pipeline chosen, where descriptors, kernels and
surfaces lie, how many threads may run, the descriptor of our kernel loaded, **the walker told to start one group of
one thread**, a flush, a mark into our memory, the end. The kernel is the smallest there can be, two instructions:
`mov (8) g127:ud, g0:ud` and `send (8) null, g127` to the thread spawner with "end of thread" - it begins and ends.
The word then says where the engine stands, its errors, whether it is at rest, the mark, and a verdict: the batch ran
to its end, no error, the engine at rest - **the kernel began and ended on the execution units**; or which of the
three failed. *Tried here*: the batch's nine commands have the lengths their heads say (counted by a script); the
system starts with the larger suit. *Not tried*: the word itself - QEMU has no such chip. On the Y520 it is an
experiment like `chips ring` was: if the engine stops at a command, the word says at which address; a restart clears
it. A kernel whose work is *seen* - one that writes into memory - needs a surface and the data port's message: next.'''
CHANGE = '`chips kernel`: a batch that starts a kernel of ours - two instructions - on the Intel chip\'s execution units and says whether it ran. For the Y520.'
TRY = '''*`chips kernel` on the Y520 (v3.1.28)*: first `chips ring` (it must still end with "THE CHIP CARRIED OUT A BATCH OF
OURS" - photograph it, it was never seen), then `chips kernel`: photograph all of it - the seven numbers, the mark
(wanted 0x4B45524E) and the last line.'''
README = '`chips kernel`: the first kernel of ours on the Intel chip\'s execution units (T92), from the maker\'s published forms'
COMMIT = '`chips kernel` - a GPGPU batch (STATE_BASE_ADDRESS, MEDIA_VFE_STATE, interface descriptor, GPGPU_WALKER) that starts a two-instruction kernel of ours on the execution units of the Intel chip, from the forms in Mesa\'s gen9.xml and brw_inst.h (T92)'
