---
paths:
  - "**/interfaces/**"
---

# CDG UX Guide: Visual Foundation (Spacing, Color, Typography & Icons)

Supplements `docs/DESIGN_STANDARD.md` (binding tokens and patterns). Technical SAIL quirks live in `docs/gotchas/interfaces-ui.md`.

---

## 1. Margins, Padding & Visual Nesting
Apply the **Russian Nesting Doll Principle**: outer margins must always be strictly larger than inner margins so users distinguish macro-sections from grouped child fields without heavy borders. Show structure with whitespace and alignment before borders or boxes; no boxes inside boxes; no icon on every label.

| Layout Level | CDG SAIL Context | Spacing Strategy |
| :--- | :--- | :--- |
| **Macro / Outer** | Page bands (`a!headerContentLayout` with `PAGE_CANVAS` background), gaps between top-level sections | Largest spacing (`marginBelow: "STANDARD"` or `"MORE"`, 24px+ rhythm) |
| **Container / Mid** | White `a!cardLayout` surfaces (flat/no shadow by default; shadow only on focused forms/steps). Border and shadow are mutually exclusive; never both. Inside a card, group fields with sections, not more cards. Never nest cards to group fields or inside a linked card; a card list inside one outer container card is allowed (outer `padding: "NONE"`, inner `showBorder: false`). | `padding: "STANDARD"` (always set explicitly), `marginBelow: "STANDARD"` (16px rhythm) |
| **Micro / Inner** | Related inputs, icon + text pairs, metadata rows inside a card | Smallest spacing (`"LESS"` / `"EVEN_LESS"` for tight pairs; `spacing: "SPARSE"` on `a!sideBySideLayout` for icon + text) |

* **8px Proportional Rhythm:** Keep any explicit spacing, icon sizing, or custom layout offsets aligned to multiples of 8px (`8`, `16`, `24`, `32`).
* **Button / CTA Proportions:** Because text reads horizontally, CTAs need 2x–3x more horizontal padding than vertical padding. Keep primary buttons `size: "STANDARD"` (or `"LARGE"` for heroes) and use `width: "FILL"` on mobile/stacked lists, rather than cramped `width: "MINIMIZE"` buttons; keep button shape **SQUARED** per CDG site branding. (`width` takes MINIMIZE or FILL only; STANDARD is a `size`, WIDE is neither.)
* `a!horizontalLine` works as a light divider instead of extra cards or boxes.

---

## 2. Color Hierarchy & Accessibility
Color is a functional signal, not decoration. **Never hardcode HEX values**—use `cons!CDG_TXT_COLOR_*` tokens defined in `docs/DESIGN_STANDARD.md`.

* **CTA Dominance:** Allow only **one primary (`style: "SOLID"`, color `CDG_TXT_COLOR_PRIMARY`) button per area**; demote all other actions to `OUTLINE` or `LINK`. ("PRIMARY" is not a button style; the valid styles are SOLID, OUTLINE, GHOST, LINK.) Footers: exactly one SOLID. Wizard: Next and the final Submit are the only SOLID buttons.
* **Primary placement:** The primary action sits where the flow ends (form bottom-right, page header action slot); red only for destructive (permanent loss of saved data, never reversible actions); the most important item is the largest in its group.
* **Color budget:** At most two non-neutral colors per component (grid, card); `PRIMARY`/accent only on clickable things, never on static text; normal states in neutral grey so exceptions stand out. SUCCESS only for gain/success, ERROR only for risk/failure. The same status always uses the same color everywhere. Charts: at most 5 series colors, at most 2 non-neutral (12 is the platform limit).
* **Never Rely on Color Alone:** Every status, priority, or alert must pair color with an icon or explicit text label (e.g., `rule!CDG_StatusTag`, `a!messageBanner`) for WCAG 2.1 AA compliance. Size and weight aren't announced either. Never color a card to show status; keep it white and use `rule!CDG_StatusTag` or colored text plus words.
* **Contrast on every state:** Check contrast also on hover/selected states (dropdown hover, highlighted grid row); automated checks need a manual keyboard and screen-reader pass for full WCAG.
* **Forbidden Text Colors:** Never use `CDG_TXT_COLOR_ACCENT_COOL` (`#00BDE3`) or `#ADADAD` / `BASE_LIGHT` (`#DFE1E2`) for readable text (contrast fails 4.5:1). Restrict them to decorative bars, borders, and disabled/upcoming markers. Never `"WARN"` as rich text color: use `cons!CDG_TXT_COLOR_ACCENT_WARM`.

---

## 3. Typography, Scannability & Capitalization
Enterprise users scan rather than read. Limit every screen to **3–4 distinct text sizes**. Headings are real heading components (`a!headingField`, a layout's `labelHeadingTag`), never bold rich text.

| Level | SAIL Implementation | Capitalization |
| :--- | :--- | :--- |
| **Page Title (H1)** | One H1 per page: `LARGE`, `STRONG`, `CDG_TXT_COLOR_PRIMARY_DARKER` (via `rule!CDG_PageHeader`) | **Title Case** |
| **Section Heading (H2)** | `MEDIUM`, `STRONG` (`a!headingField`, section/grid/chart headings) | **Title Case** |
| **Card Title (H3)** | `STANDARD`, `STRONG` | **Title Case** |
| **Body / Data Value** | `STANDARD`, `CDG_TXT_COLOR_INK` | Sentence case |
| **Labels / Metadata** | `SMALL`, `CDG_TXT_COLOR_BASE_DARK` | Sentence case |

* **Line Length:** Constrain prose and descriptions to ~50–75 characters per line using `a!columnsLayout` rather than stretching text across a full desktop monitor.
* **Label-to-Value Contrast:** In read-only summaries, visually subordinate field labels (`BASE_DARK`, `SMALL`) so values (`INK`, `STANDARD`/`STRONG`) stand out; give label-value pairs enough width that labels don't wrap. Metric tiles only: value LARGE STRONG.
* **Titles and terms:** Titles are specific (the record's name on its view), never generic ("Details", "Page 1"), and short enough not to truncate. One term per concept (never alternate "Client"/"Customer"); consistent punctuation; italics (EMPHASIS) on single keywords only.

---

## 4. Iconography & Micro-Visuals
* **Pair with Labels:** Always pair `a!richTextIcon` with a visible label unless universally understood (search, close, edit, delete); use conventional icons (trash = delete, pencil = edit).
* **Screen-Reader Hygiene:** Give standalone interactive icons descriptive `altText` / `caption`; leave `altText` blank on purely decorative icons sitting next to text so screen readers don't announce them twice. Icon-only buttons have `accessibilityText`.
* **Buttons vs links:** Buttons act (submit, save, change state); links navigate; labels are outcome verbs, never "OK"/"Click here". Exception: a link or card with `a!startProcessLink` opens a form and counts as navigation.
* **Component Discipline:**
  * Statuses, priorities, tiers → `rule!CDG_StatusTag` (`a!tagField`). Never use tags as navigation buttons.
  * Hero/KPI callouts → `a!stampField` sparingly (never on every row of a grid). A stamp whose meaning is in its icon needs `accessibilityText`; never `tooltip`/`helpTooltip` on a stamp.
  * Inline icons → match icon size to adjacent text (`"STANDARD"` icon next to `"STANDARD"` text).
