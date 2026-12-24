/* The color palette: every color with its hex code, its constant, what it is for and its contrast. The swatches read the
constants, so this page cannot differ from them. In your application create the same constants with your own prefix and
use only those: never type a hex code into an interface. No inputs. */
a!localVariables(
  local!groups: {
    a!map(
      title: "Brand and Actions",
      note: "Navy for headings and structure, blue for everything people can click.",
      colors: {
        a!map(name: "PRIMARY_DARKER", hex: cons!CDG_TXT_COLOR_PRIMARY_DARKER, use: "Headings, card bars, site header, finished steps"),
        a!map(name: "PRIMARY", hex: cons!CDG_TXT_COLOR_PRIMARY, use: "Buttons, links, selected items, active status"),
        a!map(name: "ACCENT_COOL", hex: cons!CDG_TXT_COLOR_ACCENT_COOL, use: "Current step, loading bar. Never for text"),
        a!map(name: "ACCENT_WARM", hex: cons!CDG_TXT_COLOR_ACCENT_WARM, use: "Needs attention, paused")
      }
    ),
    a!map(
      title: "Text",
      note: "Two text colors are enough: ink to read, dark grey for what supports it.",
      colors: {
        a!map(name: "INK", hex: cons!CDG_TXT_COLOR_INK, use: "Body text"),
        a!map(name: "BASE_DARK", hex: cons!CDG_TXT_COLOR_BASE_DARK, use: "Hints, labels, second lines, neutral status"),
        a!map(name: "WHITE", hex: cons!CDG_TXT_COLOR_WHITE, use: "Cards; text on dark colors")
      }
    ),
    a!map(
      title: "Surfaces and Lines",
      note: "White cards on the page canvas. Lines and fills carry no meaning on their own.",
      colors: {
        a!map(name: "PAGE_CANVAS", hex: cons!CDG_TXT_COLOR_PAGE_CANVAS, use: "Page background"),
        a!map(name: "SURFACE_TINT", hex: cons!CDG_TXT_COLOR_SURFACE_TINT, use: "Help cards, current step card"),
        a!map(name: "BASE_LIGHTEST", hex: cons!CDG_TXT_COLOR_BASE_LIGHTEST, use: "Quiet fills"),
        a!map(name: "BASE_LIGHT", hex: cons!CDG_TXT_COLOR_BASE_LIGHT, use: "Borders and dividers only")
      }
    ),
    a!map(
      title: "Feedback",
      note: "Always with a word or an icon: color is never the only sign.",
      colors: {
        a!map(name: "SUCCESS", hex: cons!CDG_TXT_COLOR_SUCCESS, use: "Saved, complete"),
        a!map(name: "SUCCESS_BG", hex: cons!CDG_TXT_COLOR_SUCCESS_BG, use: "Fill of success banners"),
        a!map(name: "ERROR", hex: cons!CDG_TXT_COLOR_ERROR, use: "Errors, overdue, denied"),
        a!map(name: "ERROR_BG", hex: cons!CDG_TXT_COLOR_ERROR_BG, use: "Fill of error banners"),
        a!map(name: "WARNING_BG", hex: cons!CDG_TXT_COLOR_WARNING_BG, use: "Fill of warning banners"),
        a!map(name: "INFO_BG", hex: cons!CDG_TXT_COLOR_INFO_BG, use: "Fill of information banners, selected card")
      }
    )
  },
  a!headerContentLayout(
    backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
    header: rule!CDG_PageHeader(
      title: "Color Palette",
      subtitle: "17 colors with their hex codes. In your application, create them as constants with your own prefix.",
      actions: null,
      backLabel: null,
      backLink: null,
      userName: null
    ),
    contents: {
      a!forEach(
      items: local!groups,
      expression: a!cardLayout(
        padding: "STANDARD",
        marginBelow: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: {
          a!headingField(text: fv!item.title, headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "NONE"),
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: a!richTextItem(text: fv!item.note, color: cons!CDG_TXT_COLOR_BASE_DARK)
          ),
          a!cardGroupLayout(
            label: fv!item.title,
            labelPosition: "COLLAPSED",
            cardWidth: "MEDIUM",
            cardHeight: "AUTO",
            cards: a!forEach(
              items: fv!item.colors,
              expression: a!localVariables(
                /* Contrast against white and ink by the WCAG formula: relative luminance plus 0.05. */
                local!light: 0.05 + sum(
                  a!localVariables(
                    local!hex: upper(fv!item.hex),
                    a!forEach(
                      items: {0.2126, 0.7152, 0.0722},
                      expression: a!localVariables(
                        local!channel: (16 * (find(mid(local!hex, 2 * fv!index, 1), "0123456789ABCDEF") - 1) + find(mid(local!hex, 2 * fv!index + 1, 1), "0123456789ABCDEF") - 1) / 255,
                        fv!item * if(local!channel <= 0.04045, local!channel / 12.92, ((local!channel + 0.055) / 1.055) ^ 2.4)
                      )
                    )
                  )
                ),
                /* 1.05 is white; 0.0603 is ink (#1B1B1B). */
                local!onWhite: 1.05 / local!light,
                local!onInk: local!light / 0.0603,
                local!useWhite: local!onWhite > local!onInk,
                a!cardLayout(
                  padding: "NONE",
                  borderColor: cons!CDG_TXT_COLOR_BASE_LIGHT,
                  contents: {
                    a!cardLayout(
                      shape: "SQUARED",
                      showBorder: false(),
                      padding: "STANDARD",
                      style: fv!item.hex,
                      contents: a!richTextDisplayField(
                        labelPosition: "COLLAPSED",
                        marginBelow: "NONE",
                        value: a!richTextItem(
                          text: fv!item.hex,
                          size: "MEDIUM",
                          style: "STRONG",
                          color: if(local!useWhite, cons!CDG_TXT_COLOR_WHITE, cons!CDG_TXT_COLOR_INK)
                        )
                      )
                    ),
                    a!cardLayout(
                      shape: "SQUARED",
                      showBorder: false(),
                      padding: "LESS",
                      contents: a!richTextDisplayField(
                        labelPosition: "COLLAPSED",
                        marginBelow: "NONE",
                        value: {
                          a!richTextItem(text: fv!item.name, style: "STRONG", color: cons!CDG_TXT_COLOR_INK),
                          char(10),
                          a!richTextItem(text: fv!item.use, color: cons!CDG_TXT_COLOR_INK),
                          char(10),
                          a!richTextItem(
                            text: "cons!CDG_TXT_COLOR_" & fv!item.name,
                            size: "SMALL",
                            color: cons!CDG_TXT_COLOR_BASE_DARK
                          ),
                          char(10),
                          a!richTextItem(
                            text: concat(
                              if(local!useWhite, "White", "Ink"),
                              " text on it: ",
                              fixed(max(local!onWhite, local!onInk), 1),
                              ":1"
                            ),
                            size: "SMALL",
                            color: cons!CDG_TXT_COLOR_BASE_DARK
                          )
                        }
                      )
                    )
                  }
                )
              )
            )
          )
        }
      )
    ),
      a!cardLayout(
        padding: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: {
          a!headingField(text: "Status Pairs", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "NONE"),
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: a!richTextItem(
              text: "Fill and text color that belong together. CDG_StatusTag sets them from the tone, so you never pick them by hand.",
              color: cons!CDG_TXT_COLOR_BASE_DARK
            )
          ),
          a!gridField(
            label: "Status pairs",
            labelPosition: "COLLAPSED",
            rowHeader: 2,
            borderStyle: "LIGHT",
            pageSize: 10,
            data: {
              a!map(tone: "NEW", word: "Draft", fill: "INFO_BG", ink: "PRIMARY_DARKER", use: "Not started, just created"),
              a!map(tone: "ACTIVE", word: "In review", fill: "PRIMARY", ink: "WHITE", use: "Open and moving"),
              a!map(tone: "IN_PROGRESS", word: "In progress", fill: "PRIMARY_DARKER", ink: "WHITE", use: "Somebody is working on it"),
              a!map(tone: "ATTENTION", word: "Due soon", fill: "ACCENT_WARM", ink: "WHITE", use: "Waiting, paused, close to its date"),
              a!map(tone: "DONE", word: "Approved", fill: "SUCCESS", ink: "WHITE", use: "Finished well"),
              a!map(tone: "ERROR", word: "Denied", fill: "ERROR", ink: "WHITE", use: "Refused or failed"),
              a!map(tone: "NEUTRAL", word: "Archived", fill: "BASE_DARK", ink: "WHITE", use: "Closed, no longer in use")
            },
            columns: {
              a!gridColumn(label: "Sample", value: rule!CDG_StatusTag(label: fv!row.word, tone: fv!row.tone, isSmall: false())),
              a!gridColumn(label: "Tone", value: fv!row.tone),
              a!gridColumn(label: "Fill", value: fv!row.fill),
              a!gridColumn(label: "Text", value: fv!row.ink),
              a!gridColumn(label: "Use for", width: "2X", value: fv!row.use)
            }
          )
        }
      )
    }
  )
)
