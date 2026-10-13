# reach.py - the outside reached through the relay program of another machine (NinuxOS v3.1.94).
#
# The owner (13 October 2026): "a Windows Relay program that makes the requests to the internet; from Ninux we
# connect to the relay only and use it as the way to the internet Windows already has - with its settings, its
# drivers and everything ... no connection protocols that are known already, the links are made through a relay
# for win/mac/linux/android."
#
# So this machine knows no IP, no DNS, no TCP, no TLS. It has one wire (wire_put, wire_has, wire_take - the
# kernel's) and on it only parcels of ours (pyton/parcels.py) go, each in a frame:
#
#       ~LENGTH            a line: the sign ~ and how many letters the parcel has
#       the parcel         its envelope, an empty line, its DATA
#
# The kinds (docs/PROTOCOLS.md, part 10), proto `nx.far/1`:
#   hello   to the relay: "who is there"            here    its answer: DATA says what machine it is
#   ask     DATA = an address; lines `skip` (how many letters of the answer to pass over) and `room` (how many
#           letters to send at most)
#   got     the answer to an ask (`re`): lines `state`, `what` (what kind of thing it is), `size` (letters in all), `skip`; DATA = that part
#   no      the answer when it could not be had: DATA says why
#
#   from parcels import parcel_new, parcel_text, parcel_from, parcel_ok, parcel_get, parcel_data
#   from reach import reach_new, reach_wire, reach_hello, reach_ask, reach_step
#   r = reach_new()
#   reach_ask(r, "me", "example.com", 0, ticks())     -> the id of the ask, "" if the wire did not take it
#   p = reach_step(r)                                 the next whole parcel that has come, or None
#
# This file calls the system, so it is not run under real Python.

def reach_new():
    return {"buf": ""}


def reach_wire():
    # has this machine a wire at all
    return wire_has() >= 0


def reach_send(p):
    t = parcel_text(p)
    return wire_put("~" + str(len(t)) + "\n" + t) > 0


def reach_hello(r, me, time):
    return reach_send(parcel_new("nx.far/1", "hello", me, "relay", "", time, ""))


def reach_ask(r, me, address, skip, time):
    p = parcel_new("nx.far/1", "ask", me, "relay", address, time, "")
    _pc_set(p, "skip", str(skip))
    _pc_set(p, "room", "12000")         # letters of an answer asked for at once
    if reach_send(p):
        return parcel_get(p, "id")
    return ""


def reach_step(r):
    n = 0
    while wire_has() == 1 and n < 8:
        r["buf"] = r["buf"] + wire_take()
        n = n + 1
    b = r["buf"]
    if len(b) == 0:
        return None
    i = 0
    while i < len(b) and b[i] != "~":
        i = i + 1
    if i > 0:
        b = b[i:]
        r["buf"] = b
    j = 1
    size = 0
    while j < len(b) and b[j] != "\n":
        c = ord(b[j])
        if c < 48 or c > 57 or j > 8:
            r["buf"] = b[1:]            # no frame begins here: on to the next sign
            return None
        size = size * 10 + (c - 48)
        j = j + 1
    if j >= len(b) or len(b) < j + 1 + size:
        return None
    t = b[j + 1:j + 1 + size]
    r["buf"] = b[j + 1 + size:]
    try:
        p = parcel_from(t)
        if parcel_ok(p) and parcel_get(p, "proto") == "nx.far/1":
            return p
    except ValueError as err:
        t = ""
    return None
