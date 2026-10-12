# solitaire_check.py - Solitaire.asmo's rules under real Python: thousands of random clicks, and after each one
# the 52 cards must all be there, once each, every pile in order where it is face up (T35).
import os
import random as rnd

src = open(os.path.join(os.path.dirname(__file__), '..', '..', 'apps', 'Solitaire.asmo'), encoding='utf-8').read()
n = {'random': lambda k: rnd.randrange(k)}
for name in ('fill', 'fill_round', 'text', 'text_big', 'notify'):
    n[name] = lambda *a: None
exec(compile(src.replace('from notices import notify', ''), 'Solitaire.asmo', 'exec'), n)
rnd.seed(7)
moves = wins = 0
for game in range(300):
    n['_new']()
    n['wx'], n['wy'] = 0, 0
    for step in range(600):
        if rnd.random() < 0.25:
            x, y = rnd.choice([n['_px'](0), n['_px'](1), n['_px'](3 + rnd.randrange(4))]) + 5, 50
        else:
            j = rnd.randrange(7)
            x, y = n['_px'](j) + 5, 150 + rnd.randrange(330)
        before = sum(n['F'])
        n['_click'](x, y)
        moves += sum(n['F']) - before
        cards = sorted([c for p in n['T'] for c in p] + n['STOCK'] + n['WASTE'] + [s * 13 + r for s in range(4) for r in range(n['F'][s])])
        assert cards == list(range(52)), 'cards lost or doubled'
        for j in range(7):
            p, up = n['T'][j], n['UP'][j]
            assert 0 <= up <= len(p) and (up > 0 or not p)
            for a, b in zip(p[len(p) - up:], p[len(p) - up + 1:]):
                assert a % 13 == b % 13 + 1 and n['_red'](a) != n['_red'](b), 'a pile out of order'
    wins += n['won']
print('300 games of 600 random clicks: no card lost, every face-up run in order; %d cards went up, %d games won' % (moves, wins))
