# The protocols of NinuxOS - first writing (v3.0.11)

What two programs must agree on to pass messages, pictures, video and files to each other, when
all they share is a handle. Programs are different (my messenger, your "lessenger"); the protocol
is one. No platform, no server that owns the talk, no browser.

This is a first writing by Claude from the owner's words (TODO.md, part 4d). The first of it is in code since v3.0.36 (the parcel as an object; Socials makes
and lists parcels) - part 6 says what. Every "open" below is a question for the owner; the rest is a proposal to be
corrected. It is built only from what the system already has: ASMO objects, Ed25519 signatures
and SHA-256 (the kernel has both), the identity of a machine (`whoami`), Meta Net of the suit
k_net, and the call of a named socket of another object (the system's table, +0x80).

## 1. One rule: what travels is an ASMO object

A message, a picture, a file - each travels as an ordinary object: DATA + META. Nothing new has
to be invented for storing, showing, checking or keeping it: `view` shows it, the cabinet keeps
it, the Sentinel's kind of check applies to it. A program that knows nothing about a kind of
message can still keep it and show its META.

The envelope is the META of the object:

| key | what | example |
|---|---|---|
| `type` | always `parcel` | `parcel` |
| `proto` | the protocol and its version | `nx.msg/1` |
| `from` | the handle of the sender | `luskos@7f3a91c2` |
| `to` | the handle of the receiver, or of a group | `mira@0b55e410` |
| `id` | the number of this parcel: the first 16 hex letters of the SHA-256 of its DATA and the META lines above the signature | `9c41...` |
| `re` | the `id` this one answers or continues (may be missing) | |
| `time` | seconds since 2000-01-01, by the sender's clock | `845210000` |
| `kind` | what the DATA are (the table of part 3) | `text` |
| `part` | for something sent in pieces: `n/of` | `3/12` |
| `sig` | Ed25519 signature of everything above, by the sender's key, in hex | |

The DATA are the content itself, as it is - the letters of the text, the bytes of the picture.

## 2. A handle

`name@machine`: the name a person chose, and the first 8 hex letters of the identity of the
machine the handle was made on (the ID `whoami` shows). With the handle goes a public key
(Ed25519); the secret half stays in the person's own objects. Two people "know each other's
handle" when each holds the other's handle and public key - passed by hand (a stick, a QR
picture as Support already shows) or over the network once.

- Open: one key a person, carried from machine to machine, or one key a machine?
- Open: where the list of known handles lives (an object `people`? Socials keeps it?).

## 3. The kinds (`proto` and `kind`)

| proto | kind | DATA | notes |
|---|---|---|---|
| `nx.msg/1` | `text` | the text, Windows-1251 today, UTF-8 when the system has Unicode (a META line `charset` says which) | |
| `nx.msg/1` | `seen` | empty | `re` names the message that was read |
| `nx.pic/1` | `image` | the picture as the system keeps pictures (width, height, dots); later PNG | one parcel if it fits, else pieces |
| `nx.file/1` | `object` | a whole ASMO object, header to trailer | this is how a program is given to someone: no installing |
| `nx.file/1` | `piece` | a piece of a bigger DATA | `part` = `n/of`, `re` = the `id` of the first piece; the last piece carries `sha` = the SHA-256 of the whole |
| `nx.video/1` | `frame` | one frame or a run of frames | pieces in order; a lost piece is skipped, not asked for again |
| `nx.video/1` | `sound` | a run of samples | as above |
| `nx.who/1` | `hello` | the sender's public key | the first parcel between two handles |
| `nx.who/1` | `here` | empty | "I am reachable now"; sent to those who hold my handle |

A program answers a `proto` it does not know with nothing; one it knows in an older version, in
that version. New kinds are added by adding rows, never by changing a row.

## 4. How a parcel gets there

Three ways, the same parcel in each:

1. **On the same machine**: from program to program through a relay - the sender calls the
   socket `take` of the relay object with the parcel; the relay calls `take` of the receiver.
   (No program reaches into another: DIRECTIVE.md.)
2. **Between two machines that see each other**: over Meta Net (k_net), which already signs and
   encrypts what it carries. A parcel is one Meta Net page, or several for pieces.
3. **Between machines that do not**: carried - on a stick (`share`, `send`, `get` exist), or
   left with a machine of NET that both reach, which keeps it until asked. Such a machine keeps
   parcels it cannot read: the DATA are encrypted for the receiver (part 5).

4. **Over a cable between two machines** (the owner, 11 October 2026: USB-C, "check-mate"):
   the two take turns - one sends while the other takes, then they change places - and a
   relay keeps count of whose turn it is. Needs a port on each machine that can be either
   end of a USB link, or Thunderbolt / USB4 (TODO.md, part 4f).

- Open: how a handle is turned into "where that machine is now" - this is the chain of machines
  (TODO.md, the order of work, 32). Until then: the address is typed, or found on the local net.

