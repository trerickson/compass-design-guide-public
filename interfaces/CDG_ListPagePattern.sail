/* LIST PAGE. The directory of one record type: header with the main action, a searchable grid, a way into each record.
WHEN TO USE: the first page people open to find a record. For work that people pick by group, see CDG_QuickFilterCardsPattern.
INPUTS: none.
REPLACE WHEN COPYING: the CDG_ prefix, the record type, its actions, its user filter, the columns and all texts.
KNOWN TRAPS: record security decides which rows appear; never filter by person here. "Nothing yet" is a message in place
of the grid, "no match" is the grid's own message. Reading a related field outside a query row fails, so list every field
you show in recordData. Saved test cases can fail on grids with user filters: check this page on the site. The menu icon
shows even when every action in it is hidden. On phones only the name and the status stay. */
a!localVariables(
  local!projectCount: a!refreshVariable(
    value: a!queryRecordType(
      recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
      fields: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id',
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 1),
      fetchTotalCount: true()
    ).totalCount,
    refreshAfter: "RECORD_ACTION"
  ),
  local!isPhone: a!isPageWidth({"PHONE"}),
  a!headerContentLayout(
    backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
    header: rule!CDG_PageHeader(
      title: "Projects",
      subtitle: "Every project you may see. Open one to see its details and history.",
      actions: a!recordActionField(
        actions: {
          a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{1d9669e1-8f2c-4dc7-b90c-d0fc135dab1e}createStepByStep'),
          a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{cee22656-ed19-424a-8090-e3a2ff05d506}createProject')
        },
        align: "END",
        style: "TOOLBAR_PRIMARY",
        display: "LABEL_AND_ICON",
        openActionsIn: "DIALOG"
      ),
      backLabel: null,
      backLink: null,
      userName: null
    ),
    contents: a!cardLayout(
      padding: "STANDARD",
      decorativeBarPosition: "TOP",
      decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
      contents: if(
        a!defaultValue(local!projectCount, 0) = 0,
        rule!CDG_EmptyState(
          icon: "folder-open-o",
          title: "No projects yet.",
          message: "Create the first one with Create Project, top right.",
          links: null
        ),
        a!gridField(
          label: "Projects",
          labelPosition: "COLLAPSED",
          rowHeader: 2,
          data: a!recordData(
            recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
            fields: {
              'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName',
              'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode',
              'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department',
              'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{6e699a82-054b-4674-9763-92f454465501}leadName',
              'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate',
              'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId',
              'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'
            }
          ),
          initialSorts: a!sortInfo(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName', ascending: true()),
          showSearchBox: true(),
          userFilters: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.filters.{c7efdb79-239d-46fd-af73-628eaffed81a}Status',
          refreshAfter: "RECORD_ACTION",
          emptyGridMessage: "No projects match your search and filters. Clear the search or a filter to see more.",
          pageSize: 10,
          columns: {
            a!gridColumn(
              label: "Code",
              width: "NARROW",
              showWhen: not(local!isPhone),
              sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode',
              value: a!tagField(
                labelPosition: "COLLAPSED",
                tags: a!tagItem(
                  text: left(a!defaultValue(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode'], "N/A"), 4),
                  backgroundColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                  textColor: cons!CDG_TXT_COLOR_WHITE
                )
              )
            ),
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
                  a!richTextItem(
                    text: a!defaultValue(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department'], "N/A"),
                    color: cons!CDG_TXT_COLOR_BASE_DARK
                  )
                }
              )
            ),
            a!gridColumn(
              label: "Status",
              sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label',
              value: rule!CDG_StatusTag(
                label: fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'],
                tone: rule!CDG_SampleStatusTone(statusId: fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId']),
                isSmall: true()
              )
            ),
            a!gridColumn(
              label: "Lead",
              showWhen: not(local!isPhone),
              sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{6e699a82-054b-4674-9763-92f454465501}leadName',
              value: a!defaultValue(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{6e699a82-054b-4674-9763-92f454465501}leadName'], "N/A")
            ),
            /* The date keeps its own color; the word says it is late, so color is never the only sign. */
            a!gridColumn(
              label: "Due",
              showWhen: not(local!isPhone),
              sortField: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate',
              value: if(
                a!isNullOrEmpty(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate']),
                "N/A",
                a!richTextDisplayField(
                  value: {
                    text(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate'], "mmm d, yyyy"),
                    if(
                      and(
                        fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate'] < today(),
                        tointeger(a!defaultValue(fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId'], 0)) <> cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID
                      ),
                      {char(10), a!richTextItem(text: "Overdue", style: "STRONG", color: cons!CDG_TXT_COLOR_ERROR)},
                      {}
                    )
                  }
                )
              )
            ),
            a!gridColumn(
              label: "Actions",
              align: "END",
              width: "NARROW",
              showWhen: not(local!isPhone),
              value: a!recordActionField(
                style: "MENU_ICON",
                align: "END",
                openActionsIn: "DIALOG",
                accessibilityText: "Actions for " & fv!row['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName'],
                actions: {
                  a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{1c6ff91c-394f-4214-923f-8464b5797b98}editDetails', identifier: fv!identifier),
                  a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{8aa48cb8-5b86-44ee-b24f-80532b36c949}changeStatus', identifier: fv!identifier)
                }
              )
            )
          }
        )
      )
    )
  )
)
