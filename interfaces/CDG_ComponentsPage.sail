/* The guide's page of components: each one live in its states, with its object name and when to use it. No inputs. */
a!localVariables(
  local!attachments: null,
  a!headerContentLayout(
    backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
    header: rule!CDG_PageHeader(
      title: "Components",
      subtitle: "Small parts that every page shares. Open the object in Designer and copy it into your application.",
      actions: null,
      backLabel: null,
      backLink: null,
      userName: null
    ),
    contents: a!forEach(
      items: {
        a!map(id: 1, title: "Page Header", name: "CDG_PageHeader", use: "The top of every page: one title, one line below it, the main action on the right. This page uses it. On a page below another one it also has a way back."),
        a!map(id: 2, title: "Record Header", name: "CDG_RecordHeader", use: "The top of every view of a record, with a way back and tabs; on a form about the record, only the card."),
        a!map(id: 3, title: "Status Tag", name: "CDG_StatusTag", use: "A status, always with its word. Each tone has one meaning in every application."),
        a!map(id: 4, title: "Alert Banner", name: "CDG_AlertBanner", use: "Something people must know on this page. After a save it is also read out by a screen reader."),
        a!map(id: 5, title: "Step Indicator", name: "CDG_StepIndicator", use: "Where a form or a record is in its steps. Up to six steps."),
        a!map(id: 6, title: "Empty State", name: "CDG_EmptyState", use: "In place of an empty list: what will be here, and what to do. Nothing yet and no match are two different messages."),
        a!map(id: 7, title: "Attachment Upload", name: "CDG_AttachmentUploadPattern", use: "One upload field that states and checks its limits. Files chosen here are not kept.")
      },
      expression: a!cardLayout(
        padding: "STANDARD",
        marginBelow: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: {
          a!headingField(text: fv!item.title, headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "NONE"),
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: {
              a!richTextItem(text: fv!item.name, style: "STRONG", color: cons!CDG_TXT_COLOR_INK),
              char(10),
              a!richTextItem(text: fv!item.use, color: cons!CDG_TXT_COLOR_BASE_DARK)
            }
          ),
          a!match(
            value: fv!item.id,
            equals: 1,
            then: {},
            equals: 2,
            then: rule!CDG_RecordHeader(
              code: "RDIG",
              name: "Records Digitization",
              subtitle: "RDIG",
              statusLabel: "Active",
              statusTone: "ACTIVE",
              isPage: false()
            ),
            equals: 3,
            then: a!columnsLayout(
              stackWhen: {"PHONE"},
              columns: a!forEach(
                items: {
                  a!map(label: "Draft", tone: "NEW"),
                  a!map(label: "Active", tone: "ACTIVE"),
                  a!map(label: "In progress", tone: "IN_PROGRESS"),
                  a!map(label: "Needs attention", tone: "ATTENTION"),
                  a!map(label: "Complete", tone: "DONE"),
                  a!map(label: "Failed", tone: "ERROR"),
                  a!map(label: "Archived", tone: "NEUTRAL")
                },
                expression: a!columnLayout(
                  contents: {
                    rule!CDG_StatusTag(label: fv!item.label, tone: fv!item.tone, isSmall: false()),
                    a!richTextDisplayField(
                      labelPosition: "COLLAPSED",
                      value: a!richTextItem(text: fv!item.tone, size: "SMALL", color: cons!CDG_TXT_COLOR_BASE_DARK)
                    )
                  }
                )
              )
            ),
            equals: 4,
            then: a!forEach(
              items: {
                a!map(type: "INFO", title: "Good to know", message: "Type INFO. Something that helps, but needs no action."),
                a!map(type: "SUCCESS", title: "Changes saved", message: "Type SUCCESS. The answer to a save that worked."),
                a!map(type: "WARNING", title: "Somebody changed this project meanwhile", message: "Type WARNING. Something to look at before going on."),
                a!map(type: "ERROR", title: "Nothing was saved", message: "Type ERROR. What went wrong and how to put it right.")
              },
              expression: rule!CDG_AlertBanner(type: fv!item.type, title: fv!item.title, message: fv!item.message, announce: false())
            ),
            equals: 5,
            then: {
              rule!CDG_StepIndicator(steps: {"Details", "People and Dates", "Background", "Review"}, activeIndex: 2, isComplete: false(), isCompact: false()),
              rule!CDG_StepIndicator(steps: {"Draft", "Active", "Complete"}, activeIndex: 3, isComplete: true(), isCompact: true())
            },
            equals: 6,
            then: rule!CDG_EmptyState(
              icon: "folder-open-o",
              title: "No projects yet.",
              message: "Create the first one with Create Project, top right.",
              links: null
            ),
            default: rule!CDG_AttachmentUploadPattern(attachments: local!attachments, isRequired: false())
          )
        }
      )
    )
  )
)
