# The Ninux Relay Network (T155): reach a person by number, over Wi-Fi relays

The owner (3 December 2026): *"you don't patch the ship, you make the water dry instead, so none of us get wet."*

Status: **design** - nothing of it is built yet. It joins T118 (NET / META with no IP addresses): T118 says how a
machine is *named* and *registered*; this says how a *person* is *reached* and how the path between two people
stays safe.

## 1. The idea in one paragraph

Every user has a **Ninux number** - a callable identifier such as `00359-5917-361-362`. The user registers it at a
**home relay**: their own Wi-Fi router, running relay firmware. When the user is somewhere else, on any **compatible
guest relay**, the device tells its home relay where it is, over the relay network itself. Whoever calls the number
reaches the home relay, which forwards the call to the guest relay the user is on now. Calls, texts, images, GIFs,
files and **functional objects** (ASMO) all travel this way. What protects them is not a fixed protocol built into
every device. Each pair of relays **negotiates** the protocol at the handshake, from a large and changing family of
protocols. When a breach is found, the relays roll out a fix themselves, **relay to relay**, until no relay is
exposed. A device does not have to be patched for its traffic to be safe again.

## 2. The Ninux number

```
  00359  -  5917  -  361  -  362
  ─────     ────     ───     ───
  country   region   personal part
  (routing  (post    (generated from the details the system asks at
   prefix)   code)    registration - not readable back into them)
```

- The **country** and **region** parts are only a routing prefix, like a telephone country and area code. They say
  which master relay to ask first. They are not a home address.
- The **personal part** is generated once, at registration, from a mix of details the system asks for. It is a
  one-way derivation: the number cannot be turned back into those details. It is checked for collisions in the
  region's register.
- Behind the number, the account is identified by a **key pair** that the device makes and keeps (as in T118, a
  machine is the print of its key). The number is the name people dial; the key is what proves that a device
  answering to that number really is its owner. A number cannot be taken over without the key.
- Moving house keeps the number. The region part says where the number was *issued*, not where its owner lives now.

## 3. The relays and their tree

```
                      ┌──────────────┐
                      │ country relay│   one or more master relays a country
                      └──────┬───────┘
               ┌─────────────┼─────────────┐
         ┌─────┴─────┐ ┌─────┴─────┐ ┌─────┴─────┐
         │county relay│ │county relay│ │    ...    │
         └─────┬─────┘ └───────────┘ └───────────┘
         ┌─────┴─────┐
         │ city relay│
         └─────┬─────┘
       ┌───────┴────────┐
 ┌─────┴──────┐   ┌─────┴──────┐
 │neighbourhood│   │neighbourhood│
 └─────┬──────┘   └────────────┘
   ┌───┴────┐
   │building│ ─── home relays and guest relays (the Wi-Fi routers)
   └────────┘
```

- **Home relay**: the user's own router. It holds the registration, which says that number X belongs to key K and
  can be reached via relay R. It is the only place that always knows where the user is now.
- **Guest relay**: any compatible router the user joins. It carries the user's traffic and tells the home relay
  where the user is. It never holds the user's registration.
- **Master relays** (building, neighbourhood, city, county, country) route by number prefix: a call for
  `00359-5917-…` climbs only as high as the nearest relay that knows the `00359-5917` branch, then descends.
  Master relays know branches, not people: they hold no list of where individuals are.
- **Where you are is kept private**: the home relay learns your current guest relay through a message that is
  sealed end to end. The relays in between carry it but cannot read it. Only the home relay, and through it the
  call, ever learns where you are.

## 4. A call, step by step

1. Ana dials `00359-5917-361-362`. Her device hands the call to the relay she is on.
2. The call is routed up and down the tree by prefix, to Ivan's **home relay**.
3. The home relay knows that Ivan is on guest relay G right now (from step 0 below), and forwards the call there.
4. At every hop, the two relays **negotiate the protocol** for this session (section 5).
5. Ivan's device answers. Ana and Ivan's devices agree **end-to-end keys** of their own (section 6), so the content
   is sealed between the two people whatever protocol carries it.

Step 0, at any time: when Ivan joins guest relay G, his device sends a sealed "I am at G" message to his home
relay, signed with his key. The home relay accepts it only with that signature.

