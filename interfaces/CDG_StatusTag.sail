/* STATUS TAG. A status as a colored tag that always carries the word.
WHEN TO USE: status in lists, record headers and cards. Show a status once per screen area.
INPUTS: label (N/A when empty), tone (NEW light blue, ACTIVE blue, IN_PROGRESS navy, ATTENTION orange, DONE green,
ERROR red, anything else grey), isSmall (true in lists).
REPLACE WHEN COPYING: the CDG_ prefix. Your caller turns a status id into a tone (see CDG_SampleStatusTone); compare
ids held in constants, never labels.
KNOWN TRAPS: tag text over 40 characters is refused, so it is shortened here. */
a!localVariables(
local!label: a!defaultValue(ri!label, "N/A"),
local!colors: a!match(
 value: upper(a!defaultValue(ri!tone, "NEUTRAL")),
 equals: "NEW",
 then: {cons!CDG_TXT_COLOR_INFO_BG, cons!CDG_TXT_COLOR_PRIMARY_DARKER},
 equals: "ACTIVE",
 then: {cons!CDG_TXT_COLOR_PRIMARY, cons!CDG_TXT_COLOR_WHITE},
 equals: "IN_PROGRESS",
 then: {cons!CDG_TXT_COLOR_PRIMARY_DARKER, cons!CDG_TXT_COLOR_WHITE},
 equals: "ATTENTION",
 then: {cons!CDG_TXT_COLOR_ACCENT_WARM, cons!CDG_TXT_COLOR_WHITE},
 equals: "DONE",
 then: {cons!CDG_TXT_COLOR_SUCCESS, cons!CDG_TXT_COLOR_WHITE},
 equals: "ERROR",
 then: {cons!CDG_TXT_COLOR_ERROR, cons!CDG_TXT_COLOR_WHITE},
 default: {cons!CDG_TXT_COLOR_BASE_DARK, cons!CDG_TXT_COLOR_WHITE}
),
a!tagField(
 label: "Status",
 labelPosition: "COLLAPSED",
 size: if(a!defaultValue(ri!isSmall, false), "SMALL", "STANDARD"),
 tags: a!tagItem(
 text: if(len(local!label) > 40, left(local!label, 39) & "…", local!label),
 backgroundColor: local!colors[1],
 textColor: local!colors[2]
 )
)
)
