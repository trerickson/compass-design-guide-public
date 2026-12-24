#!/usr/bin/env python3
"""Check SAIL interface source files against the UX rules a script can test.

  python3 tools/check_ux.py <folder or .sail file> [...]

Reads only the files named; writes nothing; no network. Prints one line per finding and a RESULT line.
FAIL (exit 1) breaks a rule; WARN is worth a look. A deliberate exception needs a comment: put
`ux-deviation: <rule> <reason>` in a comment in the file and that rule is skipped there.

Rules:
  hex-color       no "#RRGGBB" literals; colors come from constants
  one-solid       at most one SOLID button per button layout, and never in secondaryButtons
  back-left       Back goes in secondaryButtons, before Cancel
  grid-actions    no recordActions on a grid; list actions go in the page header's actions slot
  fake-banner     (WARN) a card tinted with an alert background (*_BG) and an alert bar or icon is the AlertBanner's job only
  page-header     (WARN) a site page (headerContentLayout) uses the application's PageHeader component
"""
import os, re, sys


def strip(src):
    """Remove comments; keep strings (doubled quotes are SAIL's escape)."""
    out, i, n = [], 0, len(src)
    while i < n:
        if src.startswith('/*', i):
            j = src.find('*/', i + 2)
            i = n if j < 0 else j + 2
            out.append(' ')
        elif src[i] == '"':
            j = i + 1
            while j < n:
                if src[j] == '"':
                    if j + 1 < n and src[j + 1] == '"':
                        j += 2
                        continue
                    break
                j += 1
            out.append(src[i:j + 1])
            i = j + 1
        else:
            out.append(src[i])
            i += 1
    return ''.join(out)


def call_args(s, start):
    """s[start] is '('; return the text inside the matching ')'."""
    depth, i, n = 0, start, len(s)
    while i < n:
        c = s[i]
        if c == '"':
            j = i + 1
            while j < n and not (s[j] == '"' and not (j + 1 < n and s[j + 1] == '"')):
                j += 2 if s[j] == '"' else 1
            i = j + 1
            continue
        if c in '({':
            depth += 1
        elif c in ')}':
            depth -= 1
            if depth == 0:
                return s[start + 1:i]
        i += 1
    return s[start + 1:]


def calls(s, name):
    for m in re.finditer(r'\b' + re.escape(name) + r'\s*\(', s, re.I):
        yield call_args(s, m.end() - 1)


def keyword(args, key):
    """Value text of a top-level keyword argument, or None."""
    depth, i, n = 0, 0, len(args)
    while i < n:
        c = args[i]
        if c == '"':
            j = i + 1
            while j < n and not (args[j] == '"' and not (j + 1 < n and args[j + 1] == '"')):
                j += 2 if args[j] == '"' else 1
            i = j + 1
            continue
        if c in '({':
            depth += 1
        elif c in ')}':
            depth -= 1
        elif depth == 0 and re.match(r'\b' + key + r'\s*:', args[i:]) and (i == 0 or not (args[i - 1].isalnum() or args[i - 1] == '_')):
            v = args[i + args[i:].index(':') + 1:]
            d, k = 0, 0
            while k < len(v):
                ch = v[k]
                if ch == '"':
                    j = k + 1
                    while j < len(v) and not (v[j] == '"' and not (j + 1 < len(v) and v[j + 1] == '"')):
                        j += 2 if v[j] == '"' else 1
                    k = j + 1
                    continue
                if ch in '({':
                    d += 1
                elif ch in ')}':
                    if d == 0:
                        break
                    d -= 1
                elif ch == ',' and d == 0:
                    break
                k += 1
            return v[:k]
        i += 1
    return None


def buttons(text):
    """(label, style) for each a!buttonWidget in text, in order."""
    out = []
    for a in calls(text, 'a!buttonWidget'):
        lab = keyword(a, 'label') or ''
        sty = keyword(a, 'style') or ''
        out.append((lab.strip(), sty.strip().strip('"').upper(), keyword(a, 'showWhen') is not None))
    return out


