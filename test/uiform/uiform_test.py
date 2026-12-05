# test/uiform/uiform_test.py - pyton/uiform.ptn under Python (v3.4.04; T12, T13, T14): one form written in XML, in JSON
# and in CSV is read into the very same items; a check is turned, a field typed into, the values read back.
import os

HERE = os.path.dirname(os.path.abspath(__file__))
PY = os.path.join(HERE, "..", "..", "pyton")
g = {}
exec(open(os.path.join(PY, "formats.ptn"), encoding="utf-8").read(), g)
src = open(os.path.join(PY, "uiform.ptn"), encoding="utf-8").read().replace("from formats import json_read, csv_read, xml_read", "")
exec(src, g)

XML = """<form title="Hello" w="360" h="200">
  <label x="16" y="16" text="Your name:"/>
  <field name="who" x="16" y="40" w="200"/>
  <check name="news" x="16" y="80" text="Send me news"/>
  <button name="ok" x="16" y="120" text="OK" colour="0x3A7A4A"/>
</form>"""
JSON = """{"title": "Hello", "w": 360, "h": 200, "items": [
  {"kind": "label", "x": 16, "y": 16, "text": "Your name:"},
  {"kind": "field", "name": "who", "x": 16, "y": 40, "w": 200},
  {"kind": "check", "name": "news", "x": 16, "y": 80, "text": "Send me news"},
  {"kind": "button", "name": "ok", "x": 16, "y": 120, "text": "OK", "colour": "3A7A4A"}]}"""
CSV = """kind,name,x,y,w,h,text,colour
form,,,,360,200,Hello,
label,,16,16,,,Your name:,
field,who,16,40,200,,,
check,news,16,80,,,Send me news,
button,ok,16,120,,,OK,0x3A7A4A
"""
a = g["ui_read"](XML)
b = g["ui_read"](JSON)
c = g["ui_read"](CSV)
assert a == b == c, (a, b, c)
assert a[0] == "Hello" and a[1] == 360 and a[2] == 200 and len(a[3]) == 4
assert a[3][3][7] == 0x3A7A4A and a[3][1][4] == 200 and a[3][3][4] == 90      # a colour given, a size of its kind
assert g["ui_hit"](a, 100 + 20, 50 + 45, 100, 50) == 1                         # the field
assert g["ui_hit"](a, 100 + 60, 50 + 85, 100, 50) == 2                         # the check's words
assert g["ui_hit"](a, 100 + 300, 50 + 10, 100, 50) == -1
g["ui_press"](a, 2)
for ch in "Ana":
    g["ui_key"](a, 1, ord(ch))
g["ui_key"](a, 1, 8)
assert g["ui_values"](a) == {"who": "An", "news": "1"}
print("uiform: the three formats give the same form; typed and ticked:", g["ui_values"](a))
