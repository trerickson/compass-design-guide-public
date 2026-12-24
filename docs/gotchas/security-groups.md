# Gotchas: record security, groups and folders

Read before changing record-level security, group membership logic, folder security or role checks, and before testing permissions.

## Record-level security
- Configuring record events copies the base record type's security at configure time only; the generated event types need their own security set afterwards. Seen with `configureRecordEvents`: only the object role map was copied and none of the security rules, so all four generated record types were open to every viewer. Add a RELATED_RECORDS rule through the generated relationship back to the base record (`eventHistory` for the reply thread).
- A query that filters or sorts through a relationship to a record type the user cannot read returns nothing for that user, even when they can read the base rows. Keep user-facing filters on the base record's own fields. Test such queries as that user, not as an admin.

- Rule security is not a boundary: anyone who can use an interface or process can run the rules it calls. Access sits on record types (RLS), sites/pages and process models.
- Why security rules, not expressions: they are bulk-evaluated and support inheritance; expressions are evaluated per row. Record types an agent reads must use security rules (expression-secured types can't be queried by MCP/SQL data tools).
- Keep queries to 2 relationship hops and filters and sorts to 1.

## Groups
- `a!groupMembers` `batchSize` 0-10,000 (default 100).
- `a!groupMembers` returns a DataSubset: use `.data` (with pagingInfo).
- `a!groupMembers` fails with "Insufficient permission" when the viewer can't see the group: load member lists on demand so a missing grant doesn't break a whole page.
- Add Members to Group and Remove Group Members have no error outputs: a missing group-admin right pauses the process and alerts its error group.
- Remove Group Members' `UserType` is "member" (remove as member), not user/group.

## Folders
- Modify Folder Security (`internal3.foldersecurity`, ContentType "folder") replaces all roles and turns inheritance off: send the full role set.
