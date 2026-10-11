# greet.py - an object for the seed in the full PyTon: texts, a list, a dict - and `arg`, the text
# typed after its name.
#
#   python pyton/py2many.py pyton/examples/objects/greet.py --full --target riscv64 --object greet --at PLACE

names = arg.split()
if not names:
    names = ["nobody"]
seen = {}
for n in names:
    seen[n.lower()] = seen.get(n.lower(), 0) + 1
print("Hello,", " and ".join(sorted(seen.keys())) + "!", len(names), "name(s) typed,", len(seen), "different.")
print(seen)
