---
paths:
  - "**/interfaces/**"
  - "**/expression-rules/**"
---

# Local-variable discipline

Why: fewer locals keep the data's source visible; a wall of one-field locals hides the two or three that matter. Use `a!localVariables` only when at least one local is justified.

- Index rule inputs, maps and records at the point of use; no `local!` that only reads one field already in scope. A plain `index(...)` or a cast around one index (`tointeger`, `todate`, `togroup`) is not a transformation: inline it. Prefer `ri!item.statusId` over `index(ri!item, "statusId", null)` for static keys on typed inputs.
- A `local!` is justified only when (a) the same computed expression is read in 2+ places, (b) it is genuinely complex and named for the reader, or (c) it is a query, group lookup or rule call bound once so it runs once.
- One `a!localVariables` at the top, locals in dependency order; nest only for genuinely narrower scope (inside an `a!forEach` iteration, or one branch's state). No duplicate local names across nested scopes.
- `now()` and `today()` are constant within one evaluation: call them inline.
- Interfaces bind `local!user: loggedInUser()` once and reuse it; rules take the user as an input; unattended process nodes pass `pp!initiator`.
- Inside `a!forEach`, aliasing `fv!item` to a named local is allowed for clarity. Keep `a!forEach` to 500 items or fewer (page or filter first) and nest it at most 2 deep; no query inside it.
- Change detection: `local!baseline: a!refreshVariable(value: local!record, refreshOnReferencedVarChange: false)` and compare `local!record <> local!baseline` (structural compare); no per-field dirty flags.
- A called rule cannot read the caller's locals: pass them as rule inputs.
- Locals hold data, not components (see `docs/gotchas/interfaces-ui.md`, "Components in local variables"); no save or smart-service logic in locals.
- Remove unused locals and inputs: an unused query local still runs.