## 5. Closed to others

The DATA of a parcel are encrypted for the receiver, the META stay readable (so that a machine
that carries it knows where to). Proposal: X25519 from the two Ed25519 keys for a shared secret,
ChaCha20 for the DATA - both are small enough to write in PyTon or in a suit. A META line
`crypt:x25519-chacha20` says so; without the line the DATA are open.

- Open: is the META too much to leave readable (who talks to whom)? The alternative is a second,
  outer envelope with only `to`.

## 6. What a program must do to speak it

- keep its handle and key; answer `nx.who/1`;
- have a socket `take(parcel)`: check `sig`, then act on `proto` and `kind`, or keep the object;
- send by calling the relay's `take`.

Socials (apps/Socials.asmo) is the first such program; any other is as good.

**In code since v3.0.36:** `save_object(name, data, meta)` in PyTon writes an object whose META
is given line by line - so a program can make a parcel: `type:parcel`, `proto:nx.msg/1`,
`kind:text`, `from`, `to`, `time`, `id`, `charset`. Socials writes messages that way (the object
`p_ID`) and lists the parcels of the cabinet that are from or for its user's handle. The `id`
is eight hex letters of a simple sum for now, not of SHA-256; there is no `sig` and nothing is
closed to others; a parcel travels by the system's own carrying of objects.

## 7. What has to exist first

| needed | where it stands |
|---|---|
| the call of another object's socket from PyTon (`+0x80`) | the place is known (v3.0.11), not connected in py2asm |
| programs that live on while not on the screen (a relay must be there) | TODO.md, order of work 14 |
| signing and checking from a program (the kernel has Ed25519 and SHA-256 for itself) | no place in the system's table for it yet |
| the network functions for programs (`net_ask` ...) | TODO.md, order of work 11 |
| X25519 and ChaCha20 | not written |

## 8. Second writing (v3.0.99): the Dock, the link-icon, and the kinds the owner named

The owner, 11 October 2026: NET has no field to search in - no domains, no hosts; the others are
machines with NinuxOS. What a machine gives stands in its **Dock**, the one socket shown to the
outside; nothing deeper can be entered. Nobody remembers links: a thing that can be had has an
icon, and the icon knows where the thing is.

**The Dock** is, today, what Meta Net calls the public directory: the objects a machine marked
with `share`. `look ADDRESS` lists another machine's, `get ADDRESS NAME` fetches one, signed and
checked. The program Dock (apps/Dock.asmo) shows both sides and the machines one knows. What can
stand in a Dock today: pages, styles, images, texts, 60 KB each.

**The link-icon** is a parcel of its own kind - an object of `type:link`:

| key | what | example |
|---|---|---|
| `proto` | `nx.link/1` | |
| `kind` | `link` | |
| `what` | the name of the thing in the other machine's Dock | `guide` |
| `at` | where that machine is now (an address, until a pin finds it) | `192.168.1.20` |
| `machine` | the name the person gave that machine | `mira` |
| `pin` | the print of that machine's key, when pins exist (not yet) | |

It stands on the desk as an icon; opened, the Dock fetches `what` from `at`. A link-icon can be
given to somebody like any object: to have a thing is to have its icon.

**More rows for the table of part 3** (added, as the rule says, never changed):

| proto | kind | DATA | notes |
|---|---|---|---|
| `nx.msg/1` | `comment` | the text | `re` = the `id` of what is commented: a message, a picture, a page, an offer |
| `nx.pic/1` | `image` | as before | `re` may name the message or the offer it belongs to |
| `nx.video/1` | `clip` | a short video whole (frames and sound, pieces if it must) | `seconds` = how long |
| `nx.video/1` | `ad` | as `clip` | `for` = the `id` of the offer or the page it speaks for; a program may show or pass it over - it is marked, never hidden as something else |
| `nx.sound/1` | `sound` | samples (48 000 Hz, 16 bits, as the system plays them) | `seconds` |
| `nx.sound/1` | `voice` | as above | a spoken message; `re` as in `nx.msg/1` |
| `nx.link/1` | `link` | a line for a person to read | the keys of the table above |
| `nx.offer/1` | `new` | the page that shows the thing | `price`, `coin`, `seller` (a handle), `left` (how many): what Nizon lists |
| `nx.offer/1` | `used` | as above | `state` (how worn): what Nether lists |
| `nx.offer/1` | `taken` | empty | `re` = the offer; sent by the seller when it is gone |
| `nx.pack/1` | `object` | a whole ASMO object | `needs` = the names of the objects it wants beside it: what the Asmodian Codex lists |
| `nx.update/1` | `image` | a piece of a system image | `version`, `part`, `sha`; signed by the build's key - the only signature an update is taken by |
| `nx.keep/1` | `object` | an object kept for its owner on another machine | closed to the keeper (part 5): what the cloud program sends |

