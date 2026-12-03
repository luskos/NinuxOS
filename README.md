Functional alpha state test NinuxOS WIP

Based on Python semantics and dialectic 
coding environments.

Everything that is is an object,
usual OOP paradigm is a complication
so it is based simply on OP
[Objectual Programming]
everything has the capability to be a
functional object containing data,
accepting system functions, adding own
functional sockets, meaning that the
code and data are one and the same.

Imaging a picture or a movie i.e.

PNG or AVI file that doesnt require 
a player as functional sockets in the
Object are providing the player withing
the file itself.

Superfluid programming paradigm,
allowing to get done anything
needed with the data bypassing
structural complications of type
Programming stack layer of 
multidependencies.

Main object is considered .ASMO
ASM is chosen for array of reasons.
By nature hard to write and remember.
This inherent hardware architecture problem is
overrun with the help of the Transpiller.

Not either interpreter or compiler, though
PyTon dialect is compiled although original
Python is using an interpreter.

The structure of .ASMO is modeling a blob
or more over ASM structured file getting
header, footer, magic words, adress 
locations, functional code, data, meta data
etc...standartized command loop in ASM
allowing support of all architectures
or ASM dialects running fine on bare metal.

All written in The Studio formally built
in the Command Core,
inacessable from the desktop
environment for security reasons where
literally the kernel resides.

The Core have it's own way of doing things,
.KASM file format, KASMS acting as
multi or single facet suits the core
uses, as core is considered more over as
functional data octopussing on functional
empty shell KASM objects for protection
and security.

GPU acceleration is problematic
all sorts of differential methods are used
mainly 3d core engine as SUB-GPU 
acceleration on a CPU.

Following the paradigm of simplicity all needed for interfaces can be done in simple html + css. This give freedom and avoidance of complications. The web infrastructure can fit nice just the backend can be PyTon instead of accomodating one more language (JavaScript) could be any language as a whole considering the architecture end-to-end, or start-to-finish.

There isn't file system per say. There is file cabinets instead, structured properly, database is considered instead of file system with overheads, HDD wont be exposed to outside objects than the OS for security, wont be reachable in software means by connection if not explicitly allowed.

Usual networking is planned to be a Relay socket for Internet access or Meta structured space for Ninux Nodes to share, create and use with local or global Gateways type of Ready Player One. Virtual goods can be stored locally and have real word meaning and value.

Forwarding and Backwarding connection sockets for cloud computing and relieving device manufacturing to simple connected periferals for the cheap.

System by design should allow selling/trading Meta properties 
as Space or Computing power from sleeper nodes on idle for example.

It is considered all functions of Functional Objects to have extensions in such a way that more players at a spot means less computing costs. Cheaper devices can run AAA Games for example.

Symbiotic mobile device GPU sharing could allow SubGpu the power needed to compute extremes on the extra hardware socket runnin Mobile Ninux on usbc or better port
allowing bifocal check-mate connection.

Old devices software can be  refreshed with the new OS to limit 
the carbon footprint and give life and
purpose to discarded devices.

Connectivity would be reliant on protocols
instead running by brand.

Everyone can make his own irc type of program for sharing pictures, text and media but interface can be just ANYTHING
Ninux Skype type of interfaced object can
work alright with Ninux Messenger type due
to official or private protocols they can work just fine, as data would be objectified and delivered alright.

Issues with desktops are no longer present
as anyone can do their thing however they
like. Desktop is just system functional type of SASMO object programmed in a way user alike.

Browsing could be just as simple plug and play objects filled for any data needed
acting as normal, server is plain Ninux
with socketed page on it with proper tags

Mail server is considered to be local

Machines running on the network are considered part of blockchain networking
by identification.

Kernel core is responsible for building
and admin access is defaulting, desk/meta mode doesnt have reach, elevation type protection. 

## The relay network: reach a person, not an address (design, T155)

Every user gets a **Ninux number**, e.g. `00359-5917-361-362`: a country and region prefix, for routing only, then a
personal part generated once from the details asked at registration. Behind it stands a key pair kept on the device,
so nobody can take over a number. The number is registered at a **home relay**, the user's own Wi-Fi router running
relay firmware. On any compatible **guest relay**, the device quietly tells its home relay where it is, and anyone who
dials the number is forwarded there. Calls, texts, images, GIFs, files and functional objects all travel as sealed
parcels, end to end between the two people. Relays carry them but cannot read them.

Relays form a tree: country, county, city, neighbourhood, building, home. They route by number prefix and hold no
list of where people are. The protocol between two relays is not fixed: it is **negotiated at every handshake** from
a large family of variants built from vetted cryptographic parts, so one breach exposes only the links that use that
variant. When a breach is found, a **signed patch spreads relay to relay** like a wave. Sessions on the broken
variant are paused or dropped, and the wave ends when no link is exposed. Devices need no update: they simply meet
relays that no longer offer the broken protocol.

*You don't patch every ship - you make the water dry, so nobody gets wet.*

Full design, open questions and build steps: [docs/RELAY_NET.md](docs/RELAY_NET.md).
