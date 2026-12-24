/* RECORD SUMMARY. The first page of one record: what it is, where it stands, what you can do, and the facts beside it.
WHEN TO USE: the summary view of every record type that people open.
INPUTS: projectId.
REPLACE WHEN COPYING: the CDG_ prefix, the read rule, the header rule, the actions, the cards and all texts.
KNOWN TRAPS: the Actions card belongs on summary pages only; every other page has its actions in the header. Hide
Appian's record header, News and Related Actions on the record type. Read the record again after an action
(refreshAfter). Read-only text here, never disabled fields. An empty value shows N/A. */
a!localVariables(
  local!project: a!refreshVariable(
    value: rule!CDG_GetSampleProject(projectId: ri!projectId),
    refreshAfter: "RECORD_ACTION"
  ),
  local!statusId: tointeger(a!defaultValue(index(local!project, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', null), 0)),
  local!isPaused: local!statusId = cons!CDG_INT_SAMPLE_STATUS_PAUSED_ID,
  local!isComplete: local!statusId = cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID,
  if(
    a!isNullOrEmpty(local!project),
    rule!CDG_SampleProjectMissing(),
    a!headerContentLayout(
      backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
      header: rule!CDG_SampleProjectHeader(project: local!project, currentView: "SUMMARY"),
      contents: {
        if(
          local!isPaused,
          rule!CDG_AlertBanner(
            type: "WARNING",
            title: "This project is paused",
            message: concat(
              "No work is planned until it is active again.",
              if(
                a!isNullOrEmpty(local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{0fd76e3f-f365-47f5-bcc0-083d0edf9a44}statusReason']),
                "",
                concat(char(10), "Reason: ", local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{0fd76e3f-f365-47f5-bcc0-083d0edf9a44}statusReason'])
              )
            ),
            announce: false()
          ),
          {}
        ),
        a!columnsLayout(
          stackWhen: {"PHONE", "TABLET_PORTRAIT"},
          spacing: "STANDARD",
          columns: {
            a!columnLayout(
              width: "4X",
              contents: {
                a!cardLayout(
                  padding: "STANDARD",
                  marginBelow: "STANDARD",
                  decorativeBarPosition: "TOP",
                  decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                  contents: {
                    a!headingField(text: "Progress", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "LESS"),
                    rule!CDG_StepIndicator(
                      steps: {"Draft", if(local!isPaused, "Paused", "Active"), "Complete"},
                      activeIndex: if(local!statusId = cons!CDG_INT_SAMPLE_STATUS_DRAFT_ID, 1, 2),
                      isComplete: local!isComplete,
                      isCompact: false()
                    )
                  }
                ),
                a!cardLayout(
                  padding: "STANDARD",
                  marginBelow: "STANDARD",
                  decorativeBarPosition: "TOP",
                  decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                  contents: {
                    a!headingField(text: "Project Overview", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "LESS"),
                    a!richTextDisplayField(
                      labelPosition: "COLLAPSED",
                      marginBelow: "NONE",
                      value: a!richTextItem(
                        text: a!defaultValue(local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{a49dd1b8-3565-4e91-90c9-26d67c5239c7}description'], "No description has been written yet."),
                        color: if(
                          a!isNullOrEmpty(local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{a49dd1b8-3565-4e91-90c9-26d67c5239c7}description']),
                          cons!CDG_TXT_COLOR_BASE_DARK,
                          cons!CDG_TXT_COLOR_INK
                        )
                      )
                    )
                  }
                ),
                a!cardLayout(
                  padding: "STANDARD",
                  decorativeBarPosition: "TOP",
                  decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                  contents: {
                    a!headingField(text: "Details", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "LESS"),
                    a!forEach(
                      items: {
                        a!map(label: "Code", value: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode'], hint: "The short name people use for this project."),
                        a!map(label: "Department", value: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department'], hint: null),
                        a!map(label: "Project lead", value: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{6e699a82-054b-4674-9763-92f454465501}leadName'], hint: "The person to ask.")
                      },
                      expression: a!richTextDisplayField(
                        label: fv!item.label,
                        labelPosition: "ADJACENT",
                        marginBelow: if(fv!isLast, "NONE", "STANDARD"),
                        value: {
                          a!richTextItem(text: a!defaultValue(fv!item.value, "N/A"), style: "STRONG", color: cons!CDG_TXT_COLOR_INK),
                          if(
                            a!isNullOrEmpty(fv!item.hint),
                            {},
                            {char(10), a!richTextItem(text: fv!item.hint, size: "SMALL", color: cons!CDG_TXT_COLOR_BASE_DARK)}
                          )
                        }
                      )
                    )
                  }
                )
              }
            ),
            a!columnLayout(
              width: "2X",
              contents: {
                /* Edit Details hides itself on a complete project (visibility on the record action). If every action can be
                   hidden, hide the card with the same rule, or an empty card stays. */
                a!cardLayout(
                  padding: "STANDARD",
                  marginBelow: "STANDARD",
                  decorativeBarPosition: "TOP",
                  decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                  contents: {
                    a!headingField(text: "Actions", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "LESS"),
                    a!recordActionField(
                      style: "SIDEBAR",
                      display: "LABEL_AND_ICON",
                      align: "START",
                      openActionsIn: "DIALOG",
                      actions: {
                        a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{1c6ff91c-394f-4214-923f-8464b5797b98}editDetails', identifier: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id']),
                        a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{8aa48cb8-5b86-44ee-b24f-80532b36c949}changeStatus', identifier: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id'])
                      }
                    )
                  }
                ),
                a!cardLayout(
                  padding: "STANDARD",
                  decorativeBarPosition: "TOP",
                  decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                  contents: {
                    a!headingField(text: "At a Glance", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "LESS"),
                    a!forEach(
                      items: {
                        a!map(icon: "calendar", label: "Due", on: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate'], by: null),
                        a!map(icon: "calendar-plus-o", label: "Created", on: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{4849de0f-5de6-429c-82ee-4457354b9522}createdOn'], by: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{cfbff7a6-e75c-4c14-98ff-e5518760ffe0}createdBy']),
                        a!map(icon: "pencil", label: "Last changed", on: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{57611363-09ef-46c1-bf7c-3c514782c080}modifiedOn'], by: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{a7243cd7-5dce-4c12-ac6e-e4d368ecc44a}modifiedBy'])
                      },
                      expression: a!sideBySideLayout(
                        alignVertical: "TOP",
                        spacing: "SPARSE",
                        marginBelow: if(fv!isLast, "NONE", "STANDARD"),
                        items: {
                          a!sideBySideItem(
                            width: "MINIMIZE",
                            item: a!richTextDisplayField(
                              labelPosition: "COLLAPSED",
                              value: a!richTextIcon(icon: fv!item.icon, altText: "", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, size: "MEDIUM")
                            )
                          ),
                          a!sideBySideItem(
                            item: a!richTextDisplayField(
                              labelPosition: "COLLAPSED",
                              value: {
                                a!richTextItem(text: fv!item.label, size: "SMALL", color: cons!CDG_TXT_COLOR_BASE_DARK),
                                char(10),
                                a!richTextItem(
                                  text: if(a!isNullOrEmpty(fv!item.on), "N/A", text(fv!item.on, "mmm d, yyyy")),
                                  style: "STRONG"
                                ),
                                if(
                                  a!isNullOrEmpty(fv!item.by),
                                  {},
                                  " by " & user(fv!item.by, "firstName") & " " & user(fv!item.by, "lastName")
                                )
                              }
                            )
                          )
                        }
                      )
                    )
                  }
                )
              }
            )
          }
        )
      }
    )
  )
)
