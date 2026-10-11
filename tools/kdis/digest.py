import re, glob, os, sys
UN = re.compile(r'^(fn_[0-9a-f]+|[a-z0-9]+_[0-9a-f]{5})$')
files = [r'kernel\Kernel.kasm'] + sorted(glob.glob(r'kernel\suits\*.kasm'))
funcs = {}      # name -> (file, body lines)
order = []
for f in files:
    L = open(f, encoding='utf-8').read().split('\n')
    cur = None
    for l in L:
        m = re.fullmatch(r'([A-Za-z]\w*):', l)
        if m and not re.match(r'(L|d|p|v)_[0-9a-f]+$', m.group(1)):
            cur = m.group(1); funcs[cur] = (os.path.basename(f)[0], []); order.append(cur)
        elif cur and l.strip() and not l.strip().startswith(';'):
            funcs[cur][1].append(l.strip())
callers = {}
for n, (f, b) in funcs.items():
    for t in b:
        m = re.match(r'(call|jmp near|jmp short|jmp) (\w+)$', t)
        if m and m.group(2) in funcs and m.group(2) != n:
            callers.setdefault(m.group(2), [])
            if n not in callers[m.group(2)]:
                callers[m.group(2)].append(n)
out = []
for n in order:
    if not UN.match(n):
        continue
    f, b = funcs[n]
    code = [t for t in b if not t.endswith(':') and not t.startswith(('db ', 'dq ', 'dd ', 'dw ', 'times ', 'align'))]
    calls, unk = [], 0
    for t in code:
        m = re.match(r'(call|jmp near|jmp) (\w+)$', t)
        if m and m.group(2) in funcs:
            if UN.match(m.group(2)):
                unk += 1
            elif m.group(2) not in calls:
                calls.append(m.group(2))
    data = []
    for t in code:
        for d in re.findall(r'\[rel ([a-z]\w*)', t):
            if not re.match(r'(d|p|v|L)_[0-9a-f]+$', d) and not d.startswith(('core_start', 'suit_start', 'ext_start')) and d not in data:
                data.append(d)
    ports = sorted(set(re.findall(r'mov dx,(0x[0-9a-f]+)', ' '.join(code))))
    who = [c for c in callers.get(n, []) if not UN.match(c)]
    out.append('%s%s %d|c:%s%s|d:%s|p:%s|by:%s%s' % (f, n, len(code), ','.join(calls[:6]), '+%d' % unk if unk else '', ','.join(data[:5]),
                                                 ','.join(ports[:4]), ','.join(who[:3]), '+%d' % (len(callers.get(n, [])) - len(who)) if len(callers.get(n, [])) > len(who) else ''))
a, b = int(sys.argv[1]), int(sys.argv[2])
print(len(out))
print('\n'.join(x[:175] for x in out[a:b]))
