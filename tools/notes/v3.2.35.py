# The notes of v3.2.35, for tools/release.py:  python tools/release.py tools/notes/v3.2.35.py
NEW = '3.2.35'
TODO = '''**Back on GitHub; the facets and the API written down (30 November 2026).** The project goes to GitHub plainly
again (the owner: the old "archive only" was paranoia): `main` and every version tag, history cleaned of the chat zips and
the 121 MB QEMU log. tools/release.py pushes the commit and its tag itself (`--sealed` for the locked archive as before);
docs/MODULES.md - every facet of the system, its files, its contract, its own test, how self-standing it is, and the
order of work, one facet at a time; docs/API.md - the 44 places of the system's table, the numbers of +0x118 and +0x110,
what the Sentinel guards, the rules of the contract and what is still open; apps/Apitest.asmo (`apitest`) - every safe
system function called once. T125 work-in-progress kept: the dual boot in tools/carry.py and `fastboot flash` (not tried).'''
CHANGE = 'The project on GitHub again (plain pushes from release.py); docs/MODULES.md (the facets) and docs/API.md (the system API) written; apitest calls every safe system function once.'
TRY = '''*apitest (v3.2.35)*: open Apitest from the desk (or type `apitest` in the shell). Each line says a function, what it
gave and ok / FAIL; the last line counts them. Photograph the window, or send the serial log's `apitest:` lines (QEMU).
Every FAIL is a place of docs/API.md that does not do what it says.'''
COMMIT = 'back on GitHub: release.py pushes plainly; docs/MODULES.md (the facets), docs/API.md (the system API, A1); apps/Apitest.asmo (every safe system function once)'
