# vDNA - the system as a string (T136)

A paper to talk through before anything is written. The owner's words first, then what was said before, then
Claude's notes and the questions to decide.

## The owner, 14 October 2026

> We have to think how to implement the vDNA standard: instead of making img files, we make a string sequence that
> is the DNA of the code - so a constructor is needed. Updates or anything else can be written as a string sequence,
> if we have a constructor, which I suppose must stand before the kernel is loaded - or it and the kernel are one
> whole and it can be reconstructed when an update is needed, or its parts. So updates can be streamlined: simply a
> sequence, one thread of symbols, the virtual DNA, which goes whole into the constructor, and like a weaving loom
> it knows what to do so that the needed file comes out of it. The idea is that the way is universal - for example
> **construct, deconstruct, autoconstruct, autoseed**. If, for more safety, the kernel is seeded back into DNA
> spaghetti every time, and the constructor loads before it and is not in it - or even if it is a part of it, the
> constructor always starts first - then at the last shutdown, where an autoseed was made and the kernel was
> spaghettified into a DNA structure, it can be unfolded: something like hashing or encrypting. Everything of the
> system's kernel can be in DNA form before it is called, and stay so; from it the function or file that will work
> is seeded as a copy, and the DNA itself stays closed. That is: to load a function, it is first handed to the
> constructor - which one it is - and it finds the chain and constructs it. So the kernel is never loaded anywhere
> whole, to be copied whole and scraped out. From what I saw in what we wrote with DeepSeek, even the chains packed
> well - very handy: a kernel streamlined in the form of DNA can be smaller still. Updating and patching can be done
> with a **strain of DNA**, instead of packing a lot of things.

## What was said before

- 10 October 2026 (docs/OPISANIE.md): vDNA is the closed form - not a program, a thread with the materials for it;
  a universal constructor reads it and synthesises the working object in memory without writing it anywhere. ASMO is
  the open code; vDNA is what the `.exe` is to the others.
- 11 October 2026 (TODO.md, part 4f): a universal constructor is made from the demo in the owner's repository vDNA;
  a program in this form cannot start by itself; what the constructor makes is again an ASMO object; programs in this
  form are checked by an AI, since the user cannot see the code.
- The DeepSeek talks (Ninux/deepseek, theme vDNA, five talks): "Testing vDNA aDNA Constructor with Python"
  (2026-05-22), "Bootloader Constructor Matrix System" (2026-06-04), "PIM Wave Phase Engine", "LEAP-MORT analysis",
  "Kernel fix for ASMO loading". To be read before the design is fixed.

## Claude's notes (14 October 2026)

**What fits what is there already.** The pieces the idea needs exist in some form: the start already proves the
kernel and the suits (the Sentinel's signed list); the kernel already puts on suits only when a word needs them (the
wardrobe at 0x96000 - "constructed when called" is how suits work today); the map of the disk is signed by stretches;
the build already turns sources into objects by rules. vDNA would make the *form on the disk* one thread, and the
*constructor* the one program that turns a named part of the thread into working code.

**The four words, as Claude reads them.**
- *construct NAME*: find NAME's chain in the thread, unfold it, check it, put it in memory (or write it as an object).
- *deconstruct NAME*: the reverse - an object or a function folded back into its chain.
- *autoconstruct*: at the start, the constructor unfolds what the start needs (the kernel's core), and the rest only
  when it is called.
- *autoseed*: at shutdown, what changed is folded back into the thread (the kernel "spaghettified").
- *a strain*: an update as a short thread that names chains and replaces them - only what changed travels.

**Said plainly - what it gives and what it does not.**
1. *Updates touching only what changed* (the owner's complaint, T135) - this the strain gives directly, and it can be
   had before the whole of vDNA: an update that carries chains (objects, suits, the kernel's parts) by name and hash,
   and writes only those whose hash differs.
2. *The kernel never whole in memory* - a function constructed on call is in memory while it runs; whoever controls
   the machine at that moment can copy it. What the thread protects is the code *at rest* (on the disk, on a stick):
   there it is folded and enciphered, and without the constructor's key it is spaghetti. That is real protection, the
   same kind BitLocker gives a disk - not protection against the running machine.
3. *Smaller* - code and text pack well (deflate took the Bible to 32 %); machine code packs less (about 50 - 60 %). A
   string form is not smaller than a binary one by itself; packing is what makes it small.
4. *The constructor first* - it must be the one thing that is not in DNA form (or it could not run): it belongs in the
   boot sector / UEFI start, signed, small. A cut-down constructor that unfolds the kernel at the start is the first
   step; the kernel's own parts constructed on demand come later (the suits already work that way).

**Questions for the owner.**
1. The demo in the repository vDNA - may Claude read it (where is it: a path on this PC)? It decides the form of the
   thread (alphabet, how a chain is named, how it is checked).
2. The first step: (a) the update as a strain (only what changed, T135) - useful at once; or (b) the constructor
   before the kernel, the kernel kept folded on the disk.
3. Is the thread enciphered with the machine's own key (each machine's DNA different), or with the build's key (the
   same thread for every machine)?
