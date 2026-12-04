# json_csv_xml.py - JSON, CSV and XML (pyton/formats.ptn) read and written.
# Runs the same under real Python (see pyton/test.py).
from formats import json_read, json_write, csv_read, csv_write, xml_read, xml_write, xml_element, xml_find, xml_all


def show(what, value):
    print(what + ":", value)


# ---- JSON
text = '{"name": "Files", "size": [640, 470], "rows": 14, "open": true, "icon": null, "ratio": 1.5, "say": "a \\"b\\"\\n\\u0041"}'
v = json_read(text)
show("name", v["name"])
show("size", v["size"])
show("rows + 1", v["rows"] + 1)
show("open", v["open"])
show("icon is None", v["icon"] is None)
show("ratio * 2", v["ratio"] * 2)
show("say", v["say"])
show("keys", sorted(list(v.keys())))
out = json_write(v)
print(out)
print(json_write(json_read(out)) == out)
print(json_write({"window": {"title": "Notes", "at": [10, 20], "parts": [{"kind": "button", "text": "OK"}, {"kind": "list", "rows": []}]}}, 2))
print(json_write([1, -2, "three", [], {}, True, False, None, "tab\there"]))
print(json_read(" [ 1 , 2 ,\n 3 ] "))
print(json_read('"alone"'), json_read("-17"), json_read("[]"), json_read("{}"))
for bad in ['{"a": 1', '[1, 2,, 3]', '{"a" 1}', '"open', '[1] 2', '']:
    try:
        json_read(bad)
        print("taken:", bad)
    except ValueError as e:
        print("refused:", e)
print(isinstance(1, int), isinstance("a", str), isinstance([1], list), isinstance({}, dict), isinstance(1.5, float),
      isinstance(True, bool), isinstance(True, int), isinstance(1, bool), isinstance((1, 2), (list, tuple)), isinstance("a", (int, float)))

# ---- CSV
rows = csv_read('name,kind,size\nFiles,app,39752\n"Smith, John","says ""hi""",12\r\nlast,,\n')
for r in rows:
    print(len(r), r)
print(csv_write(rows), end="")
print(csv_read(csv_write(rows)) == rows)
print(csv_write([["a", 1, 2.5], ["two\nlines", "x;y", ""]], ";"), end="")
print(csv_read("a;b;c\n1;2;3", ";"))
print(csv_read(""), csv_write([]) == "")

# ---- XML
page = '''<?xml version="1.0"?>
<!-- a window described -->
<window title="Notes &amp; more" width="640" height='470'>
  <row>
    <button id="ok">OK</button>
    <button id="no" wide="yes"/>
  </row>
  <list rows="14"><![CDATA[a < b]]></list>
  some text &lt;here&gt; &#65;&#x42;
</window>'''
w = xml_read(page)
show("tag", w["tag"])
show("title", w["attrs"]["title"])
show("width + 1", int(w["attrs"]["width"]) + 1)
show("text", w["text"])
show("children", [c["tag"] for c in w["children"]])
row = xml_find(w, "row")
for b in xml_all(row, "button"):
    print(b["attrs"]["id"], "[" + b["text"] + "]", sorted(list(b["attrs"].keys())))
show("list", xml_find(w, "list")["text"])
show("none", xml_find(w, "nothing") is None)
print(xml_write(w))
print(xml_write(w, 2))
print(xml_write(xml_read(xml_write(w))) == xml_write(w))
made = xml_element("panel", {"name": "a<b"}, [xml_element("label", None, None, "x & y"), xml_element("line")])
print(xml_write(made))
for bad in ['<a><b></a>', '<a x=1/>', '<a', 'text', '<a>']:
    try:
        xml_read(bad)
        print("taken:", bad)
    except ValueError as e:
        print("refused:", e)
