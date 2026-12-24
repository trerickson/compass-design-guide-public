/* The pattern catalog and first page of the guide: every pattern with its object, when to use it, the states to try, what
to verify, and a live example. To add a pattern, add one entry to local!patterns. No inputs. */
a!localVariables(
  local!open: "",
  /* A project every example can open: the first one that is not complete, so that every action is offered. */
  local!sampleId: index(
    a!queryRecordType(
      recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
      fields: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id',
      filters: a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', operator: "=", value: cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID),
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 1, sort: a!sortInfo(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', ascending: true()))
    ).data['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id'],
    1,
    null
  ),
  local!patterns: {
    a!map(
      section: "PAGES", title: "List Page", name: "CDG_ListPagePattern", page: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{3159979f-f5eb-44be-9501-a1fba0c8a543}list-page', view: null, action: null,
      use: "The first page people open to find a record: search, a filter, one main action.",
      states: "Rows, no match, nothing yet, phone.",
      check: "Search for a word that is not there: the message says how to see more. Open the row menu with the keyboard."
    ),
    a!map(
      section: "PAGES", title: "Record Summary", name: "CDG_RecordSummaryPattern", page: null, view: "summary", action: null,
      use: "One record: where it stands, what you can do, the facts beside it. The only page with an Actions card.",
      states: "projectId of a draft, active, paused and complete project; an id that does not exist.",
      check: "Change the status: header, progress and banner follow without a reload."
    ),
    a!map(
      section: "PAGES", title: "Event History", name: "CDG_EventHistoryPattern", page: null, view: "_3qM1sQ", action: null,
      use: "Who changed what and when, newest first, with search.",
      states: "With events, without events, an id that does not exist.",
      check: "Save a change and find it here with your name and the reason."
    ),
    a!map(
      section: "PAGES", title: "Dashboard", name: "CDG_DashboardPattern", page: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{00104210-6099-4976-907e-980c567b3e7b}dashboard', view: null, action: null,
      use: "Numbers for somebody who decides: one filter, a row of figures, charts, what is due next.",
      states: "All departments, one department.",
      check: "Choose a department: figures, charts and list agree. Every chart has a text alternative."
    ),
    a!map(
      section: "FORMS", title: "Simple Form", name: "CDG_SimpleFormPattern", page: null, view: null, action: "STATUS",
      use: "Up to five fields about one record. Stays open and shows the answer of the save.",
      states: "previewCode: SAVED, VALIDATION_FAILED, CHANGED_MEANWHILE, NOT_CONFIRMED.",
      check: "Save without a reason: the field says what is missing and nothing typed is lost."
    ),
    a!map(
      section: "FORMS", title: "Edit Form", name: "CDG_EditFormPattern", page: null, view: null, action: "CREATE",
      use: "Six to fifteen fields. The same form creates and edits.",
      states: "projectId empty (create), of a project (edit), of one that does not exist.",
      check: "Use a code that exists: the banner names the problem, your answers stay."
    ),
    a!map(
      section: "FORMS", title: "Wizard", name: "CDG_WizardPattern", page: null, view: null, action: "WIZARD",
      use: "More than ten fields, or answers that depend on each other. Named steps, a draft and a review.",
      states: "startStep: 1, 2, 3, 4.",
      check: "Go back from the review: the answers are still there. A later step stays closed until the earlier ones are ready."
    ),
    a!map(
      section: "BLOCKS", title: "Quick Filter Cards", name: "CDG_QuickFilterCardsPattern", page: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{28987a3c-be87-45cf-885a-bd39fc31e5f8}work-queue', view: null, action: null,
      use: "A work list where people come back to the same three to five groups.",
      states: "Each card, a card with nothing in it.",
      check: "The number on a card equals the rows below. The chosen card has a check mark, not only a color."
    ),
    a!map(
      section: "BLOCKS", title: "Decision Form", name: "CDG_DecisionFormPattern", page: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{226474b2-08cc-4a99-87c3-db47038b070c}decision-form', view: null, action: null,
      use: "Approve, return or deny: the facts, the choice, what it does, the reason.",
      states: "state: READY, APPROVE, RETURN, DENY, DONE, NOT_ALLOWED.",
      check: "Deny asks for a reason, Approve does not. The effect is read out when the choice changes."
    ),
    a!map(
      section: "BLOCKS", title: "Guided Request", name: "CDG_GuidedRequestPattern", page: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{aff898ed-158a-4382-979e-a217b24bb52c}guided-request', view: null, action: null,
      use: "A request people make once a year: help beside the fields and a review before sending.",
      states: "state: READY, CONTRIBUTOR, REVIEW, DONE.",
      check: "Choose Contributor, then Reader: the team question goes away and its answer is cleared."
    ),
    a!map(
      section: "BLOCKS", title: "Team Roster", name: "CDG_TeamRosterPattern", page: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{d100bef2-6d5f-4abb-9d5d-81bb1ebe62f8}team-roster', view: null, action: null,
      use: "People in roles, with a limit for each role and one role per person.",
      states: "No changes, somebody added, moved, removed.",
      check: "Add the same person to a second role: the banner says they moved. The list of changes matches."
    ),
    a!map(
      section: "BLOCKS", title: "Attachment Upload", name: "CDG_AttachmentUploadPattern", page: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{60d29b88-f5e1-4c87-a51b-f076347baf8c}components', view: null, action: null,
      use: "One upload field that states and checks its types, number and size. Last card on the Components page.",
      states: "isRequired: true, false.",
      check: "Choose a file type that is not allowed: the message names the file."
    )
  },
  a!headerContentLayout(
    backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
    header: rule!CDG_PageHeader(
      title: "Pattern Catalog",
      subtitle: "Start every screen from one of these. All data is fictional.",
      actions: null,
      backLabel: null,
      backLink: null,
      userName: null
    ),
    contents: {
      rule!CDG_AlertBanner(
        type: "INFO",
        title: "This is a read-only guide",
        message: "Open an object in Designer, copy its expression into a new object with your own prefix, and follow the comment at its top. Never call a CDG object from your application, and never change one here.",
        announce: false()
      ),
      a!forEach(
        items: {
          a!map(id: "PAGES", title: "Pages", note: "Whole pages for finding, reading and watching records."),
          a!map(id: "FORMS", title: "Forms", note: "Forms that save through a process and show the answer without closing. They save fictional projects."),
          a!map(id: "BLOCKS", title: "Plug and Play", note: "Ready parts for common jobs. Give them your data and your process.")
        },
        expression: a!localVariables(
          local!section: fv!item,
          a!sectionLayout(
            label: local!section.title,
            labelHeadingTag: "H2",
            labelSize: "MEDIUM",
            labelColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
            contents: {
              a!richTextDisplayField(
                labelPosition: "COLLAPSED",
                value: a!richTextItem(text: local!section.note, color: cons!CDG_TXT_COLOR_BASE_DARK)
              ),
              a!cardGroupLayout(
                label: local!section.title,
                labelPosition: "COLLAPSED",
                cardWidth: "MEDIUM_PLUS",
                cardHeight: "AUTO",
                cards: a!flatten(
                  a!forEach(
                    items: local!patterns,
                    expression: if(
                      fv!item.section <> local!section.id,
                      {},
                      a!cardLayout(
                        padding: "STANDARD",
                        decorativeBarPosition: "TOP",
                        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
                        contents: {
                          a!headingField(text: fv!item.title, headingTag: "H3", size: "SMALL", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "NONE"),
                          a!richTextDisplayField(
                            labelPosition: "COLLAPSED",
                            value: {
                              a!richTextItem(text: fv!item.name, style: "STRONG", color: cons!CDG_TXT_COLOR_INK),
                              char(10),
                              a!richTextItem(text: fv!item.use, color: cons!CDG_TXT_COLOR_INK)
                            }
                          ),
                          if(
                            local!open = fv!item.name,
                            {
                              a!richTextDisplayField(label: "States to try", value: fv!item.states),
                              a!richTextDisplayField(label: "Verify", value: fv!item.check)
                            },
                            {}
                          ),
                          a!richTextDisplayField(
                            labelPosition: "COLLAPSED",
                            marginBelow: if(a!isNullOrEmpty(fv!item.action), "NONE", "LESS"),
                            value: {
                              if(
                                a!isNotNullOrEmpty(fv!item.action),
                                {},
                                {
                                  a!richTextItem(
                                    text: "See it live",
                                    linkStyle: "STANDALONE",
                                    style: "STRONG",
                                    link: if(
                                      a!isNotNullOrEmpty(fv!item.view),
                                      a!recordLink(
                                        label: "See " & fv!item.title & " live",
                                        recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
                                        identifier: local!sampleId,
                                        dashboard: fv!item.view
                                      ),
                                      a!safeLink(
                                        label: "See " & fv!item.title & " live",
                                        uri: a!urlForSite(sitePage: fv!item.page),
                                        openLinkIn: "SAME_TAB"
                                      )
                                    )
                                  ),
                                  "   ·   "
                                }
                              ),
                              a!richTextItem(
                                text: if(local!open = fv!item.name, "Hide details", "States and checks"),
                                linkStyle: "STANDALONE",
                                link: a!dynamicLink(
                                  label: if(local!open = fv!item.name, "Hide the details of ", "Show states and checks of ") & fv!item.title,
                                  value: if(local!open = fv!item.name, "", fv!item.name),
                                  saveInto: local!open
                                )
                              )
                            }
                          ),
                          if(
                            a!isNullOrEmpty(fv!item.action),
                            {},
                            a!recordActionField(
                              style: "LINKS",
                              display: "LABEL_AND_ICON",
                              openActionsIn: "DIALOG",
                              actions: a!match(
                                value: fv!item.action,
                                equals: "STATUS",
                                then: a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{8aa48cb8-5b86-44ee-b24f-80532b36c949}changeStatus', identifier: local!sampleId),
                                equals: "CREATE",
                                then: {
                                  a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{cee22656-ed19-424a-8090-e3a2ff05d506}createProject'),
                                  a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{1c6ff91c-394f-4214-923f-8464b5797b98}editDetails', identifier: local!sampleId)
                                },
                                default: a!recordActionItem(action: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.actions.{1d9669e1-8f2c-4dc7-b90c-d0fc135dab1e}createStepByStep')
                              )
                            )
                          )
                        }
                      )
                    )
                  )
                )
              )
            }
          )
        )
      ),
      a!columnsLayout(
        stackWhen: {"PHONE", "TABLET_PORTRAIT"},
        columns: {
          a!columnLayout(
            contents: a!cardLayout(
              padding: "STANDARD",
              decorativeBarPosition: "TOP",
              decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
              contents: {
                a!headingField(text: "Shared Foundations", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
                a!richTextDisplayField(
                  labelPosition: "COLLAPSED",
                  value: a!richTextBulletedList(
                    items: {
                      a!richTextListItem(
                        text: a!richTextItem(
                          text: "Colors: copy the palette constants first",
                          linkStyle: "STANDALONE",
                          link: a!safeLink(label: "Open Colors", uri: a!urlForSite(sitePage: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{04919901-3b6c-4c43-b96c-d69eb2fddac1}colors'), openLinkIn: "SAME_TAB")
                        )
                      ),
                      a!richTextListItem(
                        text: a!richTextItem(
                          text: "Components: then the six components",
                          linkStyle: "STANDALONE",
                          link: a!safeLink(label: "Open Components", uri: a!urlForSite(sitePage: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{60d29b88-f5e1-4c87-a51b-f076347baf8c}components'), openLinkIn: "SAME_TAB")
                        )
                      ),
                      "Headings in Title Case, everything else in sentence case",
                      "One solid button on the right; Back and Cancel outlined",
                      "Interfaces never write: a process saves and answers"
                    }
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
                a!headingField(text: "Accessibility", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
                a!richTextDisplayField(
                  labelPosition: "COLLAPSED",
                  value: a!richTextBulletedList(
                    items: {
                      "Section 508 applies. A copied pattern is a start, not proof: test your own screen",
                      "Color is never the only sign: add a word, an icon or a check mark",
                      "Every field has a label; every message says how to put the problem right",
                      "Go through the whole task with the keyboard: order, dialogs, errors, Cancel",
                      "Check text at 200 percent, a width of 320 pixels and a visible focus"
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
)
