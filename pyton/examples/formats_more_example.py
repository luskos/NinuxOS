# formats_more_example.py - v3.3.28 (T54): gzip, HTML, RTF, .xlsx, .pptx and .epub read by pyton/packed.ptn.
# The archives are made here by zip_write (stored), so the test needs no file. Runs the same under real Python
# (see pyton/test.py).
from packed import gzip_unpack, html_text, rtf_text, xlsx_text, pptx_text, epub_text, zip_write, text_bytes, bytes_text, utf8_text, cp_letter, office_text


def plain(ln):
    # a letter past 127 said by its number (the console of each prints those its own way)
    out = []
    for ch in ln:
        if ord(ch) > 127:
            out.append("<" + str(ord(ch)) + ">")
        else:
            out.append(ch)
    return "".join(out)


def show(what, t):
    print(what + ":")
    for ln in t.split(chr(10)):
        print("  |" + plain(ln).replace(chr(9), " <tab> ") + "|")


G = [31, 139, 8, 0, 0, 0, 0, 0, 0, 255, 75, 175, 202, 44, 176, 82, 40, 205, 43, 72, 76, 206, 78, 77, 81, 200, 204, 83, 8, 168, 12, 201, 207, 211, 81, 200, 44, 41, 86, 40, 46, 205, 85, 72, 206, 72, 5, 201, 232, 1, 0, 167, 149, 130, 200, 41, 0, 0, 0]
print("gzip:", bytes_text(gzip_unpack(G)))
B = G[0:len(G) - 5] + [0, 0, 0, 0, 0]
try:
    gzip_unpack(B)
except ValueError as err:
    print("refused:", err)

H = "<html><head><title>A page</title><style>p { color: red }</style><script>var x = 1 < 2;</script></head>"
H = H + "<body><h1>Hello &amp; welcome</h1><p>One   line\n of text,<br>then &lt;more&gt; &#65;&#x42;C.</p>"
H = H + "<!-- not shown --><table><tr><td>a</td><td>b</td></tr></table><p>caf&eacute; &#8364;</p></body></html>"
show("html", html_text(H))

R = "{\\rtf1\\ansi{\\fonttbl{\\f0 Arial;}}{\\colortbl;\\red0\\green0\\blue0;}{\\*\\generator Writer;}"
R = R + "\\f0\\fs24 Hello \\b bold\\b0  world.\\par Second\\tab line: \\'e9t\\'e9, \\u8364?euro, \\{braces\\}.\\par}"
show("rtf", rtf_text(R))

SH = "<sst><si><t>Name</t></si><si><t>Town</t></si><si><r><t>Ana</t></r><r><t> Bell</t></r></si></sst>"
S1 = "<worksheet><sheetData><row r=\"1\"><c r=\"A1\" t=\"s\"><v>0</v></c><c r=\"B1\" t=\"s\"><v>1</v></c></row>"
S1 = S1 + "<row r=\"2\"><c r=\"A2\" t=\"s\"><v>2</v></c><c r=\"C2\"><v>42</v></c></row>"
S1 = S1 + "<row r=\"3\"><c r=\"B3\" t=\"inlineStr\"><is><t>Sofia &amp; Varna</t></is></c><c r=\"C3\"/></row></sheetData></worksheet>"
S2 = "<worksheet><sheetData><row r=\"1\"><c r=\"A1\"><v>3.5</v></c></row></sheetData></worksheet>"
X = zip_write([["xl/sharedStrings.xml", text_bytes(SH)], ["xl/worksheets/sheet1.xml", text_bytes(S1)], ["xl/worksheets/sheet2.xml", text_bytes(S2)]])
show("xlsx", xlsx_text(X))

P1 = "<p:sld><p:txBody><a:p><a:r><a:t>The title</a:t></a:r></a:p><a:p><a:r><a:t>a point, </a:t></a:r><a:r><a:t>in two runs</a:t></a:r></a:p></p:txBody></p:sld>"
P2 = "<p:sld><a:p lvl=\"1\"><a:r><a:t>Second &gt; first</a:t></a:r></a:p><a:p/></p:sld>"
P = zip_write([["ppt/slides/slide1.xml", text_bytes(P1)], ["ppt/slides/slide2.xml", text_bytes(P2)]])
show("pptx", pptx_text(P))

C = "<container><rootfiles><rootfile full-path=\"OEBPS/book.opf\" media-type=\"application/oebps-package+xml\"/></rootfiles></container>"
O = "<package><manifest><item id=\"c2\" href=\"two.xhtml\"/><item id=\"c1\" href=\"text/one.xhtml\"/></manifest>"
O = O + "<spine><itemref idref=\"c1\"/><itemref idref=\"c2\"/></spine></package>"
E = zip_write([["META-INF/container.xml", text_bytes(C)], ["OEBPS/book.opf", text_bytes(O)],
               ["OEBPS/text/one.xhtml", text_bytes("<html><body><h2>Chapter 1</h2><p>It began.</p></body></html>")],
               ["OEBPS/two.xhtml", text_bytes("<html><body><h2>Chapter 2</h2><p>It ended.</p></body></html>")]])
show("epub", epub_text(E))

for bad in [[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18]]:
    try:
        gzip_unpack(bad)
    except ValueError as err:
        print("refused:", err)
try:
    pptx_text(X)
except ValueError as err:
    print("refused:", err)
try:
    epub_text(P)
except ValueError as err:
    print("refused:", err)

# v3.3.29: the letters of UTF-8 in the system's own (Windows-1251): "Здравей, свят – €5" and the rest
U = [208, 151, 208, 180, 209, 128, 208, 176, 208, 178, 208, 181, 208, 185, 44, 32, 209, 129, 208, 178, 209, 143, 209, 130, 32, 226, 128, 147, 32, 226, 130, 172, 53]
show("utf-8", utf8_text(U))
show("utf-8 with its mark, e-acute, a sign it has not", utf8_text([239, 187, 191, 99, 97, 102, 195, 169, 32, 226, 152, 131]))
show("not utf-8: as it is", utf8_text([200, 226, 224, 237]))
show("entities", html_text("<p>&#1041;&#1098;&#1083;&#1075;&#1072;&#1088;&#1080;&#1103; &#x2116;1</p>"))
show("rtf unicode", rtf_text("{" + chr(92) + "rtf1 " + chr(92) + "u1040?" + chr(92) + "u1041?}"))
show("rtf cyrillic", rtf_text("{" + chr(92) + "rtf1" + chr(92) + "ansi" + chr(92) + "ansicpg1251 " + chr(92) + "'c0" + chr(92) + "'e1}"))
D = zip_write([["word/document.xml", U[0:14] + text_bytes("<w:p/>")]])
show("docx in utf-8", office_text(D))
print("letters:", ord(cp_letter(1040)), ord(cp_letter(1105)), ord(cp_letter(8364)), cp_letter(9731))
