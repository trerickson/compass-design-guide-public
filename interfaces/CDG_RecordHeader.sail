/* RECORD HEADER. One record at a glance: short code, name, a line below it and the status, in one white card.
WHEN TO USE: as the page header of every view of a record (isPage true: with a way back and the tabs), and at the top of
a form about that record (isPage false: only the card), so people always see which record they are changing.
INPUTS: code (up to 4 letters show in the dark tag), name, subtitle, statusLabel, statusTone (see CDG_StatusTag),
isPage, backLabel + backLink, tabs (list of a!map(label, link, isCurrent); one entry per view of the record).
REPLACE WHEN COPYING: the CDG_ prefix; the caller passes the record's fields.
KNOWN TRAPS: hide Appian's own record header on the record type, or the name shows twice; hiding it also removes Appian's
tabs, which is why this header draws them. The code is a tag because a!stampField cuts off four letters. */
a!localVariables(
  local!name: a!defaultValue(ri!name, "N/A"),
  local!isPage: a!defaultValue(ri!isPage, false),
  a!cardLayout(
    shape: "SQUARED",
    showBorder: not(local!isPage),
    decorativeBarPosition: "TOP",
    decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
    padding: "STANDARD",
    marginBelow: if(local!isPage, "NONE", "STANDARD"),
    contents: {
      a!richTextDisplayField(
        labelPosition: "COLLAPSED",
        showWhen: and(local!isPage, a!isNotNullOrEmpty(ri!backLabel), a!isNotNullOrEmpty(ri!backLink)),
        marginBelow: "LESS",
        value: a!richTextItem(
          text: {a!richTextIcon(icon: "arrow-left", altText: ""), " ", ri!backLabel},
          link: ri!backLink,
          linkStyle: "STANDALONE",
          color: cons!CDG_TXT_COLOR_PRIMARY
        )
      ),
      a!sideBySideLayout(
        alignVertical: "MIDDLE",
        spacing: "STANDARD",
        items: {
          a!sideBySideItem(
            width: "MINIMIZE",
            showWhen: a!isNotNullOrEmpty(ri!code),
            item: a!tagField(
              labelPosition: "COLLAPSED",
              tags: a!tagItem(
                text: left(a!defaultValue(ri!code, "N/A"), 4),
                backgroundColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                textColor: cons!CDG_TXT_COLOR_WHITE
              )
            )
          ),
          a!sideBySideItem(
            item: {
              a!headingField(
                text: local!name,
                headingTag: if(local!isPage, "H1", "H2"),
                size: if(local!isPage, if(len(local!name) > 55, "MEDIUM_PLUS", "LARGE"), "SMALL"),
                color: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                marginBelow: "NONE"
              ),
              a!richTextDisplayField(
                labelPosition: "COLLAPSED",
                showWhen: a!isNotNullOrEmpty(ri!subtitle),
                marginBelow: "NONE",
                value: a!richTextItem(text: ri!subtitle, color: cons!CDG_TXT_COLOR_BASE_DARK)
              )
            }
          ),
          a!sideBySideItem(
            width: "MINIMIZE",
            showWhen: a!isNotNullOrEmpty(ri!statusLabel),
            item: rule!CDG_StatusTag(label: ri!statusLabel, tone: ri!statusTone, isSmall: false)
          )
        }
      ),
      /* The current tab is plain text, the others are links. */
      if(
        or(not(local!isPage), a!isNullOrEmpty(ri!tabs)),
        {},
        a!richTextDisplayField(
          label: "Pages of this record",
          labelPosition: "COLLAPSED",
          marginAbove: "STANDARD",
          marginBelow: "NONE",
          value: a!forEach(
            items: ri!tabs,
            expression: {
              if(
                fv!item.isCurrent,
                a!richTextItem(
                  text: fv!item.label,
                  style: {"STRONG", "UNDERLINE"},
                  size: "MEDIUM",
                  color: cons!CDG_TXT_COLOR_PRIMARY_DARKER
                ),
                a!richTextItem(
                  text: fv!item.label,
                  size: "MEDIUM",
                  link: fv!item.link,
                  linkStyle: "STANDALONE",
                  color: cons!CDG_TXT_COLOR_PRIMARY
                )
              ),
              if(fv!isLast, {}, "        ")
            }
          )
        )
      )
    }
  )
)
