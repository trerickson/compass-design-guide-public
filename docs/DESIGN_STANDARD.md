# CDG design standard

The live application is the full standard: `CDG_ColorPalettePage`, `CDG_ComponentsPage` and `CDG_DesignGuideHome`. This is the short form. The files in `.claude/rules/ux/` give the detail. If they disagree with a CDG pattern, the pattern wins.

## Colors: only through `cons!CDG_TXT_COLOR_*`
| Constant ends in | Hex | Use |
|---|---|---|
| PRIMARY_DARKER | #162E51 | Headings, card bars, site header, finished steps |
| PRIMARY | #005EA2 | Buttons, links, selected items, active status |
| ACCENT_COOL | #00BDE3 | Current step, loading bar; never text |
| ACCENT_WARM | #C05600 | Needs attention, paused |
| INK | #1B1B1B | Body text |
| BASE_DARK | #5C5C5C | Hints, labels, neutral status |
| BASE_LIGHT | #DFE1E2 | Borders and dividers only |
| BASE_LIGHTEST | #F0F0F0 | Quiet fills |
| WHITE | #FFFFFF | Cards; text on dark colors |
| PAGE_CANVAS | #EEF1F4 | Page background |
| SURFACE_TINT | #F0F4F8 | Help cards, current step card |
| SUCCESS / SUCCESS_BG | #008817 / #E7F4E4 | Saved, complete / banner fill |
| ERROR / ERROR_BG | #B50909 / #F9DEDE | Errors, overdue, denied / banner fill |
| WARNING_BG | #FFF1D2 | Fill of warning banners |
| INFO_BG | #E1F3F8 | Fill of information banners, selected card |

## Components: use these, do not rebuild them
`CDG_PageHeader`, `CDG_RecordHeader`, `CDG_AlertBanner`, `CDG_EmptyState`, `CDG_StatusTag`, `CDG_StepIndicator`

## Rules
- White cards on the page canvas. Headings in Title Case, everything else in sentence case.
- One solid button on the right; Back and Cancel outlined.
- One component per grid column. "Nothing yet" and "no match" are different messages.
- A page for a record that cannot be found offers a way back.
- Color is never the only sign: add a word, an icon or a check mark.
- Columns stack on phones. Every field has a label; every message says how to put the problem right.
- Section 508 applies: keyboard, screen reader, contrast, 200 percent text, 320 pixels wide.
