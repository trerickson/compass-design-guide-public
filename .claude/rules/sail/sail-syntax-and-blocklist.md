---
paths:
  - "**/interfaces/**"
  - "**/expression-rules/**"
---

# SAIL syntax rules and invented-names blocklist

Applies before writing or editing any SAIL: interfaces, rules, process-model node and gateway expressions, record-type security rules, custom fields, views and actions, site visibility, Web API bodies. The Appian documentation is the reference; a refusal by the site beats it.

## Existence checks (in this order)
The blocklist below is not complete: absence never means safe. Confirm every `a!` name, parameter and enum value:
1. `validateExpression` (or `testRule`): it evaluates the expression on the site, so an unknown function is refused. It can accept an unknown keyword, so read the signature in the Appian documentation too.
2. The Appian documentation. Read that component's own signature, never a neighboring component's.
3. The site's error on save is the last word.
A documentation search cannot prove a name is real (searching "regexmatch" returns `like()`); use docs only to find a real alternative. Never invent a function; if unsure it exists, confirm or do not use it. Never use undocumented functions. Never call a `rule!` that does not exist: if a helper is needed, create it first under a name that is unique in the environment.
Agents invent near-misses of real names (`a!queryRecords` for `a!queryRecordType`), names that sound right (`a!getRelatedRecords`, `a!fetchUser`), smart services called as functions, and components with no SAIL equivalent. Look up before use, not after.

## AEL syntax
- Conditionals are `if(cond, a, b)`; no ternary. Comments are `/* */` only; never `//`. No semicolons.
- No `&&`, `||`, `!` and no infix `and`/`or`: `and(a, b)`, `or(a, b)`, `not(a)`. `=` and `<>`; never `==` or `!=`.
- Join text with `&` (`5 + " items"` gives a silent null); substring test is `search()` (case-insensitive, 0 when absent); `contains()` is list membership.
- `null` is a keyword, never `null()`. No `isempty()`: `a!isNullOrEmpty()` (null or empty) or `isnull()` (null only). Guard nulls before `mod()`, division and text functions.
- Always use domain prefixes (`ri!`, `local!`, `pv!`, `rule!`, `cons!`, `recordType!`, `fv!`). Keep the `a!` prefix on every `a!` function.
- Conditional filters use `a!queryFilter(..., applyWhen: ...)`, never `if()` around the filter.
- Call our own rules by keyword: `rule!CDG_GetSampleProject(projectId: ri!projectId)`. For `a!` functions keyword and positional both work; the defect is a wrong keyword (`a!isUserMemberOfGroup(user: ...)` is ignored; the keyword is `username`).
- `any(predicate, list)` and `reject(predicate, list)` are positional; there is no `a!any`.

## Invented names (use the real one)
| Invented | Real |
|---|---|
| `a!contains()` | `contains(array, value)`; set/array helpers are plain functions (`contains`, `length`, `insert`, `remove`, `where`, `wherecontains`) |
| `a!chartCustomColorScheme` | `colorScheme: a!colorSchemeCustom(colors: {...})` on the chart field (not in `config`), max 12, colors from `cons!CDG_TXT_COLOR_*` |
| `a!paneComponent` | `a!paneLayout(panes: {a!pane(...)})`; width, color, padding on each `a!pane`; no split parameter |
| `a!timeField` | none: there is no time input (`a!timeDisplayField` is display only). Do not silently switch to `a!dateTimeField` |
| `a!cardChoicesField` | `a!cardChoiceField` with `a!cardTemplateBarTextStacked` / `BarTextJustified` / `Tile` |
| `a!tabsLayout` | `a!tabLayout` with `tabs: a!tabItem(...)`, `selectedTab`, `selectedTabSaveInto` |
| `a!lineField` | `a!horizontalLine()`; for a section prefer `a!sectionLayout(divider: "ABOVE"/"BELOW", dividerColor, dividerWeight)` |
| `a!gridColumnConfig` | `a!gridColumn(...)` (read-only grid); `a!gridLayoutColumnConfig(width, weight, showWhen)` (editable grid) |
| `a!titleBarLayout`, `a!headerLayout`, `a!formHeader`, `a!pageLayout`, `a!containerLayout` | `a!formLayout(titleBar: "Title")` or `titleBar: a!headerTemplateSimple(title: ...)` |

## Invalid parameters (scoped to the component named; the parameter is real elsewhere, never generalize)
- `a!dropdownField`, `a!checkboxField`: no `readOnly`, use `disabled` (`readOnly` is real on text, paragraph, integer, decimal, date, datetime fields).
- `a!sectionLayout`: no `showBorder` (silently ignored): use `divider` or wrap in `a!cardLayout(showBorder: true)`.
- `a!milestoneField`: `orientation` + `stepStyle` (`LINE`/`CHEVRON`/`DOT`), current step `active`; no `style`, `activeStep` or `MINIMAL`. `a!wizardLayout` `style` is the single combined enum (`DOT_VERTICAL` default ... `MINIMAL`); it uses `contentsWidth`, `showStepHeadings`.
- `focusOnFirstInput` (wizard and form; default true, so only `false()` changes anything); no `skipAutoFocus`.
- No `fixHeaderWhenScrolling`/`fixButtonsToBottom`: form and wizard use `isTitleBarFixed` + `isButtonFooterFixed`; `a!headerContentLayout` uses `isHeaderFixed` (ignored with an `a!paneLayout`).
- `a!billboardLayout`: no `overlayStyle`; `style` goes on `a!fullOverlay`/`a!barOverlay`/`a!columnOverlay` (`"DARK"`, `"SEMI_DARK"` confirmed).
- The keyword is `showCharacterCount` (default true; only with `characterLimit`).
- `a!formLayout(titleBar, isTitleBarFixed, showTitleBarDivider, backgroundColor, showWhen, contents, contentsWidth, focusOnFirstInput, buttons, isButtonFooterFixed, showButtonDivider, validations, validationGroup)`; no `titleBarTemplate`/`formBackgroundColor`. `label` is accepted and silently dropped (empty title bar): use `titleBar`. `titleBar` takes only text, `a!headerTemplateSimple/Full/Image`, `a!billboardLayout`, `a!cardLayout` (or a list of the two layouts).
- `choiceStyle` is `"STANDARD"` or `"CARDS"` (not `"CARD"`). Use `a!cardChoiceField` only when choices need icons, secondary text or tiles.
- `a!columnsLayout` uses `spacing` (`STANDARD`, `NONE`, `DENSE`, `SPARSE`), not `columnSpacing`; margin values (`LESS`, `MORE`, ...) are a different set.
- `a!sideBySideItem` `width` is only `"AUTO"`, `"MINIMIZE"`, `"1X"`-`"10X"`.
- `a!isPageWidth` takes a LIST of `"PHONE"`, `"TABLET_PORTRAIT"`, `"TABLET_LANDSCAPE"`, `"DESKTOP_NARROW"`, `"DESKTOP"`, `"DESKTOP_WIDE"` (no "and wider"); `stackWhen` takes the same values plus `"NEVER"`.
- `a!buttonWidget` `style`: SOLID, OUTLINE, GHOST, LINK only ("PRIMARY" is not a style).

## Before saving
No infix booleans, `==`, `!=`, ternary, `//`, `;`, `null()`, `isempty()`; every name and parameter confirmed (order above); keyword vs positional as above; query `fields` a plain list. Then `validateExpression` or `validateDesignObjects`.
