/* ALERT BANNER. The one banner for information, warnings, errors and success.
WHEN TO USE: a message about the whole page or form. For one field, use that field's validation instead.
INPUTS: type (INFO when empty, WARNING, ERROR, SUCCESS), title (the kind of banner when empty), message,
announce (true: Appian's own banner, which screen readers read out; use it after an action), actions (optional button
array or record action, on the right; not shown when announce is true).
REPLACE WHEN COPYING: the CDG_ prefix.
KNOWN TRAPS: never build another tinted card as a banner. It is a card because a!messageBanner drops hex backgrounds on
some sites. The card always carries an icon and words, never color alone. */
a!localVariables(
local!type: upper(a!defaultValue(ri!type, "INFO")),
local!style: a!match(
 value: local!type,
 equals: "WARNING",
 then: {cons!CDG_TXT_COLOR_WARNING_BG, cons!CDG_TXT_COLOR_ACCENT_WARM, "exclamation-triangle", "Warning"},
 equals: "ERROR",
 then: {cons!CDG_TXT_COLOR_ERROR_BG, cons!CDG_TXT_COLOR_ERROR, "exclamation-circle", "Error"},
 equals: "SUCCESS",
 then: {cons!CDG_TXT_COLOR_SUCCESS_BG, cons!CDG_TXT_COLOR_SUCCESS, "check-circle", "Success"},
 default: {cons!CDG_TXT_COLOR_INFO_BG, cons!CDG_TXT_COLOR_PRIMARY_DARKER, "info-circle", "Information"}
),
local!title: a!defaultValue(ri!title, local!style[4]),
local!hasActions: a!isNotNullOrEmpty(ri!actions),
if(
 a!defaultValue(ri!announce, false),
 a!messageBanner(
 primaryText: local!title,
 secondaryText: ri!message,
 backgroundColor: a!match(
  value: local!type,
  equals: "WARNING",
  then: "WARN",
  equals: "ERROR",
  then: "ERROR",
  equals: "SUCCESS",
  then: "SUCCESS",
  default: "INFO"
 ),
 highlightColor: local!style[2],
 icon: local!style[3],
 announceBehavior: "DISPLAY_AND_ANNOUNCE"
 ),
 a!cardLayout(
 style: local!style[1],
 showBorder: false,
 padding: "STANDARD",
 marginBelow: "STANDARD",
 decorativeBarPosition: "START",
 decorativeBarColor: local!style[2],
 accessibilityText: local!style[4] & " alert",
 contents: a!columnsLayout(
  alignVertical: "MIDDLE",
  stackWhen: {"PHONE"},
  marginBelow: "NONE",
  columns: {
  a!columnLayout(contents: a!sideBySideLayout(
  alignVertical: "TOP",
  items: {
  a!sideBySideItem(
   width: "MINIMIZE",
   item: a!richTextDisplayField(
   labelPosition: "COLLAPSED",
   value: a!richTextIcon(
    icon: local!style[3],
    size: "MEDIUM",
    color: local!style[2],
    altText: local!style[4]
   )
   )
  ),
  a!sideBySideItem(
   item: a!richTextDisplayField(
   labelPosition: "COLLAPSED",
   value: {
    a!richTextItem(text: local!title, style: "STRONG", color: cons!CDG_TXT_COLOR_INK),
    if(
    a!isNullOrEmpty(ri!message),
    {},
    {char(10), a!richTextItem(text: ri!message, color: cons!CDG_TXT_COLOR_INK)}
    )
   }
   )
  )
  }
 )),
  a!columnLayout(width: "NARROW", showWhen: local!hasActions, contents: if(local!hasActions, ri!actions, {}))
  }
 )
 )
)
)
