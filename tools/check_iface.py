#!/usr/bin/env python3
"""Summarize a saved runAllInterfaceTestCases (or runInterfaceTestCase) result without printing the render tree.

    python3 tools/check_iface.py <saved-result.json> [regex ...] [--defaults] [--failed] [--case TEXT]

Prints pass/fail per test case, errors, and per case either
  * the defaults: headings (H1-H6), banner titles (cards with a decorative bar, and a!messageBanner primaryText) and chart series (chart label, categories, series label = data), or
  * matches for the regex patterns given (group 1 if the pattern has a group, else the whole match);
    add --defaults to print both.
--failed shows failing cases only; --case keeps cases whose name contains TEXT (case-insensitive).
Never cat / jq the whole result file: render trees are 50-190k characters."""
import json, re, sys

MAX_MATCHES = 15
CLIP = 160


def load(path):
    text = open(path, encoding="utf-8").read()
    data = json.loads(text)
    # Unwrap MCP content envelopes: [{"type": "text", "text": "{...}"}] or {"content": [...]}
    if isinstance(data, dict) and "content" in data and "results" not in data:
        data = data["content"]
    if isinstance(data, list) and data and isinstance(data[0], dict) and "text" in data[0]:
        data = json.loads(data[0]["text"])
    if isinstance(data, dict) and "results" not in data and "success" in data:
        data = {"results": [data]}
    return data


def clip(s, n=CLIP):
    s = re.sub(r"\s+", " ", str(s)).strip()
    return s if len(s) <= n else s[: n - 1] + "…"


def enclosing_dict(o, i):
    """Index of the '{' that opens the dict containing position i."""
    depth = 0
    for j in range(i, -1, -1):
        c = o[j]
        if c == "}":
            depth += 1
        elif c == "{":
            if depth == 0:
                return j
            depth -= 1
    return 0


def closing(o, i, open_c="[", close_c="]"):
    depth = 0
    for j in range(i, len(o)):
        if o[j] == open_c:
            depth += 1
        elif o[j] == close_c:
            depth -= 1
            if depth == 0:
                return j
    return len(o)


LEAF = re.compile(r"values=\[([^\[\]{}]+)\]")
FIELD_END = r"(?=, [A-Za-z@]\w*=)"   # a value runs until the next ", key="


def headings(o):
    return [f"{m.group(2)} {clip(m.group(1), 80)}" for m in
            re.finditer(r"text=(.*?), size=[A-Z_]+, headingTag=(H\d)", o)]


def banners(o):
    out = []
    for m in re.finditer(r"decorativeBarPosition=(?!null)(\w+)", o):
        start = enclosing_dict(o, m.start())
        leaf = LEAF.search(o, start, m.start())
        if leaf:
            out.append(clip(leaf.group(1), 120))
    out += [clip(m.group(1), 120) for m in re.finditer(r"primaryText=(.*?)" + FIELD_END, o) if m.group(1) != "null"]
    return out


def charts(o):
    out = []
    for m in re.finditer(r"series=\[", o):
        end = closing(o, m.end() - 1)
        series = o[m.end(): end]
        head = o[max(0, m.start() - 3000): m.start()]
        lab = re.findall(r"\{@attributes=null, label=(.*?), (?:labelPosition|instructions)=", head)
        cats = re.search(r"categories=\[([^\]]*)\][^\[]*$", head)
        pairs = [f"{clip(s.group(1), 50)} = {s.group(2)}" for s in
                 re.finditer(r"\{label=(.*?), data=(\[[^\]]*\]|[^,}]*)", series)]
        line = f"chart {clip(lab[-1], 60) if lab else '?'}: " + " · ".join(pairs)
        if cats:
            line += f"  (categories: {clip(cats.group(1), 120)})"
        out.append(clip(line, 400))
    return out


def patterns(o, regexes):
    out = []
    for rx in regexes:
        hits = []
        for m in rx.finditer(o):
            hits.append(clip(m.group(1) if rx.groups else m.group(0)))
        uniq = list(dict.fromkeys(hits))
        shown = uniq[:MAX_MATCHES]
        more = f" (+{len(uniq) - len(shown)} more distinct)" if len(uniq) > len(shown) else ""
        out.append(f"/{rx.pattern}/ {len(hits)} match(es){more}")
        out += [f"  {h}" for h in shown]
    return out


def main(argv):
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 2
    path, rest = argv[0], argv[1:]
    want_defaults, failed_only, case_filter, regexes = False, False, None, []
    i = 0
    while i < len(rest):
        a = rest[i]
        if a == "--defaults":
            want_defaults = True
        elif a == "--failed":
            failed_only = True
        elif a == "--case":
            i += 1
            case_filter = rest[i].lower()
        else:
            regexes.append(re.compile(a))
        i += 1
    show_defaults = want_defaults or not regexes

    data = load(path)
    results = data.get("results") or []
    passed = sum(1 for r in results if r.get("success"))
    total = data.get("totalCount", len(results))
    print(f"{passed}/{total} passed" + (f", {data.get('failCount')} failed" if data.get("failCount") else ""))
    for r in results:
        name = r.get("name") or r.get("testCaseUuid")
        if failed_only and r.get("success"):
            continue
        if case_filter and case_filter not in str(name).lower():
            continue
        status = "PASS" if r.get("success") else "FAIL"
        print(f"\n{status}  {name}  ({r.get('durationMs', '?')} ms, output {len(r.get('output') or '')} chars)")
        if r.get("error"):
            print(f"  error: {clip(r['error'], 400)}")
        for e in r.get("testErrors") or []:
            print(f"  test error: {clip(json.dumps(e) if not isinstance(e, str) else e, 400)}")
        o = r.get("output") or ""
        if show_defaults:
            h = headings(o)
            if h:
                print("  headings: " + " · ".join(h))
            b = banners(o)
            if b:
                print("  bar cards (banners): " + " · ".join(b))
            for c in charts(o):
                print("  " + c)
        for line in patterns(o, regexes):
            print("  " + line)
    return 0 if passed == len(results) else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
