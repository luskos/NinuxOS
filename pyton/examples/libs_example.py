# libs_example.py - a library loaded as an object of compiled code and called directly (T122 way 2, pyton/libload.ptn)
from libload import lib_load

L = lib_load("wordkit")
print(sorted(L.keys()))
print(L["shout"]("hello"))
print(L["shout"]("hello", "?"))
c = L["count_words"]("a b a c b a")
print(c["a"], c["b"], c["c"])
print(L["total"]("1,2,x,40"))
add5 = L["adder"](5)
print(add5(10), add5(-5))
print(lib_load("nothing_here"))
