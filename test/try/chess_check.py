# chess_check.py - Chess.asmo's rules under real Python: the number of games of 1 .. 4 moves from the start
# must be 20, 400, 8902, 197281, and from a position with castling, taking in passing and pawns about to
# become queens ("Kiwipete") 48, 2039, 97862 - the numbers every chess program is checked by (T34).
import os
import sys

src = open(os.path.join(os.path.dirname(__file__), '..', '..', 'apps', 'Chess.asmo'), encoding='utf-8').read()
n = {'random': lambda k: 0}
for name in ('fill', 'fill_round', 'text', 'text_big', 'notify'):
    n[name] = lambda *a: None
exec(compile(src.replace('from notices import notify', ''), 'Chess.asmo', 'exec'), n)
ok = True


def want(what, got, right):
    global ok
    ok = ok and got == right
    print('%-40s %d%s' % (what, got, '' if got == right else '   WRONG, wanted %d' % right))


n['_start']()
for depth, right in ((1, 20), (2, 400), (3, 8902), (4, 197281)):
    want('from the start, %d moves' % depth, n['_count'](depth), right)
rows = 'r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R'.split('/')
kinds = {'p': 1, 'n': 2, 'b': 3, 'r': 4, 'q': 5, 'k': 6}
board = []
for row in rows:
    for ch in row:
        if ch.isdigit():
            board += [0] * int(ch)
        else:
            board.append(kinds[ch.lower()] + (8 if ch.islower() else 0))
n['B'][:] = board
n['RIGHTS'][:] = [1, 1, 1, 1]
n['side'], n['ep'] = 0, -1
for depth, right in ((1, 48), (2, 2039), (3, 97862)):
    want('from the hard position, %d moves' % depth, n['_count'](depth), right)
sys.exit(0 if ok else 1)
