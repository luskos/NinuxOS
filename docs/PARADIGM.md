# The paradigm of NinuxOS - the standard everything is written by

Standard **P1**, written down on 12 October 2026 at the owner's word: "write the paradigm down first and go by
it ... strict rules how everything is written, standardised ... if something has to be done differently because it
does not suit the system or its architecture, we change the standard - the paradigm - go through everything, and
bring the functional objects up to the new standard."

How to use this paper:
- **Before anything is written, it is set against these rules.** What cannot be said in them is not written until
  the owner has said how the rule changes.
- **A rule is changed only here, by the owner's word**, and the number of the standard goes up (P1 -> P2). Then
  every object is gone through and brought to the new standard; an object says which standard it is written by
  (rule 2.4).
- Each rule says whose it is: **[owner]** - said by the owner; **[proposed]** - Claude's proposal the owner has
  not yet refused or changed (it stands until he does); **[open]** - not decided: nothing is built on it.

## 1. What everything is

1.1 **Everything is a functional object: data + functions.** [owner] A program, a picture, a page, a table, a
    button, a text, a drawer: each is one ASMO object that carries its DATA, its META and its sockets (its own
    functions) with it. Programming *with* objects - never classes, inheritance, interfaces.
1.2 **Nothing lives outside an object.** [owner] No file system: the cabinet, drawers, objects. What a program
    keeps, it keeps in an object of the cabinet. (Standing exception, by the owner's word of 12 October 2026: the
    database has a place of its own on the disk - see 9.3 for what is to be put right inside it.)
1.3 **An object is whole.** [owner] It carries all it needs: nothing is installed. Sent, it runs; erased, it is gone.
1.4 **Open by presumption.** [owner] `view` shows the whole object. The closed form is a choice of the object
    (rule 4.5), and vDNA.

## 2. The ASMO object

2.1 Its parts and their order are those of `docs/NinuxOS_Architecture.tex`, "The ASMO v4 object": header, DATA,
    META, system sockets, named sockets, prockets, code, relocations, the end. [owner]
2.2 **META** is lines `key:value`. Every object has `type`, `name`, `kind`; an object people see has `label`. [owner]
2.3 An object with functions names them in `sockets:` in the order of its table. [owner]
2.4 **`standard:P1`** - every object written or brought up by this paper says so in its META. An object without
    the line is of before the standard. [proposed]
