/* STEP INDICATOR. Named steps in a row: done steps navy, the current step cyan with a bold label, later steps grey.
WHEN TO USE: the top of a form with steps, or the life cycle of a record on its summary page.
INPUTS: steps (list of labels; nothing shows when empty), activeIndex (1 is the first step; empty means not started),
isComplete (every step done), isCompact (small labels without numbers).
REPLACE WHEN COPYING: the CDG_ prefix.
KNOWN TRAPS: over 6 steps does not fit a dialog; use the step cards of CDG_WizardPattern instead. */
a!localVariables(
local!activeIndex: a!defaultValue(ri!activeIndex, 0),
local!isComplete: a!defaultValue(ri!isComplete, false),
local!isCompact: a!defaultValue(ri!isCompact, false),
if(
 a!isNullOrEmpty(ri!steps),
 {},
 a!columnsLayout(
 spacing: "DENSE",
 stackWhen: {"PHONE"},
 columns: a!forEach(
  items: ri!steps,
  expression: a!localVariables(
  local!isCurrent: and(not(local!isComplete), fv!index = local!activeIndex),
  local!isDone: or(local!isComplete, fv!index < local!activeIndex),
  a!columnLayout(
   contents: {
   a!progressBarField(
    label: fv!item,
    labelPosition: "COLLAPSED",
    percentage: 100,
    showPercentage: false,
    color: if(
    local!isCurrent,
    cons!CDG_TXT_COLOR_ACCENT_COOL,
    if(local!isDone, cons!CDG_TXT_COLOR_PRIMARY_DARKER, cons!CDG_TXT_COLOR_BASE_LIGHT)
    ),
    accessibilityText: fv!item & if(
    local!isCurrent,
    ", current step",
    if(local!isDone, ", done", ", not yet")
    ),
    marginBelow: "NONE"
   ),
   a!richTextDisplayField(
    labelPosition: "COLLAPSED",
    marginAbove: "NONE",
    value: a!richTextItem(
    text: if(local!isCompact, fv!item, fv!index & ". " & fv!item),
    size: if(local!isCompact, "SMALL", "STANDARD"),
    style: if(local!isCurrent, "STRONG", "PLAIN"),
    color: if(
     local!isCurrent,
     cons!CDG_TXT_COLOR_INK,
     if(local!isDone, cons!CDG_TXT_COLOR_PRIMARY_DARKER, cons!CDG_TXT_COLOR_BASE_DARK)
    )
    )
   )
   }
  )
  )
 )
 )
)
)