**What stands in the way of the last three** (`nx.pack`, `nx.update`, `nx.keep`) and of video:
Meta Net carries only pages, styles, images and texts, and nothing over 60 KB. Programs,
updates and anything large need Meta Net to carry any signed object, and pieces (`part`). That
is work in the suit k_net, not in the programs.

**How a program reaches NET** (v3.0.99): through the shell's own words. `shell_ask(line)` hands
the system a line; it is carried out between the programs' turns; `shell_state()` says when it
is done and `shell_answer()` gives what the shell said. Only a program the Sentinel knows may ask.

## 9. Third writing (v3.1.79): the envelope as code, and the relay that is there now

**`pyton/parcels.ptn`** makes, writes, reads and checks a parcel as parts 1 and 3 describe it: `parcel_new`,
`parcel_text` (the envelope as lines `key:value`, an empty line, the DATA), `parcel_from`, `parcel_ok` (is the
`id` still the sum of what the parcel carries), `parcel_pieces` / `parcel_join` (a parcel too big to go at once,
as `nx.file/1 piece` with `part` n/of and the SHA-256 of the whole in the last). The `id` is now what part 1
asks: the first 16 hex letters of the SHA-256 of the envelope lines above it and the DATA (`sha256_hex`, written
in PyTon, the same as the known answers). One function for each kind:

| proto | kind | function | new |
|---|---|---|---|
| `nx.msg/1` | `text`, `seen` | `msg_text`, `msg_seen` | |
| `nx.cmt/1` | `text` | `cmt_text` - a comment is always about something: `re` must name it | T56 |
| `nx.pic/1` | `image` | `pic_image` - lines `wide`, `tall` | |
| `nx.snd/1` | `clip` | `snd_clip` - line `rate`, samples a second | T59 |
| `nx.link/1` | `link` | `link_to` - the DATA name the thing, line `where` the machine that has it | T60 |
| `nx.video/1` | `frame`, `short`, `ad` | `video_frame` (line `frame`), `video_short` (`seconds`), `video_ad` (`seconds`, `about`) | T58 |
| `nx.who/1` | `hello` | `who_hello` | |

**Part 4, the first way, exists**: the relay of the kernel (v3.1.76 - v3.1.77) is letter boxes - anyone puts a
text into the box of a program by its name, only that program takes it out. `pyton/parcelhere.ptn`:
`parcel_send(program, p)`, `parcel_next()`, `parcel_me()`. It is not a socket `take` of a relay object, as part 4
first had it: a socket carries two numbers and runs on the caller's memory, so the relay became a part of the
kernel instead.

Still open, as before: `sig` (a program has no call for Ed25519), the closing of the DATA (part 5), where a
handle's key lives, and the carrying between machines (Meta Net).

## 10. Fourth writing (v3.1.94): the outside, through the relay program of another machine

The owner (13 October 2026): "a Windows Relay program that makes the requests to the internet; from Ninux we
connect to the relay only and use it as the way to the internet Windows already has ... no connection protocols
that are known already, the links are made through a relay for win/mac/linux/android."

NinuxOS has **one wire** to one other machine, and on the wire only parcels go. It knows no IP, no DNS, no TCP,
no TLS: those are the business of the machine that has them. The kernel gives a program the wire as three calls
(`wire_put`, `wire_has`, `wire_take`; programs function 0x1E, 0x1F). **A frame** on the wire is a line - the sign
`~` and how many letters follow - and then the parcel as part 9 writes it.

| proto | kind | DATA | notes |
|---|---|---|---|
| `nx.far/1` | `hello` | empty | "who is there", to the relay |
| `nx.far/1` | `here` | what machine the relay runs on | `re` names the hello |
| `nx.far/1` | `ask` | an address | lines `skip` (letters of the answer to pass over) and `room` (letters to send at most) |
| `nx.far/1` | `got` | that part of the answer, as text | `re` names the ask; lines `state`, `what` (the kind of thing), `size` (letters in all), `skip`, `charset` |
| `nx.far/1` | `no` | why it could not be had | `re` names the ask |

`pyton/reach.ptn` is the NinuxOS end (`reach_hello`, `reach_ask`, `reach_step`), `apps/Reach.asmo` the program
that asks and shows, `relay/relay.py` the relay (Python alone; it reads the envelope with the system's own
`parcels.py`). A page is given as its words, not its tags: NinuxOS has no browser and is to have none.

**The wire today** is the second serial port, which QEMU hands to the relay as a TCP port of the same machine -
the trial. **On a real machine** it is to be the USB cable of `link` (the debug face of the USB 3 controller: one
port answers as a device with two pipes); the calls and the frames stay as they are. Open: the relay is not
paired with a key (it answers whoever is on the wire), the DATA is not closed, only text is given, one program at
a time has the wire (a wire task behind the kernel's letter boxes is the way for many).
