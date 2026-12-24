/* QUICK FILTER CARDS. A row of cards, each a count and a filter in one; the list below shows the chosen group.
WHEN TO USE: a work list where people come back to the same three to five groups. Keep the user filters for the rest.
INPUTS: none.
REPLACE WHEN COPYING: the CDG_ prefix, the record type, local!cards, the measures and filters (keep each measure and its
grid filter the same, or the number and the list disagree), the columns and all texts.
KNOWN TRAPS: one query counts all cards; one query per card is slower with every card. The chosen card has a check mark and
says "selected" to a screen reader: color alone is not enough. Changing the card starts the list at page 1 again.
"No match" names the group and has its own text for each card. */
a!localVariables(
  local!view: "OPEN",
  local!openFilter: a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', operator: "<>", value: cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID),
  local!dueSoonFilters: {
    local!openFilter,
    a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate', operator: "between", value: {today(), today() + 30})
  },
  local!overdueFilters: {
    local!openFilter,
    a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate', operator: "<", value: today())
  },
  local!pausedFilter: a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', operator: "=", value: cons!CDG_INT_SAMPLE_STATUS_PAUSED_ID),
  local!counts: a!refreshVariable(
    value: index(
      a!queryRecordType(
        recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
        fields: a!aggregationFields(
          measures: {
            a!measure(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', function: "COUNT", alias: "OPEN", filters: local!openFilter),
            a!measure(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', function: "COUNT", alias: "DUE_SOON", filters: local!dueSoonFilters),
            a!measure(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', function: "COUNT", alias: "OVERDUE", filters: local!overdueFilters),
            a!measure(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', function: "COUNT", alias: "PAUSED", filters: local!pausedFilter)
          }
        ),
        pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 1)
      ).data,
      1,
      null
    ),
    refreshAfter: "RECORD_ACTION"
  ),
  local!cards: {
    a!map(value: "OPEN", label: "All open", hint: "Everything not complete", color: cons!CDG_TXT_COLOR_PRIMARY, none: "No open projects."),
    a!map(value: "DUE_SOON", label: "Due soon", hint: "In the next 30 days", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, none: "Nothing is due in the next 30 days."),
    a!map(value: "OVERDUE", label: "Overdue", hint: "Past the due date", color: cons!CDG_TXT_COLOR_ERROR, none: "Nothing is overdue."),
    a!map(value: "PAUSED", label: "Paused", hint: "Waiting to go on", color: cons!CDG_TXT_COLOR_ACCENT_WARM, none: "No project is paused.")
  },
  local!card: index(local!cards, wherecontains(local!view, touniformstring(local!cards.value))[1], null),
  a!headerContentLayout(
    backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
    header: rule!CDG_PageHeader(
      title: "Work Queue",
      subtitle: "Choose a card to see its projects.",
      actions: null,
      backLabel: null,
      backLink: null,
      userName: null
    ),
    contents: {
      a!columnsLayout(
        stackWhen: {"PHONE"},
        marginBelow: "STANDARD",
        columns: a!forEach(
          items: local!cards,
          expression: a!columnLayout(
            contents: a!cardLayout(
              padding: "STANDARD",
              borderColor: if(local!view = fv!item.value, cons!CDG_TXT_COLOR_PRIMARY, cons!CDG_TXT_COLOR_BASE_LIGHT),
              style: if(local!view = fv!item.value, cons!CDG_TXT_COLOR_INFO_BG, cons!CDG_TXT_COLOR_WHITE),
              showShadow: local!view = fv!item.value,
              decorativeBarPosition: "TOP",
              decorativeBarColor: fv!item.color,
              link: a!dynamicLink(value: fv!item.value, saveInto: local!view),
              accessibilityText: "Show " & fv!item.label & if(local!view = fv!item.value, ", selected", ""),
              contents: a!richTextDisplayField(
                labelPosition: "COLLAPSED",
                marginBelow: "NONE",
                value: {
                  a!richTextItem(
                    text: tointeger(a!defaultValue(index(local!counts, fv!item.value, null), 0)),
                    size: "LARGE",
                    style: "STRONG",
                    color: cons!CDG_TXT_COLOR_INK
                  ),
                  char(10),
                  a!richTextItem(text: fv!item.label, style: "STRONG", color: cons!CDG_TXT_COLOR_INK),
                  if(
                    local!view = fv!item.value,
                    {"  ", a!richTextIcon(icon: "check", altText: "", color: cons!CDG_TXT_COLOR_PRIMARY)},
                    {}
                  ),
                  char(10),
                  a!richTextItem(text: fv!item.hint, size: "SMALL", color: cons!CDG_TXT_COLOR_BASE_DARK)
                }
              )
            )
          )
        )
      ),
      a!cardLayout(
        padding: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: {
          a!headingField(text: local!card.label, headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
          a!gridField(
            label: local!card.label & " projects",
            labelPosition: "COLLAPSED",
            rowHeader: 1,
            data: a!recordData(
              recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
              fields: {'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'},
              filters: a!queryLogicalExpression(
                operator: "AND",
                filters: a!match(
                  value: local!view,
                  equals: "DUE_SOON",
                  then: local!dueSoonFilters,
                  equals: "OVERDUE",
                  then: local!overdueFilters,
                  equals: "PAUSED",
                  then: local!pausedFilter,
                  default: local!openFilter
                )
              )
            ),
            initialSorts: a!sortInfo(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate', ascending: true()),
            showSearchBox: true(),
            refreshAfter: "RECORD_ACTION",
            emptyGridMessage: local!card.none & " If you searched, try another word.",
            pageSize: 10,
            columns: {
              a!gridColumn(
                label: "Project",
                width: "2X",
                sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName',
                value: a!richTextDisplayField(
                  value: {
                    a!richTextItem(
                      text: fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName'],
                      style: "STRONG",
                      link: a!recordLink(recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project', identifier: fv!identifier),
                      linkStyle: "STANDALONE"
                    ),
                    char(10),
                    a!richTextItem(text: a!defaultValue(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode'], "N/A"), color: cons!CDG_TXT_COLOR_BASE_DARK)
                  }
                )
              ),
              a!gridColumn(
                label: "Department",
                showWhen: not(a!isPageWidth("PHONE")),
                sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department',
                value: a!defaultValue(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department'], "N/A")
              ),
              a!gridColumn(
                label: "Due",
                sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate',
                value: if(a!isNullOrEmpty(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate']), "N/A", text(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate'], "mmm d, yyyy"))
              ),
              a!gridColumn(
                label: "Status",
                sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label',
                value: rule!CDG_StatusTag(
                  label: fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'],
                  tone: rule!CDG_SampleStatusTone(statusId: fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId']),
                  isSmall: true()
                )
              )
            }
          )
        }
      )
    }
  )
)