The same path carries a **text, an image, a GIF, a file, or a functional object**. The relay network moves
sealed parcels. It does not need to understand them, and a new kind of content needs no change to any relay.

## 5. The protocol is negotiated, and varied

Today a protocol is a fixed thing. Every device speaks the same version, so one breach exposes every device at once,
and the fix waits until every device has been updated.

Here a relay offers, at each handshake, the protocols it supports **and has not withdrawn**. The two relays pick
one. Each relay keeps a cache of the protocols and their state (in force / withdrawn).

- **Diversity**: millions of relays, a family of protocol variants (framing, parameters, the order of steps,
  ciphers from a vetted set). Two hops of the same call need not use the same variant. A weakness found in one
  variant exposes only the links that use it, not the whole network.
- **The family is made from vetted parts**: the variants are combinations of reviewed building blocks (authenticated
  key exchange, authenticated encryption, signatures). They are not new cryptography invented for the purpose.
  Variety limits how far a breach reaches. The parts themselves are what keep each link safe.
- **Withdrawing** a protocol takes effect at the next handshake: a relay simply no longer offers it.

## 6. What protects the content, end to end

Relays carry calls and messages. They are not supposed to read them. So the protocols of section 5 protect each
*hop* (which relay talks to which, and what passes between them), while the content is sealed **from Ana's device
to Ivan's**, with keys only those two devices hold. A compromised relay can then delay or drop a call, but it cannot
listen to it or change it. This is what makes it acceptable that relays are run by many hands: homes, buildings,
cities.

## 7. When a breach is found: the patch wave

> *"You don't patch the ship, you make the water dry."*

1. A breach is found in protocol variant P.
2. The fix (P withdrawn, a replacement variant P′ added) is issued as a **patch, signed** with the network's release
   key. Its signatures are checked against the key chain up the tree (T118's register).
3. The patch **spreads relay to relay**: each relay that takes it passes it to its neighbours, up and down the tree.
   It spreads like a virus, but it is not one. A relay applies only a patch whose signatures hold, so a forged
   "patch" spreads nowhere.
4. While a link is still on P, it is treated as exposed. Sessions on it are **paused**: the transfer is held and
   resumes on P′. Or the sessions are **dropped**: a call is cut rather than carried over a broken protocol. The
   choice depends on the kind of traffic: a file can wait, a live call is better cut and redialled.
5. The wave ends when no relay offers P: **zero exposed links**. If another breach is found, another wave starts the
   same way.

Devices are not patched for this. A phone with old software reaches a relay that no longer offers the broken
protocol, and the handshake moves it to one that holds. The fix lives in the water (the network), not in every ship
(every device).

## 8. Engineering notes - what has to be decided before it is built

- **The relay firmware** has to run on routers. To start: OpenWrt-class routers (a package), or a NinuxOS relay
  object on a small board placed next to the router. Ordinary routers simply carry the traffic as today.
- **Reaching a home relay behind a home connection**: most home routers have no public, fixed address. Home relays
  keep an open link up to their building or neighbourhood relay, which is how calls come down to them. This is the
  same thing T118 needs.
- **Who signs patches** and who runs master relays: one owner, a group, a chain of keys? This decides how much any
  single party can do, so it is the first thing to decide, before code.
- **Time limits for a wave**: how long a relay may keep offering P after hearing of P′; what a relay that never
  updates is (cut off from the tree after a deadline).
- **Abuse**: a number can be called by anyone who knows it. Each user needs a way to refuse callers, and relays need
  limits on how many calls a number may make (against spam).
- **Emergency calls** must not depend on this network until it is proven.
- **Law**: running a public calling service is regulated in most countries (emergency calls, number ranges). The
  numbers here are their own space, not telephone numbers, and the first use is people calling each other inside
  the network.

## 9. Steps (when the owner says to begin)

| step | what |
|---|---|
| 1 | the number and the key: made at registration, the register of a region (T118's chain) |
| 2 | two NinuxOS machines on one network: a text between two numbers through one relay object, sealed end to end |
| 3 | the home relay and a guest relay: "I am at G", the call forwarded |
| 4 | protocol negotiation: two variants, a relay withdrawing one |
| 5 | the patch wave in QEMU: twenty relay machines, one breach, the wave measured until no link is exposed |
| 6 | voice: a call live, through the system's sound |
| 7 | the relay on a real router (OpenWrt) |
