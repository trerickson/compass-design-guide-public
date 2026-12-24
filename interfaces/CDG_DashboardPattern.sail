/* DASHBOARD. The numbers of one area, for somebody who decides: a filter, a row of figures, charts, and what needs action.
WHEN TO USE: when people compare or watch totals. To find one record, use CDG_ListPagePattern.
INPUTS: none.
REPLACE WHEN COPYING: the CDG_ prefix, the record type, the measures, the filter and all texts.
KNOWN TRAPS: let the database count (a!aggregationFields), never load rows to count them. One filter row drives every
figure, or the numbers disagree. Every figure says what it counts. Charts need a text alternative and a legend or labels,
never color alone. A dropdown
choice value may not be empty, so "all" has a value of its own. A chart with no data becomes an empty state. The header is not fixed on phones: it would fill the screen. */
a!localVariables(
  local!department: "ALL",
  local!departmentFilter: if(
    local!department = "ALL",
    {},
    a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department', operator: "=", value: local!department)
  ),
  local!openFilter: a!queryFilter(
    field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId',
    operator: "<>",
    value: cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID
  ),
  /* One row per status, with everything the figures and the first chart need. */
  local!byStatus: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
      fields: a!aggregationFields(
        groupings: {
          a!grouping(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', alias: "statusId"),
          a!grouping(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label', alias: "statusLabel")
        },
        measures: {
          a!measure(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', function: "COUNT", alias: "projectCount"),
          a!measure(
            field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id',
            function: "COUNT",
            alias: "overdueCount",
            filters: a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate', operator: "<", value: today())
          )
        }
      ),
      filters: local!departmentFilter,
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 50, sort: a!sortInfo(field: "statusId", ascending: true()))
    ).data,
    refreshAfter: "RECORD_ACTION"
  ),
  local!byDepartment: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
      fields: a!aggregationFields(
        groupings: a!grouping(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department', alias: "department"),
        measures: a!measure(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', function: "COUNT", alias: "projectCount")
      ),
      filters: {local!openFilter, local!departmentFilter},
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 50, sort: a!sortInfo(field: "projectCount", ascending: false()))
    ).data,
    refreshAfter: "RECORD_ACTION"
  ),
  local!total: sum(tointeger({0, index(local!byStatus, "projectCount", {})})),
  local!count: a!forEach(
    items: {
      cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID,
      cons!CDG_INT_SAMPLE_STATUS_PAUSED_ID,
      cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID
    },
    expression: a!localVariables(
      local!id: fv!item,
      sum(
        tointeger(
          {
            0,
            a!forEach(
              items: local!byStatus,
              expression: if(tointeger(fv!item.statusId) = local!id, fv!item.projectCount, 0)
            )
          }
        )
      )
    )
  ),
  local!overdueCount: sum(
    tointeger(
      {
        0,
        a!forEach(
          items: local!byStatus,
          expression: if(tointeger(fv!item.statusId) = cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID, 0, fv!item.overdueCount)
        )
      }
    )
  ),
  a!headerContentLayout(
    backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
    isHeaderFixed: not(a!isPageWidth("PHONE")),
    header: {
      rule!CDG_PageHeader(
        title: "Insights",
        subtitle: "How many projects there are, where they stand and which ones need attention.",
        actions: null,
        backLabel: null,
        backLink: null,
        userName: null
      ),
      a!cardLayout(
        shape: "SQUARED",
        showBorder: false(),
        padding: "STANDARD",
        marginBelow: "NONE",
        contents: a!columnsLayout(
          stackWhen: {"PHONE"},
          columns: {
            a!columnLayout(
              width: "MEDIUM",
              contents: a!dropdownField(
                label: "Department",
                choiceLabels: touniformstring({"All departments", cons!CDG_TXT_SAMPLE_DEPARTMENTS}),
                choiceValues: touniformstring({"ALL", cons!CDG_TXT_SAMPLE_DEPARTMENTS}),
                value: local!department,
                saveInto: local!department
              )
            ),
            a!columnLayout()
          }
        )
      )
    },
    contents: {
      a!columnsLayout(
        marginBelow: "STANDARD",
        stackWhen: {"PHONE", "TABLET_PORTRAIT"},
        columns: a!forEach(
          items: {
            a!map(label: "Active", value: local!count[1], hint: "of " & local!total & " projects", color: cons!CDG_TXT_COLOR_PRIMARY),
            a!map(label: "Paused", value: local!count[2], hint: "waiting to go on", color: cons!CDG_TXT_COLOR_ACCENT_WARM),
            a!map(label: "Complete", value: local!count[3], hint: "since the start", color: cons!CDG_TXT_COLOR_SUCCESS),
            a!map(label: "Overdue", value: local!overdueCount, hint: "past the due date, not complete", color: cons!CDG_TXT_COLOR_ERROR)
          },
          expression: a!columnLayout(
            contents: a!cardLayout(
              padding: "STANDARD",
              decorativeBarPosition: "TOP",
              decorativeBarColor: fv!item.color,
              accessibilityText: fv!item.label & ": " & fv!item.value & ", " & fv!item.hint,
              contents: a!richTextDisplayField(
                labelPosition: "COLLAPSED",
                marginBelow: "NONE",
                value: {
                  a!richTextItem(text: fv!item.label, size: "SMALL", color: cons!CDG_TXT_COLOR_BASE_DARK),
                  char(10),
                  a!richTextItem(text: text(fv!item.value, "#,##0"), size: "LARGE", style: "STRONG", color: cons!CDG_TXT_COLOR_INK),
                  char(10),
                  a!richTextItem(text: fv!item.hint, size: "SMALL", color: cons!CDG_TXT_COLOR_BASE_DARK)
                }
              )
            )
          )
        )
      ),
      a!columnsLayout(
        marginBelow: "STANDARD",
        stackWhen: {"PHONE", "TABLET_PORTRAIT"},
        columns: {
          a!columnLayout(
            contents: a!cardLayout(
              padding: "STANDARD",
              decorativeBarPosition: "TOP",
              decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
              contents: {
                a!headingField(text: "Projects by Status", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "NONE"),
                a!richTextDisplayField(
                  labelPosition: "COLLAPSED",
                  value: a!richTextItem(text: "All projects, complete ones included.", color: cons!CDG_TXT_COLOR_BASE_DARK)
                ),
                if(
                  local!total = 0,
                  rule!CDG_EmptyState(
                    icon: "pie-chart",
                    title: "No projects in this department yet.",
                    message: "The chart fills in when the first one is created.",
                    links: null
                  ),
                  a!pieChartField(
                    label: "Projects by Status",
                    labelPosition: "COLLAPSED",
                    series: a!forEach(
                      items: local!byStatus,
                      expression: a!chartSeries(
                        label: fv!item.statusLabel,
                        data: fv!item.projectCount,
                        color: a!match(
                          value: tointeger(fv!item.statusId),
                          equals: cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID,
                          then: cons!CDG_TXT_COLOR_PRIMARY,
                          equals: cons!CDG_INT_SAMPLE_STATUS_PAUSED_ID,
                          then: cons!CDG_TXT_COLOR_ACCENT_WARM,
                          equals: cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID,
                          then: cons!CDG_TXT_COLOR_SUCCESS,
                          default: cons!CDG_TXT_COLOR_BASE_DARK
                        )
                      )
                    ),
                    style: "DONUT",
                    seriesLabelStyle: "LEGEND",
                    showDataLabels: true(),
                    height: "MEDIUM",
                    accessibilityText: joinarray(
                      a!forEach(items: local!byStatus, expression: fv!item.projectCount & " " & fv!item.statusLabel),
                      ", "
                    )
                  )
                )
              }
            )
          ),
          a!columnLayout(
            contents: a!cardLayout(
              padding: "STANDARD",
              decorativeBarPosition: "TOP",
              decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
              contents: {
                a!headingField(text: "Open Projects by Department", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "NONE"),
                a!richTextDisplayField(
                  labelPosition: "COLLAPSED",
                  value: a!richTextItem(text: "Drafts, active and paused projects. Most first.", color: cons!CDG_TXT_COLOR_BASE_DARK)
                ),
                if(
                  a!isNullOrEmpty(local!byDepartment),
                  rule!CDG_EmptyState(
                    icon: "bar-chart",
                    title: "No open projects in this department.",
                    message: "Choose another department, or all of them.",
                    links: null
                  ),
                  a!barChartField(
                    label: "Open Projects by Department",
                    labelPosition: "COLLAPSED",
                    categories: a!forEach(items: local!byDepartment, expression: a!defaultValue(fv!item.department, "N/A")),
                    series: a!chartSeries(
                      label: "Open projects",
                      data: a!forEach(items: local!byDepartment, expression: fv!item.projectCount),
                      color: cons!CDG_TXT_COLOR_PRIMARY
                    ),
                    showLegend: false(),
                    showDataLabels: true(),
                    allowDecimalAxisLabels: false(),
                    height: "MEDIUM",
                    accessibilityText: joinarray(
                      a!forEach(items: local!byDepartment, expression: fv!item.department & " " & fv!item.projectCount),
                      ", "
                    )
                  )
                )
              }
            )
          )
        }
      ),
      a!cardLayout(
        padding: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: {
          a!headingField(text: "Due Next", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "NONE"),
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: a!richTextItem(text: "Open projects, the earliest due date first.", color: cons!CDG_TXT_COLOR_BASE_DARK)
          ),
          a!gridField(
            label: "Open projects by due date",
            labelPosition: "COLLAPSED",
            rowHeader: 1,
            data: a!recordData(
              recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
              fields: {'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'},
              filters: a!queryLogicalExpression(operator: "AND", filters: {local!openFilter, local!departmentFilter})
            ),
            initialSorts: a!sortInfo(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate', ascending: true()),
            showSearchBox: false(),
            refreshAfter: "RECORD_ACTION",
            emptyGridMessage: "No open projects in this department.",
            pageSize: 5,
            columns: {
              a!gridColumn(
                label: "Project",
                sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName',
                value: a!richTextDisplayField(
                  value: a!richTextItem(
                    text: fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName'],
                    link: a!recordLink(recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project', identifier: fv!identifier),
                    linkStyle: "STANDALONE"
                  )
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
