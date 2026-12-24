/* PAGE HEADER. The white band at the top of every site page.
WHEN TO USE: every page. Put it in the header of a!headerContentLayout, never in a column.
INPUTS: title (page heading; N/A when empty), subtitle (one line on what the page is for), actions (right side: one record
action field or button array, at most one main action), backLabel + backLink (link above the title; needs both),
userName (optional "Signed in as" line).
REPLACE WHEN COPYING: the CDG_ prefix.
KNOWN TRAPS: the header of a!headerContentLayout takes only a card or a billboard. A title over 55 characters gets its own
line in a smaller size so that it never squeezes the action. Do not put a fixed-text tag beside the title. */
a!localVariables(
local!title: a!defaultValue(ri!title, "N/A"),
local!isLongTitle: len(local!title) > 55,
local!hasActions: a!isNotNullOrEmpty(ri!actions),
local!hasUser: a!isNotNullOrEmpty(ri!userName),
a!cardLayout(
 shape: "SQUARED",
 showBorder: false,
 padding: "STANDARD",
 contents: {
 a!richTextDisplayField(
  labelPosition: "COLLAPSED",
  showWhen: and(a!isNotNullOrEmpty(ri!backLabel), a!isNotNullOrEmpty(ri!backLink)),
  marginBelow: "LESS",
  value: a!richTextItem(
  text: {a!richTextIcon(icon: "arrow-left", altText: ""), " ", ri!backLabel},
  link: ri!backLink,
  linkStyle: "STANDALONE",
  color: cons!CDG_TXT_COLOR_PRIMARY
  )
 ),
 a!headingField(
  showWhen: local!isLongTitle,
  text: local!title,
  size: "MEDIUM_PLUS",
  headingTag: "H1",
  color: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
  marginBelow: "LESS"
 ),
 a!columnsLayout(
  alignVertical: "MIDDLE",
  stackWhen: {"PHONE", "TABLET_PORTRAIT"},
  columns: {
  a!columnLayout(
   contents: {
   a!headingField(
    showWhen: not(local!isLongTitle),
    text: local!title,
    size: "LARGE",
    headingTag: "H1",
    color: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
    marginBelow: "NONE"
   ),
   a!richTextDisplayField(
    labelPosition: "COLLAPSED",
    showWhen: a!isNotNullOrEmpty(ri!subtitle),
    value: a!richTextItem(text: ri!subtitle, color: cons!CDG_TXT_COLOR_BASE_DARK)
   )
   }
  ),
  a!columnLayout(
   width: "AUTO",
   showWhen: or(local!hasActions, local!hasUser),
   contents: {
   if(local!hasActions, ri!actions, {}),
   a!richTextDisplayField(
    labelPosition: "COLLAPSED",
    showWhen: local!hasUser,
    align: "RIGHT",
    value: a!richTextItem(
    text: {a!richTextIcon(icon: "user-circle", altText: ""), " Signed in as ", ri!userName},
    size: "SMALL",
    color: cons!CDG_TXT_COLOR_BASE_DARK
    )
   )
   }
  )
  }
 )
 }
)
)