2.5 Names: lower case, letters, digits, `-` and `_`, at most 16 letters; a name is what the object is, not what
    made it. [owner: the limits are the system's; proposed: the rest]

## 3. DATA is one raw block

3.1 **The DATA of an object is treated as one raw block of bytes.** [owner] The system carries it and does not
    look into it.
3.2 **How the block is read is said in one place, in one language, the same for every kind of object** -
    elements of an interface, tables, parcels, pictures alike. [owner: "then it is better that it be common"]
3.3 That place is the META line **`parts:`**. [proposed] One part is `name=kind@start+length`, parts are parted
    by `, `:

        parts:state=byte@0+1, up=rgba@1+19200, down=rgba@19201+19200

    - `name`: what the part is, by the rules of 2.5;
    - `kind`: how its bytes are read - `byte`, `number` (8 bytes), `fraction` (8 bytes), `text` (letters, ended by
      a zero inside its length), `rgba` (a picture: 4 bytes a dot - blue, green, red, how solid the dot is, 0 clear
      to 255 solid - line after line; of the object's `size:WxH`, or of its own size said so: `rgba:28x28`), `raw`;
      a new kind is added here, never invented in an object;
    - `start`, `length`: in bytes from the start of DATA. A part that changes has a set length, so that the object
      does not change its size when its value does.
3.4 The line `parts:` is written by the tool that makes the object (Interfacer, Studio, the build), never by
    hand: its numbers must always fit the block. [proposed]
3.5 An object whose DATA is one thing (a text, a page, a picture) needs no `parts:`; its `kind` and `data:` say
    what it is, as now. [proposed]

## 4. Values and states

4.1 **An element keeps its value in its own data**: the text typed, the picture, the state of a tick. [owner]
4.2 **States are data.** [owner] A button that looks different when pressed carries both pictures as parts
    (`up`, `down`) and one part that says which is on (`state`) - not two objects.
4.3 **A value lives in memory.** [owner: "the conductor holds the memory - the surest is that it lives in
    memory, and is written only if it has to be written to the disk"]
4.4 **Whether and when a part goes to the disk is a need of the program, said by the object for each part.**
    [owner: "both are functional needs dictated by the program itself - the one, the other, or first the one and
    then the other"] The word after the part, in `parts:`: [proposed]
    - (nothing) or `!memory` - never written: what means something only while the program is open (pressed,
      under the mouse, which field has the keys, how far a list is scrolled);
    - `!leave` - in memory, written when the page or program is left: what is to be found next time (a text in a
      field, the place of a slider, a tick);
    - `!now` - written as it changes: what must not be lost when the power goes (a row of the database that was
      committed, a payment, a message sent).
    A program may also ask for a write at a moment of its own choosing.
4.5 **Known or hidden.** [owner raised it; the way is proposed] An open object has its `parts:` in META: anyone
    can read its data. A closed object leaves the line out: to the system its DATA is a block it cannot read, and
    only the object's own sockets know how - its data is reached through its functions alone.

## 5. An interface

5.1 **An interface is a page: an object of type `page` whose DATA is HTML + CSS.** [owner] Where a web page
    would use JavaScript, PyTon. No interface is drawn by hand with fill and text; no program holds its page as
    a text in its code.
5.2 **An element of an interface is an object**: a button, a panel, a slider, a checkbox, a text field, any
    other. [owner] `type:element`, `kind:` what it is. [proposed: the two words]
5.3 **Elements are made in Interfacer**: a picture is loaded, it is said what it is to be, and Interfacer puts
    out the object. [owner]
5.4 **Elements become children of a page**, laid out by the rules of the web. [owner]
5.5 **A page names a child by the name of the object**, as it already names a picture (`src`), a style sheet
    and another page (`href`). [owner] How the line of HTML is written for an element: [open]
5.6 **The function of an element is in a functional socket.** [owner] Whether that socket lies in the element
    itself or in the object the page belongs to, the element naming it: [open]
5.7 **Functions are given to elements in Studio**, where the elements are loaded as the parts of a program. [owner]

5.8 **The kinds of element and the parts each must have** (the typed theme; `tools/theme_glass.py`, TYPES):
    [proposed]

    | kind | parts, in this order | what they are |
    |---|---|---|
    | `button` | `state`, `up`, `down`, `off` | which picture is on (0 up, 1 down, 2 off); the three pictures |
    | `field` | `state`, `value`, `plain`, `focus` | 0 plain, 1 has the keys; the text typed (128 letters, kept on leaving); two pictures |
    | `tick` | `value`, `off`, `on` | 0 or 1, kept on leaving; two pictures |
    | `switch` | `value`, `off`, `on` | the same |
    | `slider` | `value`, `track`, `fill`, `knob` | 0 .. 1000, kept on leaving; the groove, the groove full, the knob (its own size) |
    | `tab` | `value`, `off`, `on` | chosen or not; two pictures |
    | `panel`, `bar`, `plate` | `face` | one picture |

    A theme is a set of such objects under one name (`theme:glass`), an object of `type:theme` with its numbers
    (colours, corners, heights) a line `name:value` each, and a style sheet `theme_NAME` for pages. A new theme
    makes the same kinds with the same parts: a program written for one theme works with another.

## 6. Programs and functions

6.1 A program is written in PyTon and compiled by `pyton/py2asm.py` into an ASMO object. No other language;
    other ways of writing are dialects turned into PyTon. [owner]
6.2 **What a program can do for others is a named socket**, one for each thing, named by what it does (`ask`,
    `add`, `show`). A socket that only the program itself uses does not exist: it is a function inside. [proposed]
6.3 **A thing several programs need is an object with sockets** - "a system object function" - **not source
    copied into each of them.** [owner: "ASMO + web interfaces + system object functions"]
6.4 A program keeps no state in loose variables that should be an object's value: what it shows and what it
    remembers are parts of objects (4.1). [proposed]
6.5 Between two programs stands a relay; no program reaches into another, and nothing is asked of the person. [owner]
6.6 No permissions, no prompts, no installing, no browser, no accounts: not proposed, not built. [owner]

## 7. The kernel

7.1 `.kasm` is the kernel and its suits; `.asmo` is everything else. [owner]
7.2 **The kernel stays small, a pilot**: what it does beyond its core is in a suit it puts on. Kernel functions
    are never loaded from plain objects, and assembly is written only for what cannot be an object. [owner]
7.3 A part of the owner's that exists is never replaced. It is opened and read first; what is added to it is
    added inside it and acts on what it already does (Photon: a switch on its own scene). [owner]

## 8. How work is written down

8.1 `DIRECTIVE.md` stands as it is: versions, TODO, CHANGELOG, the paper of the architecture, the sealed push. [owner]
8.2 Every new object is described before it is written: its DATA and `parts:`, its META, its sockets, its page.
    The description goes into the notes of the version. [proposed]

## 9. What is not yet by this standard (found on 12 October 2026; TODO.md, T122)

**T122 closed, 14 October 2026 (v3.2.12)**: its own order (Base as a page; Based folded in; the five small
programs; the libraries as objects) is done or settled - Sudoku, Auth, Solitaire, Chess, QR, Source in 9.1 stay as
they are: the owner decided (14 Oct) the small games and full-screen programs are META's, not NET's, so T122's
page/socket rule was never meant for them. 9.2's libraries are left for later, at leisure, not under T122 any more.

9.1 Base, Based, Sudoku, Auth, Solitaire, Chess, QR, Source (v3.1.96): programs with the two sockets draw and open and one loop
    inside; every interface drawn by hand; state in loose variables. Against 5.1, 6.2, 6.4.
    *Base: v3.2.06 a page of its own with sockets tables, show, ask; v3.2.07 Based folded into it (one object for the
    database: its page, its sockets, the engine for others by the relay and the cabinet).*
9.2 `pyton/sql.ptn`, `tables.py`, `basedisk.py`, `based.py`, `basehere.py`, `parcels.py`, `parcelhere.py`,
    `packed.py`, `notices.py`: source compiled into each program. Against 6.3.
    *v3.2.11-12: both ways out are there - an object that serves by the relay (pyton/serve.ptn; Notifier is the first)
    and a library as an object of compiled code loaded into the program (py2asm `--library` or META "type":
    "library"; `from libload import lib_load`; Wordkit, Libtry). The libraries above are not moved yet.*
9.3 The tables of the database: text in the region of the disk, with no header, no META, no `parts:`. Against
    1.1, 3.2.
9.4 The relay and the door to the database's place: assembly in the kernel itself. Against 7.2 (a suit at least).
    The same for the door to the source container (v3.1.96: `source_service`); its check at the start is in a suit.
9.5 The trial of v3.1.85 (Base, key P): the page built as one text by the program. Against 5.1 - 5.4.
    *Put right in v3.2.06*: the page of Base is an object of its own (pages/Basepage.asmo); the program holds no
    page in its code.

9.6 What is known to work for 5.5 - 5.6 with the NET the system has (v3.2.03; a finding, not a rule): a button
    names a socket as `onclick="object.socket"`; the page hands a typed text over by keeping it as a text object
    of the cabinet (`PAGE_FIELD`), a line each in its script - the PyTon of pages takes no call inside a call.

9.7 Found in v3.2.06 (a finding, not a rule): an object the build puts into the cabinet is the system's - a
    program that writes it makes the system ask for the Administrator. So a page of the build is a pattern that is
    never written: what a socket answers goes into a copy of it that is the user's (`basepage_out`), inside one
    element (`id="out"`), nothing else of the page touched.

## 10. Open, to be decided by the owner

- 5.5: the line of HTML that names an element object.
- 5.6: the socket of an element - in the element, or in the page's object.
- The exact words of `parts:` (3.3) and of when a part is kept (4.4) are Claude's proposal.
- Whether `standard:` (2.4) is wanted at all.
