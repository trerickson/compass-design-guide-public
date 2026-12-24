---
paths:
  - "**/interfaces/**"
---

# CDG UX Guide: Forms, Inputs, Validation & Data Grids

Supplements `docs/DESIGN_STANDARD.md`. Technical SAIL quirks (e.g., `a!radioButtonField` lacking `choiceDescriptions`, dropdown null `placeholder`, single-component grid values) live in `docs/gotchas/interfaces-ui.md`.

---

## 1. Forms & Input Design
* **Single-Column Default:** Use a single vertical column for data entry so eye-tracking flows top-to-bottom without skipped fields. Only place tightly paired micro-fields side-by-side (`a!sideBySideLayout`); side-by-side never stacks by default, so rows of text inputs set `stackWhen: {"PHONE", "TABLET_PORTRAIT"}`. Constrain field width to the expected value length.
* **Top-Aligned Labels:** Default all editable inputs to `labelPosition: "ABOVE"`. Reserve `"ADJACENT"` for compact read-only summaries. Labels use business language, not column names; units/format in `instructions`; no trailing colon.
* **Never Use Placeholders as Labels:** Placeholders disappear on input and break accessibility. Use `instructions` for persistent guidance and `placeholder` only for format examples (or null-selectable dropdowns). A placeholder doesn't show on a read-only field, so it can't be an empty-state message. Tooltips (500 chars) only supplement and never hold information needed to finish the task.
* **Progressive Disclosure:** Use `showWhen` to hide conditional inputs until triggered; revealed content appears right after its trigger (also DOM/tab order); don't hide essential content in expanders. Disable a field that is relevant but locked (prerequisite or role); hide one that doesn't apply to this path. Break forms with more than 7 fields into logical `a!sectionLayout` groups. Use a multi-step flow (`rule!CDG_StepIndicator` or a wizard) only when steps depend on each other, never for forms of 10 fields or fewer; tabs when parts can be done in any order; stacked sections when a reviewer must see everything at once.
* **Flow:** Tab order follows visual order; default and pre-fill what the system knows; never re-ask for data already given. Size a dialog to its content (small confirm, wide for forms/grids); primary action visible without scrolling.
* **Match Control to Option Count:**
  * 2–4 static choices → `a!radioButtonField` (put guidance in the choice label). Preselect only when a safe default exists; required decisions (priority, category, type) start empty with a validation.
  * 5–15 choices → `a!dropdownField`.
  * 15+ choices → searchable `a!dropdownField` (`searchDisplay: "ON"`), or a typed picker (`a!pickerFieldRecords`/`Users`/`Groups`/`Documents`) when the set is large, dynamic or searched by name; a browser component when selection means navigating a hierarchy.
* **Filters:** Default filters to the common case (e.g. my open items); keep filter state visible; bookmarkable filter URLs only through declared page parameters (see `docs/gotchas/interfaces-ui.md`), validated on the page.

---

## 2. Validation & Submission UX
* **Actionable Error Copy:** Never write `"Invalid input"`. State *what* failed and *how* to fix it (e.g., `"A reason is required before pausing a project."`). Error text names the field; set format/range in `instructions`; show success feedback after every submit.
* **Validate Without Nagging:** Pair field-level `validations` with button `validationGroup` so users aren't hit with red errors mid-entry. Cross-field rules go in the form's `validations` (`a!validationMessage(..., validateAfter: "REFRESH")`), not on one field; separate `validationGroup` per action (Save draft vs Submit).
* **Form-Level Error Summary:** For multi-field or server-side blocks, display `a!messageBanner(backgroundColor: "ERROR", announceBehavior: "DISPLAY_AND_ANNOUNCE", ...)` at the top of the form.
* **Interfaces Never Write:** Forms only populate rule inputs and validate; buttons invoke processes via `a!startProcess` or record actions.

---

## 3. Data Tables & Grids (`a!gridField`)
* **Collections vs metadata:** records go in a record-backed grid (rows link to the record); one item's metadata is rich text, never a one-row grid.
* **Column Cap:** Limit default visible columns to **5–7 high-value fields**. Push secondary attributes to the Record Summary View rather than forcing horizontal scrolling. Headers carry shared context (no "Department: Sales" in cells); to stay within 5–7 columns, combine related fields in one rich-text column of 2–3 lines. Set column widths to content; contain unavoidable wrapping to free-text columns.
* **Strict Column Alignment:**

| Data Type | `align` | Rule |
| :--- | :--- | :--- |
| Text, titles, statuses, dates, IDs | `"START"` | Natural left-to-right scanning; consistent date formatting (dates are read as labels in queues) |
| Numbers, counts, currency, percentages | `"END"` | Aligns place values for rapid comparison |
| Icon-only columns (not row actions) | `"CENTER"` | Header matches cells |
| Row action links / menus | `"END"` | Anchors actions cleanly at row end |

* **Styling & Density:** Use one table style everywhere (bordered or borderless, **no zebra striping**). Use `spacing: "STANDARD"` by default, `"DENSE"` only for high-volume operational queues (for example a work queue), and `pageSize` between **10–20 rows** for queues (5–10 for grids on dashboards with other components); no fixed grid height with paging.
* **Accessibility & Links:** Set `rowHeader: 1` on the primary identifying column and make it a clickable record link: `a!linkField(links: a!recordLink(...))`. The first text column (name/title, never a numeric id) is the row link; Actions columns hold secondary actions only. Icon-only columns still need a header `label`. Every input in an editable grid row has a real `label` with `labelPosition: "COLLAPSED"`.
* **Single-Component Cell Rule:** Every `a!gridColumn` `value` must return **one** component (never a list like `{tag, richText}`). Combine details into one `a!richTextDisplayField` or one `rule!CDG_StatusTag`.
