# first.py - the full PyTon on every machine: one of everything pyton/many/full.py reads.
# The same file runs under real Python; what it prints must be the same, letter for letter
# (python test/full/run_full.py). Numbers are kept small: a machine of 16 bits has 15 for one.

count = 0


def fact(n):
    if n <= 1:
        return 1
    return n * fact(n - 1)


def fib(n):
    a, b = 0, 1
    for i in range(n):
        a, b = b, a + b
    return a


def greet(name, where="NinuxOS"):
    return f"Hello, {name}, from {where}!"


def tick(by=1):
    global count
    count += by
    return count


def primes(limit):
    found = []
    for n in range(2, limit):
        ok = True
        for p in found:
            if p * p > n:
                break
            if n % p == 0:
                ok = False
                break
        if ok:
            found.append(n)
    return found


def hanoi(n, a, b, c, moves):
    if n == 0:
        return moves
    hanoi(n - 1, a, c, b, moves)
    moves.append((a, c))
    return hanoi(n - 1, b, a, c, moves)


def words(line):
    seen = {}
    for w in line.lower().split():
        seen[w] = seen.get(w, 0) + 1
    return seen


# numbers
x = 7
y = 2
print("numbers:", x + y, x - y, x * y, x // y, x % y, x ** y, -x // y, -x % y, abs(y - x))
print("bits:", x & 3, x | 8, x ^ 1, x << 2, x >> 1, ~x, -x >> 1)
print("compare:", 1 < 2 < 3, 1 < 2 > 5, x == 7, x != 7, not x, x and y, 0 or "empty", x if y else 0)
print("functions:", fact(6), fib(20), tick(), tick(5), count, min(4, 9, 2), max(4, 9, 2))

# texts
s = "Hello, NinuxOS"
print(s, len(s), s[0], s[-1], s[7:], s[:5], s[1:4])
print(s.upper(), s.lower(), s.replace("Hello", "Bye"), s.find("Ninux"), "Ninux" in s, "x" not in s)
print("a,b,c".split(","), " ".join(["x", "y", "z"]), "  trim  ".strip() + "|", "ab" * 3)
print(s.startswith("Hello"), s.endswith("OS"), "123".isdigit(), int("42") + 1, str(42) + "!", ord("A"), chr(66))
print(greet("world"), greet("you", "a machine of its own"), repr("q"), "a" < "b", "abc" == "ab" + "c")

# lists
nums = [5, 3, 8, 1]
nums.append(9)
nums.insert(0, 7)
print(nums, len(nums), nums[1:3], sum(nums), min(nums), max(nums), sorted(nums))
nums.sort()
last = nums.pop()
first = nums.pop(0)
print(nums, last, first, nums.index(8), 8 in nums, nums + [1, 2], [0] * 3, list(range(3)), list(range(10, 0, -3)))
nums[0] = 100
nums[1] += 1
print(nums, primes(40))
for i, n in enumerate(["a", "b"]):
    print(i, n, end="; ")
print()

# tuples and dicts
point = (3, 4)
px, py = point
print(point, px * px + py * py, (1,), len(hanoi(5, "a", "b", "c", [])), hanoi(2, "a", "b", "c", []))
ages = {"ann": 31, "bob": 27}
ages["cid"] = 40
ages["bob"] += 1
print(ages, ages["ann"], ages.get("dan"), ages.get("dan", 0), "bob" in ages, len(ages), sorted(ages.keys()), list(ages.values()))
for name, age in ages.items():
    print(name, age, end=" | ")
print()
print(words("the seed and the tree and the fruit"))

# loops
total = 0
n = 0
while True:
    n += 1
    if n % 2 == 0:
        continue
    if n > 15:
        break
    total += n
letters = ""
for ch in "pyton":
    letters = ch + letters
print(total, n, letters, None, True)
print("the end")
