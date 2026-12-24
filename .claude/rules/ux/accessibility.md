---
paths:
  - "**/interfaces/**"
  - "**/expression-rules/**"
---

# CDG UX Guide: SAIL-level accessibility

Supplements `docs/DESIGN_STANDARD.md` and aims at WCAG 2.1 AA.

## Scope and limits
- Run these checks on every interface: audit the interface's SAIL, rendering each state with its saved test cases or `testInterface` (ad hoc); report Rule ID / component path / issue / fix.
- SAIL-level checks cover at most about half of what an accessibility audit covers; every SAIL-only report says so. They miss contrast, target size, keyboard order, focus, zoom/reflow; placeholder-only info, re-entered info, drag-drop alternatives, selection contrast, color-only meaning and images of text need human review.
- Automated checks never replace keyboard and screen-reader testing by a person. Classify findings DEVELOPER (fix in SAIL) / PLATFORM (Appian chrome: informational) / INVESTIGATE.

## Inputs
- INPUT-LABEL: every input has a `label`; a COLLAPSED label still has text (INPUT-LABEL-MATCH). Duplicate labels on one page get `accessibilityText` or sit in a labeled section (INPUT-DUPLICATES).
- REQUIRED-PARAM: use `required: true`; if any input is required show "Required fields are marked with an asterisk (*)" before the first input.
- VALIDATION-OOTB / VALIDATION-INCLUDES-NAME: error text names the input ("<Label> requires a value."), also when built dynamically (list it under manual review then).
- INPUT-INSTRUCTIONS: guidance goes in `instructions`, not only in tooltips.
- Set `inputPurpose` on personal-data text fields, except on shared/public devices or `masked: true()` (confirm per the existence-check order in `.claude/rules/sail/sail-syntax-and-blocklist.md`).
- No null `choiceLabels`; a component `label` when more than one option; `a!toggleField` `choiceLabel`.
- When information precedes the inputs (forms and dialogs) set `focusOnFirstInput: false()`; carry re-entered data forward.
- Build with `a!dateTimeField` when it fits; an accessibility audit reports it and offers `a!dateField` plus a time dropdown.

## Structure
- HEADING-SEMANTIC: real headings (`a!headingField`, `labelHeadingTag`), `headingTag` levels without skips, one H1 (`CDG_PageHeader`). Collapsible sections and boxes need `label` + `labelHeadingTag`.
- `a!tabItem` has a label; every `a!pane` has `accessibilityText` without reserved words (pane, main, navigation, section, form, search, header, footer, article, region).
- Revealed content appears right after its trigger; breadcrumbs have text; inactive pagination text is null.
- Lists via `a!richTextBulletedList`/`NumberedList`; links in text `linkStyle: "INLINE"` or otherwise distinguishable (3:1).

## Grids, cards, media
- Grid `label` (COLLAPSED only under a visible heading); `rowHeader`; `instructions` and selection `accessibilityText` say "table"; every data column labeled; no spacer columns; reorder links at least 24 px or spaced, with an up/down alternative to drag-and-drop.
- A linked card has no links, buttons or inputs inside and a null link label (name it with `accessibilityText`); a card shown as selected gets `accessibilityText: "Selected"` (removed when not); `a!cardGroupLayout`/`a!cardChoiceField` labels when more than one card. Never nest cards to group fields or inside a linked card; a card list inside one outer container card is allowed (outer `padding: "NONE"`, inner `showBorder: false`).
- Standalone icon link: `altText` OR `caption` (not both); icon-only button: `accessibilityText` or `tooltip`; decorative icon: both null.
- Labels on progress bars, uploads and charts (COLLAPSED under a heading); upload `instructions`; stamps carry no info in `tooltip`/`helpTooltip`; a signature has a keyboard alternative; no images of text.
