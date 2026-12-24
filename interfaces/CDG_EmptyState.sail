/* EMPTY STATE. What a person sees in place of an empty list, inside the white card that would hold the list.
WHEN TO USE: every list, chart and table that can be empty.
INPUTS: icon (inbox when empty), title ("No projects yet."), message (where items come from, or what to do), links (list
of a!richTextItem with a link and linkStyle "STANDALONE").
REPLACE WHEN COPYING: the CDG_ prefix.
KNOWN TRAPS: "nothing yet" and "nothing matches your filters" are two different messages; the second offers Clear filters. */
a!richTextDisplayField(
labelPosition: "COLLAPSED",
align: "CENTER",
marginAbove: "STANDARD",
marginBelow: "STANDARD",
value: {
 a!richTextIcon(
 icon: a!defaultValue(ri!icon, "inbox"),
 size: "LARGE",
 color: cons!CDG_TXT_COLOR_BASE_DARK,
 altText: ""
 ),
 char(10),
 a!richTextItem(
 text: a!defaultValue(ri!title, "Nothing to show yet."),
 style: "STRONG",
 color: cons!CDG_TXT_COLOR_INK
 ),
 if(
 a!isNullOrEmpty(ri!message),
 {},
 {char(10), a!richTextItem(text: ri!message, color: cons!CDG_TXT_COLOR_BASE_DARK)}
 ),
 if(
 a!isNullOrEmpty(ri!links),
 {},
 {
  char(10),
  a!forEach(items: ri!links, expression: {if(fv!isFirst, {}, "   ·   "), fv!item})
 }
 )
}
)
