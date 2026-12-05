# From OOP to OP - how a class becomes NinuxOS objects (T181)

The owner, 5 December 2026: "we will rewrite parts of the OOP code so it is OP compliant: everything is an object,
it has the functions it needs, you only call it and it runs them locally; data is either source or product - no need
for more than that. There must be a simple way to see how a thing is in OOP and say AHA, this is how it is turned."

So this is not a translator that copies OOP structure. A port **rewrites** the code into the object paradigm (OP,
docs/PARADIGM.md). This page is the AHA sheet: each OOP pattern on the left, and on the right what it becomes.

## The three rules of OP

1. **Everything is an object.** An object has its META (what it is) and its sockets (what it can do).
2. **A socket runs where the object is.** You call it, it does its work locally, and you get the answer.
3. **Data is source or product.** *Source* is what goes in (a text, a picture, a table, a setting). *Product* is
   what comes out (a drawing, a file, a reply). Nothing in between lives on its own. There are no hidden object
   graphs and no state that only a class knows.

## The AHA table

| OOP | AHA - in OP |
|---|---|
| `class Recipe` with fields and methods | **an object** `recipe`: META says what it is; the methods are its sockets |
| `r = Recipe("soup")` (an instance) | **a source**: the data object `soup` (its text / DATA). There is no instance; there is data |
| `r.cook()` | `ob_call("recipe", "cook", "soup")` - the object takes the source, gives a product |
| fields (`self.salt`, `self.time`) | lines of the source (`salt 2`, `time 30`), read by the socket |
| a method that changes `self` | a socket that takes a source and writes a **new product** (or the source anew, saved) |
| a getter (`r.get_time()`) | not needed: the source is readable by anyone allowed (`load_text`) |
| inheritance (`class Soup(Recipe)`) | the object **has** the functions it needs: `soup_maker` carries `cook` (taken from recipe's source when ported) and its own `stir` |
| multiple inheritance (child cooks and knits) | the object simply has both sockets, `cook` and `knit`; if two parents did `cook` differently, the port chooses one, or keeps both by two names |
| an interface / abstract class | a **list of sockets** an object must have (META `sockets: draw, press, tap` - as widgets do) |
| polymorphism (`for s in shapes: s.draw()`) | `for nm in names: ob_call(nm, "draw", x, y)` - each object draws itself (as Desk2 draws widgets) |
| a constructor | the socket that makes the first source (`new`), or the source written by hand |
| a destructor / garbage collector | none in the object: a product or source nobody keeps is not kept (the drawer, Trainman's banks) |
| a static field / a singleton | a setting: a small text object everybody reads (`desk_layout`, `widgets_on`) |
| events / listeners / callbacks | a socket called when it happens (`tap`, `paint`, the relay's box `NAME.tap`) |
| an object holding another (`car.engine`) | a source naming another object (`engine v8`), its socket called when needed |
| a collection class (`List<Item>`) | a list in the program, or a text a line an item |
| `Vector3`, `Color`, `Point` (small value classes) | **not objects**: plain numbers or a short list inside the program (an object each would be far too slow) |
| exceptions | a socket answers what went wrong (a number below 0, or a text that says why) |
| templates / generics (`List<T>`) | written for what is really used; PyTon needs no types |

## One example, both ways

OOP (Python):

```python
class Recipe:
    def __init__(self, name, salt, time):
        self.name = name
        self.salt = salt
        self.time = time

    def cook(self):
        return "%s: %d minutes, salt %d" % (self.name, self.time, self.salt)


class Soup(Recipe):
    def stir(self):
        return "stirred " + self.name


s = Soup("soup", 2, 30)
print(s.cook())
print(s.stir())
```

OP (NinuxOS). The source is the text object `soup`:

```
salt 2
time 30
```

The object `souper`, with its sockets (apps/Souper.asmo):

```python
META = {"type": "icon", "kind": "tool", "label": "Souper", "sockets": "cook, stir",
        "about": "Cooks a recipe (a source) into what to do (a product)"}


def _get(src, key):
    for ln in load_text(src).split(chr(10)):
        w = ln.split(" ")
        if len(w) == 2 and w[0] == key:
            return w[1]
    return ""


def cook(src, b):
    return src + ": " + _get(src, "time") + " minutes, salt " + _get(src, "salt")


def stir(src, b):
    return "stirred " + src
```

Called by anyone:

```python
log(ob_call("souper", "cook", "soup"))
log(ob_call("souper", "stir", "soup"))
```

(A sketch: `ob_call` hands over two numbers, not texts. A real port names its sources by a number - as Figlet's
slots do: `render(7, 0)` reads `figlet_in_7`, writes `figlet_out_7` - or by a fixed name.)

**AHA:** the class `Recipe` and its child `Soup` became one object, `souper`, which has the two functions it needs.
The instance became a source, the text `soup`, readable and changeable by its owner without any program. The answer
is a product. Nothing in memory has to outlive the call.

## How a port goes

1. **Read the classes.** Each class answers: what does it need to know (its source), what does it give back (its
   product), and what can it do (its methods, which become the sockets).
2. **Big classes become objects** (a document, a window, a player, a scene, a service). **Small ones melt** into
   numbers and lists inside the code (vectors, colours, points, iterators).
3. **Flatten the inheritance.** Each object gets the functions of its ancestors that it really uses. A conflict
   (two parents doing the same thing differently) is decided once, written in a comment of the port.
4. **State becomes source.** What the class kept in fields across calls is written into its source: a text or DATA
   object, saved when it changes. What is only needed during one call stays a local variable.
5. **Connections become names.** A field pointing at another object becomes that object's name in the source. The
   socket is called by name, and the name is resolved once at the start, not on every call.
6. **Check by its products.** The port is right when the same sources give the same products as the original did.
   That is the test: original and port side by side.

## Where it is used

T160 (the programs of the world ported), T165 (a game brought in), T179 Pine (Wine's C has little OOP; its Direct3D
and COM interfaces are tables of functions - the same table above: "an interface = a list of sockets"), and Trainman
(memory: a product nobody keeps is not kept).
