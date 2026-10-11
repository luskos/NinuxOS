# The fonts of NinuxOS

`Exo,JetBrains_Mono,Russo_One.zip` - the three font families v2.9.59 was made with (from the
owner, 10 October 2026; all three under the SIL Open Font License, the texts are in the zip).

- **Exo** is the shell's font.
- JetBrains Mono and Russo One: where they were used is not known any more.

In the system the letters are one object, `font` (4376 bytes: 256 letters of 8 by 16 dots, Latin
and Cyrillic) - `build/objects/font.asmo` still holds the letters as they were drawn from Exo.
The tool that drew them from a .ttf (`tools/make_font.py`) was lost and has to be written again
before the letters can be changed or Greek ones added (TODO.md).

## unifont/ (v3.0.98)

`unifont-16.0.02.hex.gz` - GNU Unifont 16.0.02, fetched on 11 October 2026 from
https://unifoundry.com/pub/unifont/unifont-16.0.02/font-builds/ (936544 bytes, SHA-256
b093c9d81275aafb5e1fc0e62624b0665b8165c8759609d1f23187c81288cdff). A text: a line a letter, its
number in Unicode, a colon, its dots as hex - 8 x 16 or 16 x 16. 57086 letters, those of Chinese and of
Devanagari among them. Free to carry with the system: SIL Open Font License 1.1, and GNU GPL 2+ with the
font embedding exception. For the languages that do not fit 256 letters; the system does not draw them yet.