def is_back(label):
    """A Back button: its label starts with Back or Previous ("Send back" is not one)."""
    return re.match(r'"\s*(back|previous)\b', label.strip(), re.I) is not None


def check_file(path):
    raw = open(path, encoding='utf-8').read()
    skip = set(re.findall(r'ux-deviation:\s*([a-z-]+)', raw))
    s = strip(raw)
    base = os.path.basename(path)
    found = []

    def add(level, rule, msg):
        if rule not in skip:
            found.append((level, rule, msg))

    for m in re.finditer(r'"#[0-9A-Fa-f]{6}"', s):
        add('FAIL', 'hex-color', '%s: use a color constant' % m.group(0))
    for bl in calls(s, 'a!buttonLayout'):
        prim, sec = keyword(bl, 'primaryButtons') or '', keyword(bl, 'secondaryButtons') or ''
        pb, sb = buttons(prim), buttons(sec)
        solid = [b for b in pb + sb if b[1] == 'SOLID']
        if len(solid) > 1:
            # buttons shown one at a time (showWhen, if) may be fine: a wizard's Next on one step, Submit on the last
            level = 'WARN' if all(b[2] for b in solid) or re.search(r'\b(if|a!match|choose)\s*\(', prim + sec, re.I) else 'FAIL'
            add(level, 'one-solid', '%d SOLID buttons in one button layout (%s)%s' % (
                len(solid), ', '.join(b[0] for b in solid), '; check that only one shows at a time' if level == 'WARN' else ''))
        if any(b[1] == 'SOLID' for b in sb):
            add('FAIL', 'one-solid', 'a SOLID button in secondaryButtons')
        if any(is_back(b[0]) for b in pb):
            add('FAIL', 'back-left', 'Back is in primaryButtons; it goes in secondaryButtons')
        labels = [b[0].lower() for b in sb]
        bi = [i for i, l in enumerate(labels) if is_back(l)]
        ci = [i for i, l in enumerate(labels) if 'cancel' in l]
        if bi and ci and bi[0] > ci[0]:
            add('FAIL', 'back-left', 'Back comes after Cancel in secondaryButtons')
    for g in calls(s, 'a!gridField'):
        if keyword(g, 'recordActions') is not None:
            add('FAIL', 'grid-actions', 'recordActions on a grid; put list actions in the page header')
    if not base.lower().endswith('alertbanner.sail'):
        for c in calls(s, 'a!cardLayout'):
            st = keyword(c, 'style') or ''
            looks_like_alert = keyword(c, 'decorativeBarPosition') is not None or re.search(
                r'"(info-circle|exclamation-circle|exclamation-triangle|check-circle|warning)"', c)
            if re.search(r'_(INFO|WARNING|ERROR|SUCCESS)_BG\b', st) and looks_like_alert:
                add('WARN', 'fake-banner', 'card built like an alert; use the AlertBanner component unless the card carries more than a message')
    if re.search(r'a!headerContentLayout\s*\(', s, re.I) and not re.search(r'rule![\w@]*_PageHeader\b', s):
        add('WARN', 'page-header', 'site page without the application PageHeader component')
    return found


def main(argv):
    if not argv:
        print(__doc__.strip())
        return 2
    files = []
    for p in argv:
        if os.path.isdir(p):
            for root, _, names in os.walk(p):
                files += [os.path.join(root, f) for f in sorted(names) if f.endswith('.sail')]
        elif p.endswith('.sail') and os.path.isfile(p):
            files.append(p)
        else:
            print('not a folder or .sail file: %s' % p)
            return 2
    fails = warns = 0
    for f in files:
        for level, rule, msg in check_file(f):
            print('%s %s [%s] %s' % (level, f, rule, msg))
            fails += level == 'FAIL'
            warns += level == 'WARN'
    print('RESULT: %s (%d file(s), %d fail, %d warn)' % ('FAIL' if fails else 'PASS', len(files), fails, warns))
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
