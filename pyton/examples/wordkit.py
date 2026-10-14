# wordkit.py - a library of PyTon made into an object of its own (py2asm --library; T122 way 2): functions only,
# loaded by libs_example.py with lib_load("wordkit").


def shout(t, mark="!"):
    return t.upper() + mark


def count_words(t):
    n = {}
    for w in t.split():
        n[w] = n.get(w, 0) + 1
    return n


def _number(t):
    try:
        return int(t)
    except ValueError:
        return 0


def total(t):
    s = 0
    for w in t.split(","):
        s = s + _number(w)
    return s


def adder(k):
    return lambda x: x + k
