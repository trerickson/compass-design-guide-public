/* GUIDED REQUEST. A request form for people who do it once a year: help beside the fields, follow-up questions only when
they are needed, and a review before sending.
WHEN TO USE: requests from people outside your team. For people who fill it in daily, use CDG_EditFormPattern.
INPUTS: state, only for looking at one state: READY, CONTRIBUTOR, REVIEW, DONE. Remove it when copying.
REPLACE WHEN COPYING: the CDG_ prefix, the roles, fields and help texts, and the saveInto of Send request: start your process as
CDG_SimpleFormPattern does. All data is fictional.
KNOWN TRAPS: changing an answer that others depend on clears them, or a hidden answer is sent. The help column goes below
the fields on phones. The review shows the same words as the fields. */
a!localVariables(
  local!state: a!defaultValue(ri!state, "READY"),
  local!isReview: local!state = "REVIEW",
  local!isDone: local!state = "DONE",
  local!role: a!match(value: local!state, equals: "CONTRIBUTOR", then: "Contributor", equals: "REVIEW", then: "Reader", default: null),
  local!team: "",
  local!period: "30 days",
  local!reason: if(local!isReview, "Prepare the quarterly readiness report.", ""),
  local!isContributor: a!defaultValue(local!role, "") = "Contributor",
  a!formLayout(
    titleBar: a!headerTemplateSimple(
      title: "Request Access",
      secondaryText: "It takes about two minutes. You see your answers again before you send them.",
      titleColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER
    ),
    contentsWidth: "WIDE",
    focusOnFirstInput: false(),
    contents: {
      a!cardLayout(
        padding: "STANDARD",
        marginBelow: "STANDARD",
        contents: rule!CDG_StepIndicator(
          steps: {"Your answers", "Review", "Sent"},
          activeIndex: if(local!isReview, 2, 1),
          isComplete: local!isDone,
          isCompact: false()
        )
      ),
      if(
        local!isDone,
        rule!CDG_AlertBanner(
          type: "SUCCESS",
          title: "Request sent",
          message: "In a copy, say who decides, by when, and where to follow the request. This sample sends nothing.",
          announce: true()
        ),
        {}
      ),
      a!columnsLayout(
        showWhen: not(local!isDone),
        stackWhen: {"PHONE", "TABLET_PORTRAIT"},
        columns: {
          a!columnLayout(
            width: "2X",
            contents: a!cardLayout(
              padding: "STANDARD",
              decorativeBarPosition: "TOP",
              decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
              contents: {
                a!headingField(
                  text: if(local!isReview, "Review Your Request", "Access Details"),
                  headingTag: "H2",
                  size: "MEDIUM",
                  color: cons!CDG_TXT_COLOR_PRIMARY_DARKER
                ),
                if(
                  local!isReview,
                  a!forEach(
                    items: a!flatten(
                      {
                        a!map(label: "Role", value: local!role),
                        if(local!isContributor, a!map(label: "Responsible team", value: local!team), {}),
                        a!map(label: "For how long", value: local!period),
                        a!map(label: "Why you need it", value: local!reason)
                      }
                    ),
                    expression: a!richTextDisplayField(
                      label: fv!item.label,
                      labelPosition: "ADJACENT",
                      value: a!richTextItem(text: a!defaultValue(fv!item.value, "N/A"), color: cons!CDG_TXT_COLOR_INK)
                    )
                  ),
                  {
                    a!richTextDisplayField(
                      labelPosition: "COLLAPSED",
                      value: a!richTextItem(text: "Required fields are marked with an asterisk (*).", color: cons!CDG_TXT_COLOR_BASE_DARK)
                    ),
                    a!radioButtonField(
                      label: "Role",
                      required: true(),
                      requiredMessage: "Choose a role.",
                      choiceStyle: "CARDS",
                      choiceLayout: "STACKED",
                      choiceLabels: {"Reader: open and download reports", "Contributor: also change reports for one team"},
                      choiceValues: {"Reader", "Contributor"},
                      value: local!role,
                      saveInto: {
                        local!role,
                        a!save(local!team, if(save!value = "Contributor", local!team, ""))
                      }
                    ),
                    a!textField(
                      label: "Responsible team",
                      instructions: "The team whose reports you will change.",
                      required: true(),
                      requiredMessage: "Enter the team whose reports you will change.",
                      showWhen: local!isContributor,
                      characterLimit: 100,
                      value: local!team,
                      saveInto: local!team
                    ),
                    a!radioButtonField(
                      label: "For how long",
                      required: true(),
                      requiredMessage: "Choose a period.",
                      choiceStyle: "CARDS",
                      choiceLayout: "COMPACT",
                      choiceLabels: {"30 days", "60 days", "90 days"},
                      choiceValues: {"30 days", "60 days", "90 days"},
                      value: local!period,
                      saveInto: local!period
                    ),
                    a!paragraphField(
                      label: "Why you need it",
                      required: true(),
                      requiredMessage: "Enter why you need this access.",
                      characterLimit: 250,
                      showCharacterCount: true(),
                      value: local!reason,
                      saveInto: local!reason
                    )
                  }
                )
              }
            )
          ),
          a!columnLayout(
            width: "1X",
            contents: a!cardLayout(
              padding: "STANDARD",
              style: cons!CDG_TXT_COLOR_SURFACE_TINT,
              contents: {
                a!headingField(text: "Help", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
                a!richTextDisplayField(
                  labelPosition: "COLLAPSED",
                  value: a!match(
                    value: a!defaultValue(local!role, ""),
                    equals: "Contributor",
                    then: "Contributors change reports for one team, so the team's lead is asked too.",
                    equals: "Reader",
                    then: "Readers open every report but change none. Most people need this role.",
                    default: "Choose the smallest role that lets you do your work. You can ask for more later."
                  )
                ),
                a!sectionLayout(
                  label: "How long should I ask for?",
                  labelHeadingTag: "H3",
                  labelSize: "SMALL",
                  isCollapsible: true(),
                  isInitiallyCollapsed: true(),
                  contents: a!richTextDisplayField(
                    labelPosition: "COLLAPSED",
                    value: "The shortest period that covers your work. You can ask again."
                  )
                ),
                a!sectionLayout(
                  label: "What is a good reason?",
                  labelHeadingTag: "H3",
                  labelSize: "SMALL",
                  isCollapsible: true(),
                  isInitiallyCollapsed: true(),
                  contents: a!richTextDisplayField(
                    labelPosition: "COLLAPSED",
                    value: "Say what you do with it. For example: I check the weekly readiness reports for the next 30 days."
                  )
                )
              }
            )
          )
        }
      )
    },
    buttons: a!buttonLayout(
      primaryButtons: {
        a!buttonWidget(
          label: "Review request",
          style: "SOLID",
          validate: true(),
          showWhen: and(not(local!isReview), not(local!isDone)),
          value: true(),
          saveInto: local!isReview
        ),
        a!buttonWidget(
          label: "Send request",
          style: "SOLID",
          showWhen: and(local!isReview, not(local!isDone)),
          saveInto: {a!save(local!isDone, true()), a!save(local!isReview, false())}
        )
      },
      secondaryButtons: {
        a!buttonWidget(
          label: "Back to answers",
          style: "OUTLINE",
          validate: false(),
          showWhen: local!isReview,
          value: false(),
          saveInto: local!isReview
        ),
        a!buttonWidget(
          label: "Start again",
          style: "OUTLINE",
          validate: false(),
          showWhen: local!isDone,
          saveInto: {
            a!save(local!isDone, false()),
            a!save(local!role, null),
            a!save(local!team, ""),
            a!save(local!period, "30 days"),
            a!save(local!reason, "")
          }
        )
      }
    )
  )
)
