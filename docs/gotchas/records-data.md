# Gotchas: record types, queries and data

Read before changing a record type, field, relationship, record events, seed data or a query.

## Record types
- A field's TYPE can't change on an existing table; deleting a record type does not drop its table, and a type recreated over it keeps old columns. Plan it with whoever looks after the database.
- A new Boolean field is nullable with no default: every existing row holds null, not false. Rules treat null as false (`a!defaultValue(x, false)`, or `x = true` checks).
- Store null for unknown values; never store placeholders such as "unknown" or "N/A".
- A TEXT `length` other than 255/4000 is created in the DB correctly, but the record type reports VARCHAR(255): trust the actual database column. A field's length can't be changed in place.
- A new column that RLS will test: add the field, **backfill existing rows**, and only then tighten the security rule. The other way round, rows without a value are hidden until the backfill has run.
- A new field on a record type whose rows processes rewrite: add it to the explicit-field query the writes start from and to any rule that builds the row fresh. A field missing from those rows is written back as null by every other save, wiping the new value.
- **Document record type.** Adding a DOCUMENT field to a record type made it a document management record type: Appian created the hidden folder "<Record Type> Documents" and `a!documentFolderForRecordType` accepted it, with no Designer step. Use the record type as `a!fileUploadField(target: ...)`: users then need only **Viewer** on the record type (a folder target needs Editor on the folder, which lets every user of the folder see every file). A file's security follows the record type's RLS once a row references it; until then only the uploader (and system admins) can see it, and Appian deletes unreferenced uploads on a schedule.

## Record events
- Record event configuration (comment event type, event lookup wiring) is done with `configureRecordEvents` and read back with `getRecordEventsConfig`; check the result in Designer (unverified for the comment event type).

## Queries
- `a!queryFilter` with `=` on text is case-sensitive, but a unique text column in the database is not: `ABC` passes a duplicate check beside `abc` and is then refused at the write. Compare lower-cased values for a duplicate check.
- `a!queryRecordType` returns only the primary key unless you list `fields`; `pagingInfo` is required.
- Extra-long text fields are not returned unless listed in `fields`.
- `fields` is a plain list of record field references (or `a!aggregationFields` for aggregates only); `a!querySelection` is for `a!query` only.
- Every `a!queryRecordType` has `a!pagingInfo` with an explicit `batchSize` (records allow 0-5,000; 500 is a sensible limit); never `-1`. `a!relatedRecordData` `limit` max 100 (250 in `a!queryRecordByIdentifier`).
- `a!queryRecordType` inherits default filters; `fetchTotalCount` defaults false (leave it off unless shown); `relatedRecordData` not with aggregation. Independent queries run in parallel: tune the slowest one.
- `a!queryFilter` operators: `=`, `<>`, `>`, `>=`, `<`, `<=`, `between`, `in`, `not in`, `is null`, `not null`, `starts with`, `not starts with`, `ends with`, `not ends with`, `includes`, `not includes`, `search`. A filter with a null value is ignored unless the operator is a null test (`"<>"` with null is ignored: use `is null`/`not null`). `a!queryLogicalExpression` `AND`/`OR`/`AND_ALL`.
- `a!measure` functions `COUNT`, `SUM`, `MIN`, `MAX`, `AVG`, `DISTINCT_COUNT`; `alias` names the result; `label` is ignored in queries. Record-type custom aggregation fields stay Designer-only.
- Give every record-data grid an explicit `a!recordData(fields: ...)` list (only the fields its columns read). Without it, a grid that is first evaluated during an interaction can ask for every field and fail: "A gridField component has an invalid record field reference". A stored-case render (`runAllInterfaceTestCases`) did not reproduce it. It can also block the save itself; adding `fields` fixes it.
- With `a!recordData(fields: ...)`, a column that reads a field not in `fields` renders empty: list every field the columns read.

## Data loads
- GROUP fields in a data-load CSV need numeric group ids (UUIDs become -2147483647). Get ids with `tointeger(a!groupsByName(groupName: "...")[1])`.
