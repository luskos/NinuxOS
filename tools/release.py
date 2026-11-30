# release.py NOTES.py [--sealed] - one release written into the papers, built, proved, committed, tagged, pushed.
# NOTES.py sets: NEW, TODO (the entry, without its "- [ ] **vX**" head), CHANGE, TRY (or ''), COMMIT,
# and may set PATCHES = [(file, [(old, new), ...]), ...] for more places. Run from NinuxOS_v3.
# Nothing is committed unless the build ended well, NASM gave the same bytes and the image says the new version.
# v3.2.35 (the owner, 30 November 2026: plain uploads to GitHub again): the commit and its tag are pushed to
# origin as they are; the chat is no longer zipped into docs/chat. --sealed also makes and pushes the locked
# archive of tools/pack_git.py to the branch `sealed`, as before. (README in NOTES.py is no longer needed.)
import os
import re
import subprocess
import sys
from datetime import date

n = {}
exec(open(sys.argv[1], encoding='utf-8').read(), n)
NEW = n['NEW']
OLD = open('VERSION').read().strip()
assert OLD != NEW, 'this version is recorded already'


def patch(p, pairs):
    s = open(p, encoding='utf-8').read()
    for old, new in pairs:
        assert s.count(old) == 1, (p, old[:70], s.count(old))
        s = s.replace(old, new)
    open(p, 'w', encoding='utf-8', newline='\n').write(s)


todo = open('TODO.md', encoding='utf-8').read()
head = re.search(r'^- \[.\] \*\*v%s\*\*' % re.escape(OLD), todo, re.M).group()
tried = re.search(r'^      (\d+)\. ', todo[todo.index('the start must say v%s):' % OLD):], re.M)
pairs = [('project v%s (everything' % OLD, 'project v%s (everything' % NEW),
         (head, '- [ ] **v%s** %s\n%s' % (NEW, n['TODO'].strip(), head)),
         ('the start must say v%s):' % OLD, 'the start must say v%s):' % NEW)]
if n.get('TRY'):
    first = '      %s. ' % tried.group(1)
    at = todo.index(first, todo.index('the start must say v%s):' % OLD))
    line = todo[at:todo.index('\n', at)]
    pairs.append((line, '      %d. %s\n%s' % (int(tried.group(1)) + 1, n['TRY'].strip(), line)))
patch('TODO.md', pairs)
for f, more in n.get('PATCHES', []):
    patch(f, more)
patch('CHANGELOG.md', [('- **v%s** (' % OLD, '- **v%s** (%s)\n  - %s\n- **v%s** (' % (NEW, date.today().strftime('%d %B %Y').lstrip('0'), n['CHANGE'].strip(), OLD))])
open('VERSION', 'w', newline='\n').write(NEW + '\n')
patch('docs/OPISANIE.md', [('Описание на системата към v' + OLD, 'Описание на системата към v' + NEW)])
patch('docs/NinuxOS_Architecture.tex', [('as of v%s.' % OLD, 'as of v%s.' % NEW), ('project version ' + OLD, 'project version ' + NEW)])
open('build/work/commit_msg.txt', 'w', encoding='utf-8', newline='\n').write(
    'v%s: %s\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n' % (NEW, n['COMMIT'].strip()))
print('recorded', NEW)


def run(cmd, log=None):
    r = subprocess.run(cmd, capture_output=True, text=True, encoding='utf-8', errors='replace')
    if log:
        open(log, 'w', encoding='utf-8').write(r.stdout + r.stderr)
    return r


run([sys.executable, 'tools/texts.py'])
b = run([sys.executable, 'tools/build_disk.py'], 'build/work/build.log')
img = open('disk.img', 'rb').read()[:600 * 512]
says = sorted(set(m.group().decode() for m in re.finditer(rb'NinuxOS v3\.\d\.\d\d', img)))
a = run([sys.executable, '-u', 'test/asm/run_asm.py'], 'build/work/asm.log')
proof = (a.stdout.strip().split('\n') or [''])[-1][:76]
print('build exit %d; image says %s; asm exit %d: %s' % (b.returncode, says, a.returncode, proof))
if b.returncode or a.returncode or says != ['NinuxOS v' + NEW]:
    sys.exit('NOT COMMITTED')
for cmd in (['git', 'add', '-A'], ['git', 'commit', '-q', '-F', 'build/work/commit_msg.txt'], ['git', 'tag', 'v' + NEW]):
    r = run(cmd)
    if r.returncode:
        sys.exit('git stopped: ' + r.stdout + r.stderr)
for cmd in (['git', 'push', '-q', 'origin', 'HEAD'], ['git', 'push', '-q', 'origin', 'v' + NEW]):
    r = run(cmd)
    if r.returncode:
        sys.exit('committed and tagged v%s, but the push stopped (run `git push origin HEAD --tags` again): %s'
                 % (NEW, (r.stdout + r.stderr).strip()[-300:]))
print('pushed v%s to GitHub' % NEW)
if '--sealed' in sys.argv:
    p = run([sys.executable, 'tools/pack_git.py', '--push'])
    print((p.stdout + p.stderr).strip().split('\n')[-1][:100])
