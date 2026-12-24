# Gotchas: expressions (query and logic rules)

Read before writing or changing an expression rule.

- `a!isUserMemberOfGroup` with a group **name** is false for everyone. Use a Group constant or a GROUP field value.
- `tostring({})` is `""`, not an empty list.
- `striphtml()` also decodes entities (`&amp;` → `&`, `&nbsp;` → char(160), not a space) and joins text across tags (`end.</p><p>Next` → `end.Next`). For search text, put a space before every `<` first and replace char(160) with a space.
- A list compared with `=` gives a list of booleans, not one boolean: in a test assertion compare `joinarray(test!output, ",") = "a,b"`.
- Values from `a!fromJson` are generic: check them by content, not `typeof`.
- `repeat()` returns a list: use `joinarray(repeat(n, "a"), "")` for a string. It stops at 50,000 repeats: for longer text repeat a longer piece (`repeat(30000, "aa")`).
- `lenb()` counts UTF-8 bytes, `len()` counts characters.
- An untyped null can't be compared (`null = 1` fails): default first with `a!defaultValue`.
- `append("text", list)` with a single text first argument JOINS the strings into one; build lists with `{"text", list}`.
- A nested list in `a!forEach(items: {{a, b}, {c, d}})` flattens to four items: wrap each group in `a!map(rows: {...})`.
- `reject(fn!isnull, x)` needs a list: a single value (e.g. a one-item rule input) fails to save with "Array is expected". Wrap it: `reject(fn!isnull, {x})`.
- `a!forEach(items: a!queryRecordType(...).data, ...)` with no rows returns the empty **record-typed** list, not the type of the expression, so a later `contains(list, 1)` fails with "invalid types". Guard it: `if(a!isNullOrEmpty(local!rows), tointeger({}), a!forEach(...))`.
- `max()` over Date and Time values read from a list of maps (`index(maps, "lastAt", {})`) returns a Decimal, so `wherecontains(max(...), times)` fails ("Invalid types ... Number (Decimal), Date and Time"). Sort in the query instead and take the first item.
- `todatasubset(listOfMaps, a!pagingInfo(sort: {a!sortInfo(field: "key", ...)}))` sorts a list of maps in memory (`sort()` is refused at save).
- `document(doc, property)` properties: `name` (without the extension), `extension`, `size` (bytes), `lastUserToModify` (the uploader for a fresh upload), `dateCreated`, `folderId`, `folderName`. There is no `author` property. `a!fileUploadField` validations see `fv!files.name` (with extension), `.extension` and `.size`.
- `length()` counts list items, not characters: use `len()` for text limits.

## More expression facts (one line each)
- Text `=` is case-insensitive; use `exact()` when case matters.
- `split()` refuses `""` as separator: characters are `mid(t, enumerate(len(t)) + 1, 1)`; reverse text with `joinarray(reverse(...), "")`.
- `a!match(value, equals:/whenTrue:, then:, default:)`: `equals` literal (text is case-sensitive), `whenTrue` boolean with `fv!value`; first match wins, so put compound `whenTrue` conditions first.
- Multi-type branching: `a!match(value: typeof(x), equals: typeof(1), then: ..., equals: typeof(""), then: ..., default: ...)`.
- Lists are 1-based and one-dimensional (`{2, 3}`); `x[0]` errors.
- `tointeger`, `todate`, `totext` convert; they do not validate. Casts can lose information (123.45 -> 123). Prefer `tointeger`/`todecimal`/`totext` to `cast()` for scalars (`cast` stays for record <-> map).
- Test `isnull()` before any type test. Never hardcode type ids (they differ per environment): `typeof(x) = typeof(type!...())`; record types: `typeof(ri!r) = typeof(recordType!{uuid}Name())`.
- Date maths: `a!addDateTime` / `a!subtractDateTime(startDateTime, years, months, days, ...)`; `today()` is the day in GMT. A datetime difference is an interval in days: ms = `round(todecimal(end - start) * 86400000, 0)`. Whole days between Date and Time values: unverified.
- Use either `a!isNullOrEmpty` or `a!isNotNullOrEmpty` in one condition, not both. `a!isNotNullOrEmpty` is false for null, empty text and empty list.
- `a!defaultValue(value, default)` returns the default for null or empty; use it for scalars. Lists: `if(a!isNullOrEmpty(x), tointeger({}), x)` (typed).
- Expect nulls in filters (`applyWhen`), dropdowns (`placeholder`), API/agent responses (0 may mean "not given"), and casts. On a nullable Boolean test `<> true()` (catches null and false), not `= false()`.
- Partial evaluation (`concat("Hi ", _)`) evaluates its fixed arguments when the partial is built. A function can be passed as an Any Type input and called indirectly (e.g. custom formatters).
- One assertion per test case (no `and()` in assertions); compare lists as joined text.
- Do not encode structure in text (`"id:1,name:x"`): use a map or record.
- `a!fromJson` raises an error (not null) on empty, wrapped or malformed JSON; cast to a record type it silently drops unmatched keys.
- Deprecated -> replacement: `queryrecord` -> `a!queryRecordType`; `a!facet*` -> `a!recordFilterList*`; `a!gridTextColumn`/`a!gridImageColumn`/`a!gridSelection` -> `a!gridColumn`/`a!gridField`; `dollar`/`euro`/... -> `a!currency`; `fromHtml` -> `stripHtml`; `isNativePhone`/`isNativeTablet` -> `a!isPageWidth`/`a!isNativeMobile`; `*LayoutColumns`, `a!dashboardLayout`, `a!buttonWidgetSubmit`, `linkTo*`, `caladddays`/`caladdhours` are deprecated. New code never introduces one; existing uses can stay until they are replaced.
- Keyword typos are handled inconsistently: components usually refuse at save ("Unrecognized Keyword"), but some functions and chart/section keywords are silently ignored, and a legacy keyword can be accepted and dropped. Never rely on an error to catch a typo: confirm keywords per the existence-check order and look at the rendered result.
- Keep large text out of process variables; do not bypass Write Records to write text directly to the database.
