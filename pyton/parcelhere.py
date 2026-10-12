# parcelhere.py - parcels between two running programs of this machine, through the relay (NinuxOS v3.1.79).
#
# docs/PROTOCOLS.md, part 4, the first way: "on the same machine: from program to program through a relay".
# The relay is the kernel's letter boxes (relay_put, relay_has, relay_take): anyone puts a parcel into the box of
# a program by its name, only that program takes it out.
#
#   from parcels import msg_text, parcel_get, parcel_data, parcel_text, parcel_from, parcel_ok
#   from parcelhere import parcel_send, parcel_next, parcel_me
#   parcel_send("Socials", msg_text(parcel_me(), "Socials", "hello", 0))
#   p = parcel_next()            the next parcel that waits in my box, or None; one changed on the way is dropped
#
# A parcel over 60 KB is to be cut with parcel_pieces first. This file calls the system, so it is not run under
# real Python.


def parcel_me():
    return task_name(task_mine())


def parcel_send(program, p):
    return relay_put(program, parcel_text(p)) != 0


def parcel_next():
    me = task_name(task_mine())
    while relay_has(me) != 0:
        t = relay_take(me)
        try:
            p = parcel_from(t)
            if parcel_ok(p):
                return p
        except ValueError as err:
            me = me + ""
    return None
