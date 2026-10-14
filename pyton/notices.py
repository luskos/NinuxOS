# notices.py - a program tells the person something without a window of its own (NinuxOS v3.1.46; T19).
#
#   from notices import notify
#   notify("Chess", "mate - you have won")
#
# A notice is a line "who: what" added to the text object `notices` of the cabinet (the last twenty are
# kept). The desk sees that the object has changed and shows the new line at the upper right for five
# seconds; `view notices` shows them all. No call of the system was added for it: a notice is an object,
# like everything else, and any program that may write a text may give one.
# (This library calls the system - load_text, save_text - so, unlike formats and tables, it runs in
# NinuxOS only.) v3.2.11: the line is handed to the object Notifier (apps/Notifier.asmo) by the relay, and Notifier
# keeps it - the notices are an object that serves every program (PARADIGM 6.3); with no Notifier, kept here.


def notify(who, what):
    # v3.2.11: handed to the object Notifier (pyton/serve.py), which keeps it; with no Notifier, kept here as before
    if relay_put("Notifier", chr(10) + who + ": " + what) != 0:
        if open_with("notifier", "add", "notifier") >= 0:
            return 1
        relay_take("Notifier")
    t = ""
    if meta_of("notices", "type") == "text":
        t = load_text("notices")
    t = t + who + ": " + what + "\n"
    lines = 0
    for ch in t:
        if ch == "\n":
            lines = lines + 1
    at = 0
    while lines > 20:
        while t[at] != "\n":
            at = at + 1
        at = at + 1
        lines = lines - 1
    save_text("notices", t[at:])
    return lines
