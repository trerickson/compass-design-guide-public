#!/usr/bin/env python3
"""Look up the id of an object by name, so no id is ever typed or guessed.

    python3 tools/registry.py <name>       exact name first (case-sensitive, then not), otherwise every partial match
    python3 tools/registry.py <id>         reverse lookup: which object has this id
    python3 tools/registry.py --list       the applications in each file and how many objects each has

Searches docs/OBJECT_REGISTRY.md. No Appian call: any markdown table with the
columns Kind, Name and Id under a "## <Application>" heading. Exit code 1 when nothing matches. Python 3.8+, standard library only."""
import os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REGISTRY = os.path.join(ROOT, 'docs', 'OBJECT_REGISTRY.md')
LIMIT = 25


def cells(line):
    parts = [c.strip() for c in line.strip().strip('|').split('|')]
    return [c.strip('`').strip() for c in parts]


def load(path=REGISTRY):
    """Return a list of dicts (application, kind, name, id, note) from every table with Name and Id columns."""
    rows, app, cols = [], '', None
    with open(path, encoding='utf-8') as f:
        for raw in f.read().splitlines():
            line = raw.strip()
            m = re.match(r'^##\s+(.*)$', line)
            if m:
                app, cols = m.group(1).strip(), None
                continue
            if not line.startswith('|'):
                if line:          # prose ends a table; a blank line does not (rows may be added after one)
                    cols = None
                continue
            c = cells(line)
            low = [x.lower() for x in c]
            if 'name' in low and 'id' in low:
                cols = dict((k, low.index(k)) for k in ('kind', 'name', 'id', 'note') if k in low)
                continue
            if cols is None or all(re.fullmatch(r':?-{2,}:?', x) or x == '' for x in c):
                continue
            def col(k):
                i = cols.get(k)
                return c[i] if i is not None and i < len(c) else ''
            if col('name') and col('id'):
                rows.append({'application': app, 'kind': col('kind'), 'name': col('name'), 'id': col('id'), 'note': col('note')})
    return rows


def find(rows, q):
    exact = [r for r in rows if r['name'] == q]
    if not exact:
        exact = [r for r in rows if r['name'].lower() == q.lower()]
    if exact:
        return exact, 'exact'
    byid = [r for r in rows if r['id'] == q]
    if byid:
        return byid, 'id'
    ql = q.lower()
    return [r for r in rows if ql in r['name'].lower() or ql in r['kind'].lower()], 'partial'


def show(r):
    return '%s | %s | %s | %s' % (r['name'], r['kind'] or '-', r['id'], r['application'] or '-')


def main(argv):
    if len(argv) < 2 or argv[1] in ('-h', '--help'):
        print(__doc__)
        return 0
    files = [(n, p) for n, p in (('registry', REGISTRY),) if os.path.exists(p)]
    if not files:
        print('no registry at docs/OBJECT_REGISTRY.md')
        return 1
    loaded = [(n, load(p)) for n, p in files]
    if argv[1] == '--list':
        shown = False
        for n, rows in loaded:
            apps = {}
            for r in rows:
                apps[r['application']] = apps.get(r['application'], 0) + 1
            for a in sorted(apps):
                print('%s, %s: %d object(s)' % (n, a or '(no heading)', apps[a]))
                shown = True
        if not shown:
            print('the registry has no objects yet')
        return 0
    q = ' '.join(argv[1:]).strip()
    for n, rows in loaded:
        hits, how = find(rows, q)
        if hits:
            print('%s match, %d result(s), from the %s  [name | kind | id | application]' % (how, len(hits), n))
            for r in hits[:LIMIT]:
                print(show(r))
            if len(hits) > LIMIT:
                print('... %d more: use a longer name' % (len(hits) - LIMIT))
            return 0
    print('not in the registry or the inventory: %r. Read it from the environment (the list or get tool), then record it in docs/OBJECT_REGISTRY.md. Never type an id from memory.' % q)
    return 1


if __name__ == '__main__':
    sys.exit(main(sys.argv))
