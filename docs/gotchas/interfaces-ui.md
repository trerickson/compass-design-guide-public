# Gotchas: interfaces, UI and sites

Read before writing or changing an interface or site. UI standard: `docs/DESIGN_STANDARD.md`.
Never invent a component or parameter: confirm per the existence-check order in `.claude/rules/sail/sail-syntax-and-blocklist.md` (validate it on the site, then read the documentation). With no SAIL equivalent, recompose from real components (no accordion: collapsible `a!sectionLayout`). Never rely on a save error to catch a wrong keyword: components usually refuse at save, but some function, chart and section keywords are silently ignored; look at the rendered result.

## Components that don't exist or behave differently here
- `a!cardLayout` has no `showAsSelected` (save fails "Unrecognized Keyword"): show a selected card with `style` (hex) + `borderColor`.
- `a!cardLayout` has no `alignVertical` (save fails "Unrecognized Keyword", although the render tree shows the attribute): give tiles a fixed `height` and align inside with a columns/side-by-side layout.
- `a!columnLayout` has no `weight` (save fails "Unrecognized Keyword"): size columns with `width` (AUTO plus a fixed-width spacer column).
- `a!radioButtonField` has no `choiceDescriptions` (save fails "Unrecognized Keyword"): put guidance in the choice label.
- `a!buttonWidget` has no `link`. To start a process from a widget, use a rich-text item link with `a!startProcessLink(processModel: cons!APP_PM_*, processParameters: ...)`.
- A card can be a button: `a!cardLayout(link: a!startProcessLink(...))` starts a process (a!buttonWidget can't). A clickable card may contain no other link, button or input, and its link takes no `label` (the contents name it).
- Cards can't go inside `a!sideBySideItem`: use columns.
- Alerts: use `a!messageBanner` (`backgroundColor` keyword or hex); a banner shown after a user action needs `announceBehavior: "DISPLAY_AND_ANNOUNCE"` or screen readers miss it. Never tint a card to fake a banner.
- `a!styledTextEditorField` needs `sizeLimit`; an editable one is refused above about 4000 ("Large Size Limit"). A read-only one takes a longer value (20,000 characters validated).
- A dropdown whose value can be null needs a `placeholder`.
- A grid column `value` must be ONE component; a list such as `{tagField, richText}` renders as raw text. Combine label and detail into one tag or one rich text. Not a list, not a layout, not `a!textField`, not `a!stampField` (prints `[@attributes=...`, and `testInterface` reports no error; use `a!tagField`); icon + text in one `a!richTextDisplayField`; typed links in `a!linkField`.
- `a!sectionLayout` has no `showBorder` (silently ignored); use a card for a border.
- `a!textField(masked: true)` only hides the value on screen; it is not encryption. Values sensitive at rest use `a!encryptedTextField`. `masked` exists on `a!textField` only and disables `inputPurpose`.
- Overlay tint goes on `a!fullOverlay`/`a!barOverlay`/`a!columnOverlay` `style` (DARK, SEMI_DARK, NONE, SEMI_LIGHT, LIGHT); `a!billboardLayout` has no `overlayStyle`.
- A collapsible box or section must set `labelHeadingTag`, or the label leaves screen-reader heading navigation.
- `a!boxLayout` and `a!cardLayout` default `padding: "LESS"`; a box defaults `marginAbove` and `marginBelow` to NONE. Set padding and margins explicitly.
- `columnSpacing` doesn't exist; `a!columnsLayout` `spacing` takes STANDARD, NONE, DENSE, SPARSE (not LESS/MORE); `alignVertical` TOP/MIDDLE/BOTTOM; margins NONE/LESS/STANDARD/MORE/EVEN_MORE. Vertical gap between stacked cards = each card's `marginBelow`.
- An `a!cardGroupLayout` with more than one card needs a `label` (`labelPosition: "COLLAPSED"` when a heading names it).
- `a!sideBySideItem` `width` takes only AUTO, MINIMIZE, 1X-10X; column widths (NARROW, MEDIUM, WIDE, ...) are runtime errors there. An item holds one component, a list of components, or a nested `a!sideBySideLayout`; no other layouts (cards, columns).
- Icon names (rich text icons, stamps, buttons) come from the Font Awesome 4 alias list: "bar-chart", not "chart-bar"; an unknown name fails validation. Look it up, never guess.
- `altText` goes on the image source (`a!documentImage`/`a!userImage`/`a!webImage`), not on `a!imageField`; the field's `accessibilityText` is not alt text.
- `a!formLayout` title goes in `titleBar` (text or a header template); `label` is silently dropped (no error; a check won't catch it). No `instructions`/`titleBarSubtitle`: put instructions in rich text at the top of `contents`.
- Form params are `isTitleBarFixed`, `isButtonFooterFixed`, `showTitleBarDivider`, `showButtonDivider`, `focusOnFirstInput`; `fixButtonsToBottom`, `fixHeaderWhenScrolling`, `automaticallyFocusOnFirstInput` don't exist. Dialogs fix title/buttons by default; Appian Mobile never fixes them.
- Paragraph `height` SHORT/MEDIUM/TALL (SHORT in editable grids); `showCharacterCount` needs `characterLimit`; `showCharacterLimitCount` doesn't exist. `characterLimit` counts bytes, not characters (emoji and non-Latin text cost more): match it to the field length.
- `labelPosition: "COLLAPSED"` hides `helpTooltip` silently: keep the label or move guidance to `instructions`. Limits: `helpTooltip` 500 chars; `a!tagItem` text 40 chars; chart `dataLimit` 1-5,000 (default 100); `a!urlForSite` `urlParameters` up to 10 pairs; `a!eventHistoryListField` 500 items per thread.
- `inputPurpose` (`a!textField` only) drives autofill; set it for personal fields but never on interfaces used on shared devices.
- `a!milestoneField` uses `orientation` + `stepStyle` (LINE/CHEVRON/DOT) and `active` (1-based; `null` = not started, `-1` = all complete); `a!wizardLayout` uses one fused `style` enum incl. MINIMAL. Never copy values between them.
- Wizards collapse to "Step 1 of N" on mobile: set `showStepHeadings: true` (not `showWizardStepHeading`); a milestone renders LINE on mobile, so marker shape can't carry meaning. Wizard `fv!activeStepIndex`, `fv!isFirstStep`, `fv!isLastStep` exist only inside `primaryButtons`/`secondaryButtons`. `stepContentsWidth` doesn't exist.
- Every `a!pane()` needs `accessibilityText` naming its content ("Filters"), without landmark words (pane, main, navigation, region...).
- `a!pickerFieldRecords` labels come from the record type's title; you can't set per-option label text.
- `choiceStyle` is STANDARD or CARDS ("CARD" is invalid); `choiceLayout` STACKED (wraps) or COMPACT (short labels only); `choicePosition` defaults by style (STANDARD = START, CARDS = END); among choice fields only `a!checkboxField` has `align` (unverified). Where choices need explanation, try `choiceStyle: "CARDS"` first, or `a!cardChoiceField`.
- Never use `"WARN"` on `a!richTextItem` text color; use `cons!CDG_TXT_COLOR_ACCENT_WARM`. WARN stays fine on `a!richTextIcon`.
- `a!recordsChatField` (plural) is the records chat; for new conversational work use `a!agentChatField` (below).
- `a!webVideo` plays only a direct video file (.mp4 etc.); a YouTube/Vimeo link, even an embed link, never plays in it. Show embed links in `a!webContentField(source:, height:)`.

## Grids
- Inside `a!gridColumn` `value` only `fv!row` and `fv!identifier` exist; `fv!index`/`fv!item` fail ("Could not find variable"). Row number in a record grid: `wherecontains(fv!identifier, tointeger(fv!currentPage.identifiers)) + fv!currentPage.startIndex - 1`.
- An `a!gridColumn` kept in a local variable fails ("Unresolved reference(s): grid!gridLabel, fv!currentPage"); write columns inline.
- Editable grids (`a!gridLayout`) can't auto-size columns: `a!gridLayoutColumnConfig(width: "DISTRIBUTE", weight: n)`.
- `showSearchBox`, `showRefreshButton`, `showExportButton`, `userFilters`, `refreshAlways` and `recordActions` on `a!gridField` need record data; on local `a!map` data they error even when set to `false()`: omit them and hand-build search/filter. With local `a!map` data every row needs the same keys and they must equal each column's `sortField`; a mismatch silently stops sorting.
- `a!gridField` `data` behaves like `a!refreshVariable`: set its refresh options (`refreshAfter`, `refreshOnReferencedVarChange`) to control re-queries. Never build components with `a!forEach` over an unbounded query; page it first.

## Charts
- A chart palette is `colorScheme: a!colorSchemeCustom(colors: {cons!CDG_TXT_COLOR_*...})`, at most 12, never inside `config`; `a!chartCustomColorScheme()` does not exist.
- Static charts use `categories` + `series`, never `data` + `config` (that is the record-backed form). `a!scatterChartField` needs a `recordType!` source and `a!scatterChartConfig`; it can't be mocked with static data: agree a stand-in.

## Layout patterns
- Page background: `a!headerContentLayout(backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS)` with white cards; a flush header band = card `shape: "SQUARED", showBorder: false` (the one allowed per-component shape).
- Site page header: `header: rule!CDG_PageHeader(...)` (a rule returning a card is accepted in `header:`). One primary action in the slot; secondary actions go in the page body. `a!headerContentLayout` is top-level only; `header`/`footer` accept only `a!cardLayout`/`a!billboardLayout`.
- `a!headerContentLayout` `contentsWidth` sizes the body only (FULL default); an `a!paneLayout` in contents forces FULL and ignores `isHeaderFixed`. Width names mean different pixels per component. `backgroundColor` colors the contents area only; the header color comes from the header card (white `CDG_PageHeader`).
- `a!isPageWidth` takes a list (a bare string fails) and measures the content area; values PHONE, TABLET_PORTRAIT, TABLET_LANDSCAPE, DESKTOP_NARROW, DESKTOP, DESKTOP_WIDE. `stackWhen` takes the same values plus NEVER.
- Guard dates before `text()`: `if(a!isNullOrEmpty(v), "N/A", text(v, "MMM dd, yyyy"))`; display fields `a!defaultValue(v, "N/A")`.
- Submit buttons use `loadingIndicator: true`.

## Components in local variables
- Never keep components that save or link (`saveInto`, `a!dynamicLink`, input fields, cards with `link`) in a local variable. The local is evaluated once and isn't re-evaluated when the rule inputs they save into change, so a field shows its starting value again after every blur and a card's click does nothing. Write them in place or move them into a sub-interface whose rule inputs are saved into. Saved test cases can't catch this: they render inputs, they never click.

## Refresh after record actions
- A page whose data comes from local queries does not reload when a record action launched from `a!recordActionField` on it completes: wrap those locals in `a!refreshVariable(value: ..., refreshAfter: "RECORD_ACTION")` and give record-data grids `refreshAfter: "RECORD_ACTION"`.
- An outer `a!refreshVariable` does not re-evaluate the `a!localVariables` inside a rule it calls (Appian docs; only `refreshAlways: true` inside the rule would). A query rule built on its own locals therefore returns stale data after a record action: query directly on the page in `a!refreshVariable(..., refreshAfter: "RECORD_ACTION")`, or use a rule without inner locals.
- `refreshOnReferencedVarChange: false` makes a snapshot; a local that refreshes always or on an interval cannot be a save target; `refreshInterval` values are 0.5, 1, 2, 3, 4, 5, 10, 30, 60 minutes.
- `a!refreshVariable` may only define a local variable directly (`local!x: a!refreshVariable(...)`); nesting it inside another call's argument fails to save.

## Record actions and site links
- Grid list actions: `a!gridField(recordActions: a!recordActionItem(action: {{RT.actions.key}}))`; only works with record data.
- `a!recordActionItem` passes no context to a **list** action (only `identifier`, for related actions). To open a create form pre-filled from the page, link to the process directly: `a!startProcessLink(processModel: cons!APP_PM_*, processParameters: {record: <record>, isUpdate: false})`. Its start form maps those parameters.
- Site page links: use the site-page reference inside `a!urlForSite(sitePage: ...)`.
- **Page parameters (site URL parameters)** are the page interface's own rule inputs (primitive, not lists), and each page must declare them in its **Rule Input Configuration** in Designer (site → edit page → Done → Save). Re-saving the site (even with the same page ids) does not pick new inputs up. Until a page declares them, `a!urlForSite(..., urlParameters: a!map(x: ...))` is refused ("URL parameter name(s) are invalid") and any interface calling it can't be saved, so add the inputs, have the page re-saved in Designer, then save the linking interface.  Encrypted (default) parameters only work through `a!urlForSite`. Check with `validateExpression` and a test case.
- Page parameters only pre-fill filters: validate them on the page (an id the viewer can't see or an unknown status falls back to "all"), never trust them for access.

## Interface tests
- Read the rendered page: no error in place of a component; no `-1` in text (failed `.totalCount`/query); no `[@attributes=...` text in grid cells; a filtered grid shows fewer rows; values are the expected ones.
- Saved interface test cases fail on record-data grids and `a!eventHistoryListField` (`flow!userFilterSetData` not found). Verify those on the live site by hand.

## Sites
- Page `visibilityExpr` works as a plain expression (no leading `=`); `rule!` and `cons!` names are fine.

## Starting a process and waiting for its result
- `a!startProcess(isSynchronous: true)` waits for the whole process for at most **30 seconds**; after that `onIncomplete` runs (the process keeps going). `onIncomplete` also runs when the process is cancelled or errors, or the initiator cannot view it. Chaining through an AI node works only in the AI skill's Standard mode; show progress and block double clicks. `fv!processInfo.pv` is filled only for users with **Viewer** or higher on the process model; Initiators get only `fv!processInfo.pp.id`. Don't read results from `pv`: have the process write a row tagged with `pp!id` and re-query it (`a!refreshVariable` with `refreshInterval`). An Execute AI Agent run alone takes ~25–30 s; for answers a user waits for, use a chat agent in `a!agentChatField`, which streams.
- Pattern for a form that must show the answer of its save (see `CDG_SimpleFormPattern`): the start form of the record action calls `a!startProcess(isSynchronous: true)` on a button that does not submit, and reads `fv!processInfo.pv` when every saver is Viewer or higher on the process. Show "not confirmed" when `resultCode` is empty, never "saved". Close and Cancel are `submit: true, validate: false`.
- A record action menu still shows its icon when the only action in it is hidden for that record: leave the menu out with `if()`.
- `validationGroup` values have no spaces; wizard Next/Back are automatic; `a!submitUploadedFiles` silently skips files already submitted or missing.
- **Uploads outside a start form.** A file upload stays temporary until a start form or task submits (`submit: true`) or `a!submitUploadedFiles()` runs; `a!submitUploadedFiles` is refused inside a start form or task. One smart service per click still holds, so an inline form chains them: `a!submitUploadedFiles(onSuccess: a!startProcess(...), onError: ...)`, and calls `a!startProcess` directly when there are no files.

## AI chat (a!agentChatField)
- Chat agents only; not in Appian Mobile, Appian for Windows or portals; not inside grids, billboards or side-by-side layouts. Never use `a!documentsChatField`, `a!recordsChatField`, `a!dataFabricChatField`.
- Chat inputs are evaluated once at session start: later uploads or edits are invisible through inputs; expose them via a tool or start a new session. Pass the current user as an input for "my" questions.
- `agent:` takes an AgentReference (`'agent!{uuid}Name'`), not text: a text constant fails with "Could not cast from Text to AgentReference". Reference the agent directly. Only chat agents work (process agents fail at runtime).
- A chat agent passes an empty Number input to its tool as 0 (or another non-matching id), not null: a tool must treat an id it doesn't recognize as "not given".
- `save!value` is only readable inside `a!save()`: in `outputsSaveInto`, save the outputs to a local first and read the local in a later item of the same list (e.g. the `a!startProcess` parameters).
- **Some `a!agentChatField` parameters are not in earlier versions**: `showReasoning` fails the save with "Unrecognized Keyword"; `shape` isn't validated either. Check a new-version parameter with `validateExpression` before building on it, and leave a comment where it goes after the upgrade.
- `validations` on an input field takes plain text only: an `a!validationMessage(...)` there is turned into raw text (`[@attributes=...message=...]`) without any error, so all tests stay green. Use it only on forms, sections and other layouts. Search a saved test result for `[@attributes=[` to find it.
