---
paths:
  - "**/interfaces/**"
---

# CDG UX Guide: Navigation, Edge States & Responsive Layouts

Supplements `docs/DESIGN_STANDARD.md` and `docs/gotchas/interfaces-ui.md`.

---

## 1. Navigation & Wayfinding
* **Shallow Site Architecture:** Cap top-level Site pages at **5–7 concise 1–2 word nouns** (e.g., `Projects`, `Dashboard`, `Reports`). Use page groups rather than more top-level tabs.
* **Consistent Page Headers:** Use `rule!CDG_PageHeader` (white flush band, H1 `PRIMARY_DARKER`, at most one primary action, back link when drilled in) on all standard views. Drill-downs always have a back link or breadcrumb.
* **Multi-Step Progress:** Use `rule!CDG_StepIndicator` for life cycle stages and multi-step forms so users always see completed, active, and remaining steps. Active tab and current step are visibly distinct.
* **Button Polarity:** In `a!buttonLayout`, place primary forward/confirm actions on the right (`primaryButtons`) and cancel/back actions on the left (`secondaryButtons`). Always include Cancel. Back and Cancel go in `secondaryButtons`, Back first. Footer recipe: primary right, Cancel/Back left, title verb = button verb; solid count per section 1 of `visual-foundation.md`.
* **Button containers:** `a!buttonLayout` only for form/dialog/wizard footers; `a!buttonArrayLayout` for inline toolbars (grid, card header, filter bar). Don't swap them. The footer holds whole-form submit/exit only; sub-component actions go inline.
* **Action placement:** Place an action where its scope is obvious: list and record actions in `CDG_PageHeader`'s `actions` slot (never a grid toolbar or a card); row actions on the row; bulk actions above the grid; don't offer Submit before its prerequisites.

---

## 2. Empty, Loading & Error States
Never render a blank white box, raw expression error, or silent click.

* **Actionable Empty States:** Whenever a query returns `a!isNullOrEmpty()` on a grid, list, or card feed, render a structured empty state with:
  1. A muted icon (`CDG_TXT_COLOR_BASE_DARK`, `"LARGE"`).
  2. One sentence in sentence case explaining why it's empty (e.g., `"No open projects match your current filters."`).
  3. A clear next action (e.g., `"Clear filters"` or `"Create a project"`). When there is no meaningful next action (e.g. "No tasks assigned to you"), the icon + sentence is enough.
* **Empty Field Values:** Display `"N/A"` (never blank or raw `null`) for missing scalar values in read-only views. The same placeholder everywhere, in `BASE_DARK`; never "null" or "[]".
* **System & Permission Alerts:** Always use `a!messageBanner` (`backgroundColor` `INFO`, `WARN`, `ERROR`, `SUCCESS` or hex). Set `announceBehavior: "DISPLAY_AND_ANNOUNCE"` on any message that appears after a user action so screen readers announce it. Never fake a banner with a tinted card; `CDG_AlertBanner` is the one approved tinted card. Write plain-language copy with a recovery step. (If hex is dropped on first render, use the keyword color.)
* **Destructive Action Guards:** Every destructive trigger (`Delete`, `Deactivate`, `Remove`, `Reject`) must include `confirmHeader` and `confirmMessage` stating the exact consequence. Red styling only for permanent loss (e.g. Delete); reversible ones (Deactivate, Reject) keep OUTLINE/SECONDARY. Style for the red case: GHOST + red.

---

## 3. Responsive Design & Viewport Adaptation
* **Column Widths:** Use `"AUTO"` or relative widths (`"1X"`-`"10X"`) for content columns; fixed widths (`"NARROW"`, `"MEDIUM"`, `"WIDE"`) only for sidebars and key regions (e.g. MEDIUM side + AUTO content) so wide monitors don't sprawl; never all fixed.
* **Explicit `stackWhen`:** Always set `stackWhen` on multi-column layouts. Valid values: `"PHONE"`, `"TABLET_PORTRAIT"`, `"TABLET_LANDSCAPE"`, `"DESKTOP_NARROW"`, `"DESKTOP"`, `"DESKTOP_WIDE"`, `"NEVER"`.
  * Standard 2–3 column layouts: `stackWhen: {"PHONE", "TABLET_PORTRAIT"}`.
  * Dense layouts with grids/charts: include `"TABLET_LANDSCAPE"` (and `"DESKTOP_NARROW"` if needed).
* **Left-to-Right Stacking Priority:** Columns stack left-to-right, top-to-bottom on narrow screens. Place the primary summary, search bar, or main form in the leftmost column.
* **Viewport Pruning (`a!isPageWidth`):** Hide non-essential secondary grid columns or sidebars on narrow viewports (`showWhen: a!isPageWidth({"DESKTOP", "DESKTOP_WIDE"})`; it takes a list and measures the content area), and keep mobile action targets `width: "FILL"` or `size: "STANDARD"` with `marginBelow: "STANDARD"`.
