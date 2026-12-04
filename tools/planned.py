# planned.py - the programs that are only planned: a place kept for each (the owner, 12 October 2026).
# "Make the new programs empty, without data - just named and there; I shall work on them when their time
# comes. For now only let them be inside and have META that says what they are."
# This writes apps/NAME.asmo for each of the list below - a program that has its name, its icon, META that
# says what it is to be and that it is planned, and a window that says the same - and lists them in
# apps/py2asm.txt and apps/planned.txt (the build puts those into the drawer `planned`, not on the desk).
# A file that is no longer the bare place (its first line no longer says "a place kept") is left alone:
# run again after the list grows, nothing written by hand is lost.
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIST = [
    ('Nizon', 'T28', 0xFFB020, 'A program for shopping.', 'Stands on NET: offers, messages, the Authenticator.'),
    ('Nether', 'T29', 0x7B5CFF, 'A program for second-hand things, like eBay.', 'Stands on NET, beside Nizon.'),
    ('Vedit', 'T30', 0xFF3D8B, 'A video editor.', 'Wants the video player and its formats first.'),
    ('Vplay', 'T31', 0x2FB7FF, 'A video player.', 'Wants a decoder for pictures in motion (H.264) and sound.'),
    ('Airxonix', 'T33', 0x00D6B4, 'A game: a clone of Airxonix.', 'A game for META.'),
    ('Blender', 'T36', 0xFF8A20, 'Blender, ported from its oldest version upward.', 'Version after version, so that the port is as sure as the original.'),
    ('Codex', 'T37', 0x9B7BFF, 'Asmodian Codex: ASMO objects, pieces of code, packages.', 'As Python has packages; fetched over NET.'),
    ('Bible', 'T38', 0xE8D8A0, 'Holy Bible - an ASMO program, just to be there.', 'Who does not want it hides it.'),
    ('Cloud', 'T39', 0x5FC8FF, 'A cloud storage program.', 'Stands on NET: objects kept on other machines.'),
    ('Webcam', 'T40', 0x66D17A, 'A webcam program.', 'Wants a driver for cameras on USB first.'),
    ('Ftp', 'T41', 0xC9CEDE, 'FTP: files to and from the machines of the world.', 'A relay to the old internet.'),
    ('Vps', 'T42', 0x8892B0, 'A virtual private server.', 'A machine of one\'s own, reached over NET.'),
    ('MarsCraft', 'T102', 0xD0603A, 'A game: MarsCraft.', 'The owner has not yet said what it is.'),
]
TEMPLATE = '''# {name}.asmo - {name} ({task}): a place kept for it. {what}
#
# The program is not written yet. The owner (12 October 2026): the new programs are to be inside, named,
# with META that says what they are; each is worked on when its time comes. So this is the program's
# place: its name, its icon, what it is to be - and nothing else. When it is begun, this file is where.
# (Made by tools/planned.py; once the first line no longer says "a place kept", that tool leaves it alone.)

from look import look_load, look_changed, look_colour, look_element, look_size, look_slider, look_frame, look_fit, look_c, look_renew
META = {{"type": "icon", "label": "{name}", "kind": "app", "state": "planned", "task": "{task}", "about": "{what}"}}

LK = []         # the look of the system, as it was last read (pyton/look.ptn): no colour here is this program's own


def _c(role):
    return look_c(LK, role)


def _look_new():
    # has Settings changed the look since it was read: then it is read anew, and 1
    return look_renew(LK)



def draw(x, y):
    fill_round(x + 24, y + 8, 48, 48, 0x1C1A32, 10)
    fill_round(x + 28, y + 12, 40, 40, {colour}, 8)
    fill_round(x + 32, y + 16, 32, 32, 0x1C1A32, 6)
    text_big(x + 40, y + 16, "{letter}", {colour}, 2)
    icon_name(x, y, "{name}")


def _show(wx, wy, ww, wh):
    window(wx, wy, ww, wh, "{name}")
    fill(wx + 12, wy + 40, ww - 24, wh - 52, _c("ground"))
    text_big(wx + 24, wy + 48, "{name}", {colour}, 2)
    text(wx + 24, wy + 92, "{what}", _c("text"))
    text(wx + 24, wy + 114, "{more}", _c("text_dim"))
    text(wx + 24, wy + 148, "Planned ({task} of the list): the program is not written yet.", _c("warn"))
    text(wx + 24, wy + wh - 40, "ESC closes", _c("text_dim"))


def open(sw, sh):
    wx = (sw - 480) // 2
    wy = (sh - 34 - 220) // 2
    ww = 480
    wh = 220
    _show(wx, wy, ww, wh)
    asked = window_w()                  # (T05) a program that asks how big its window is can be pulled by its corner;
    prev = 0                            # a double click on its title makes it whole (T106)
    while True:
        e = poll()
        if _look_new() == 1 or e == 3:
            ww = window_w()
            wh = window_h()
            _show(wx, wy, ww, wh)
        if e == 1:
            if key() == 27:
                break
        elif e == 2:
            mx = mouse_x()
            my = mouse_y()
            cursor_show(mx, my)
            b = mouse_buttons()
            if b == 1 and prev == 0:
                if mx >= wx + ww - 26 and mx < wx + ww - 8 and my >= wy + 6 and my < wy + 24:
                    break
            prev = b
    cursor_hide()
    return 0
'''
listed = open(os.path.join(ROOT, 'apps', 'py2asm.txt'), encoding='utf-8').read()
names = []
for name, task, colour, what, more in LIST:
    path = os.path.join(ROOT, 'apps', name + '.asmo')
    names.append(name.lower())
    if os.path.exists(path) and 'a place kept' not in open(path, encoding='utf-8').readline():
        print('%s: begun already - left as it is' % name)
        continue
    open(path, 'w', encoding='utf-8', newline='\n').write(TEMPLATE.format(
        name=name, task=task, what=what.replace('"', "'"), more=more.replace('"', "'"), colour='0x%06X' % colour,
        letter=name[0], lx=48 - len(name) * 4))
    if ('\n%s.asmo' % name) not in '\n' + listed:
        listed += '%-14s %s\n' % (name + '.asmo', name.lower())
open(os.path.join(ROOT, 'apps', 'py2asm.txt'), 'w', encoding='utf-8', newline='\n').write(listed)
open(os.path.join(ROOT, 'apps', 'planned.txt'), 'w', encoding='utf-8', newline='\n').write(
    '# The programs that are only planned (tools/planned.py): the build puts them into the drawer `planned`.\n'
    + '\n'.join(names) + '\n')
print('%d places kept: %s' % (len(LIST), ', '.join(names)))
