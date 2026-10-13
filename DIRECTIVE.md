# How the work on NinuxOS goes

The standing instructions of the owner (luskos) for Claude. Read this first in every session;
it stands until the owner changes it. Set on 10 October 2026.

## Who does what

- **Claude writes the code. The owner builds and tests it.** Claude does not run the system in
  QEMU, does not run test suites, does not build to "see if it works". Testing costs tokens and
  is the owner's part.
- If something is serious enough that it truly has to be checked before it is handed over,
  Claude **asks first**, says what would be run and why, and waits. An exception given once
  holds for that one piece of work.
- Reading is not testing: Claude may read sources, disassemble objects, search the image, and
  check that a file it wrote is valid syntax.
- When the owner reports an error, Claude fixes the code; it does not start testing on its own.

## What the system is (so that nothing is built against it)

**The standard everything is written by is `docs/PARADIGM.md`** (P1, 12 October 2026; the owner: "write the
paradigm down first and go by it"). It is read before anything is written; what cannot be said in its rules is
not written until the owner has changed the rule. The lines below are its short form.

- Programming with objects, **not** object-oriented programming: no `class` in PyTon, ever.
  A program is an ASMO object: Header + DATA + META + system sockets + named sockets (+ prockets).
- `.asmo` are objects of the system and of the user, `.kasm` are parts of the kernel.
- PyTon is the whole back end. Interfaces are HTML + CSS; where a web page would use JavaScript,
  NinuxOS uses PyTon. Everything written in PyTon goes through `pyton/py2asm.py` to assembly and
  becomes ASMO objects. No other language is added.
- No file system: the cabinet, drawers, objects.
- **The project travels inside the system - locked** (the owner, 13 October 2026: "the files in text form, in
  a program, backed up in the build itself ... everything closed with the administrator's passphrase, the source
  code most of all"): the build puts every text of the project (the papers, the sources) into the image itself,
  locked with the owner's passphrase (tools/source_container.py `pack --texts`), and the program Source reads
  them. Nothing of it lies in the image in the clear. A new paper or program of the project is in it by being a
  file git knows.
- **Other languages are dialects** (c2asm, c++2asm, c#2asm, java2asm, js2asm: pyton/clike.py):
  the way of writing only, turned into PyTon and compiled by py2asm; plain code, never
  classes, interfaces, inheritance - object programming, not OOP. What a dialect does not
  read it refuses with a line that says so; nothing is quietly done differently.
- **No installing.** A program is an object that carries all it needs: sent, it runs; `erase`
  removes it.
- **No permissions and no prompts.** A program does its own work and is given no way to anything
  else. Shell = the system; desktop = programs; NET = the internet; META = games, 3D, later
  intelligences. Between two programs stands a relay (a bridge), never a question to the user.
- **Open by presumption:** `view` shows the whole object, code and data. The closed, commercial
  form is vDNA (data as chains a constructor loads).
- **No web and no browser.** NET is the cluster of NinuxOS machines; what is shared between
  programs is protocols, not platforms. Ask reaches intelligences through a relay with API keys.
- Do not propose what the other systems do (stores, installers, permission prompts, a browser,
  cookies, accounts) as something NinuxOS lacks. Measure it by its own design (TODO.md, 4d).

## After every piece of work

1. `TODO.md` - what was done comes off, what was found goes on.
2. `CHANGELOG.md` - one entry for the version.
3. `docs/NinuxOS_Architecture.tex` - whatever became known or changed: formats, the start, the
   kernel, the shell and its commands, PyTon, the tools. It is the one full description.
4. `docs/chat/` - a copy of the conversation.
5. `VERSION` goes up - **every time**: it is what the system itself shows when it starts. The
   build (`tools/build_disk.py`, run by Puffus) writes it into the kernel's texts, so a stick with
   an old number is a stick with an old build. Then build `disk.img`, a commit, a tag, a push to
   https://github.com/luskos/NinuxOS (private).

## Versions

`v3.x.xx`. A small update raises `xx` (v3.0.01, v3.0.02 ...); a big one raises `x` and starts
`xx` again (v3.1.00). The number is always seven letters (`v3.0.03`): the build puts it in the
place of `v2.9.59` in the core of the kernel, byte for byte. The extension of the kernel is
checked by SHA-256 and cannot be touched yet, so `machine` and Setup still say v2.9.59
(TODO.md, part 1).

## Where the work is

`NinuxOS_v3` is the project. `NinuxOS_v2.9.59` beside it is the state before v3 and is left
alone; the folders above them (apps, boot, kernel ... recovered from the lost partition) hold
foreign data under the old names and are never read for facts.

## Answers

In Bulgarian, short, the result first. Say plainly what was not run and what is not known.

## A sound when a prompt is done

The owner does other things while Claude works. As the last thing of every answer - whatever the
answer was - Claude runs `python C:\Users\Vatlot\Desktop\claude_done.py` (three notes and Windows'
own sound), so that he hears it is his turn. (The owner, 12 October 2026.)
