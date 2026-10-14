# serve.py - a thing several programs need, as an object that serves them (NinuxOS v3.2.11; PARADIGM 6.3, T122 way 1).
#
# The object is a program of the cabinet with a socket; a program asks it through the relay of the kernel:
#   svc_call(OBJECT, LABEL, SOCKET, TEXT)          hands TEXT over and starts OBJECT's SOCKET as a task; no answer
#   svc_ask(OBJECT, LABEL, SOCKET, TEXT, TICKS)    the same, and waits (giving its turn away) for the answer: a text,
#                                                  "" if none came in TICKS (100 a second)
# and the socket of the serving object, run as a task of its own:
#   req = svc_next(LABEL)        the next question waiting in its box: [where the answer goes, the text], or None
#   svc_reply(req[0], TEXT)      the answer put into the asker's own box ("" there: nobody waits)
# LABEL is the label of the serving object (its META label): the relay's box of that name opens only for the task of
# that name - the serving object itself. The answer's box is the asker's own (its task name and a number).
# What is handed over lives in memory (the relay), nothing is written to the disk. A text at most 64 KB.


def _svc_mine():
    t = ticks()
    me = task_name(task_mine())
    box = me + "." + str(t - (t // 1000) * 1000)
    if len(box) > 15:
        box = box[len(box) - 15:]
    return box


def svc_call(obj, label, sock, text):
    if relay_put(label, chr(10) + text) == 0:
        return 0
    if open_with(obj, sock, obj) < 0:
        relay_take(label)               # nobody will take it
        return 0
    return 1


def svc_ask(obj, label, sock, text, wait):
    box = _svc_mine()
    if relay_put(label, box + chr(10) + text) == 0:
        return ""
    if open_with(obj, sock, obj) < 0:
        relay_take(label)
        return ""
    t0 = ticks()
    while ticks() - t0 < wait:
        poll()
        if relay_has(box) != 0:
            return relay_take(box)
    return ""


def svc_next(label):
    if relay_has(label) == 0:
        return None
    t = relay_take(label)
    k = t.find(chr(10))
    if k < 0:
        return ["", t]
    return [t[0:k], t[k + 1:]]


def svc_reply(box, text):
    if box == "":
        return 0
    return relay_put(box, text)
