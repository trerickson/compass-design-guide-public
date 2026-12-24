/* DECISION FORM. Approve, return or deny a request: the facts first, then the choice, what it does, and the reason.
WHEN TO USE: every review step. Use it as the start form of a record action on the request.
INPUTS: state, only for looking at one state: READY, APPROVE, RETURN, DENY, DONE, NOT_ALLOWED. Remove it when copying.
REPLACE WHEN COPYING: the CDG_ prefix, local!request (read your record), local!canDecide (your security rule), the choices
with what they do, and the main button's saveInto: start your process as CDG_SimpleFormPattern does. All data is fictional.
KNOWN TRAPS: say what each choice does before the person confirms it. Somebody who may not decide sees why, not an
empty form. Check again in the process who may decide: a person must not decide on their own request. The main button
names the action and is red only for the choice that ends the request. */
a!localVariables(
  local!canDecide: a!defaultValue(ri!state, "READY") <> "NOT_ALLOWED",
  local!request: a!map(
    code: "AR42",
    title: "Reader access to the reporting workspace",
    requestedBy: "Jordan Lee",
    requestedOn: "Mar 3, 2027",
    period: "30 days",
    reason: "Prepare the quarterly readiness report."
  ),
  local!choices: {
    a!map(value: "APPROVE", label: "Approve", button: "Approve request", isReasonRequired: false(), effect: "Jordan Lee gets reader access for 30 days, starting today.", done: "Request approved"),
    a!map(value: "RETURN", label: "Return for correction", button: "Return request", isReasonRequired: true(), effect: "Jordan Lee gets your reason, corrects the request and sends it again.", done: "Request returned"),
    a!map(value: "DENY", label: "Deny", button: "Deny request", isReasonRequired: true(), effect: "The request is closed and no access is given. Jordan Lee sees your reason.", done: "Request denied")
  },
  local!decision: if(contains({"APPROVE", "RETURN", "DENY"}, a!defaultValue(ri!state, "READY")), ri!state, null),
  local!reason: "",
  local!isDone: a!defaultValue(ri!state, "READY") = "DONE",
  local!choice: index(
    local!choices,
    a!match(value: local!decision, equals: "APPROVE", then: 1, equals: "RETURN", then: 2, equals: "DENY", then: 3, default: 0),
    null
  ),
  local!isEditing: and(local!canDecide, not(local!isDone)),
  local!isReasonRequired: if(a!isNullOrEmpty(local!choice), false(), local!choice.isReasonRequired),
  a!formLayout(
    titleBar: a!headerTemplateSimple(title: "Review Request", titleColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
    contentsWidth: "MEDIUM",
    focusOnFirstInput: false(),
    contents: {
      rule!CDG_RecordHeader(
        code: local!request.code,
        name: local!request.title,
        subtitle: "Asked by " & local!request.requestedBy & " on " & local!request.requestedOn,
        statusLabel: if(local!isDone, "Decided", "In review"),
        statusTone: if(local!isDone, "DONE", "ACTIVE"),
        isPage: false()
      ),
      if(
        local!isDone,
        rule!CDG_AlertBanner(
          type: "SUCCESS",
          title: if(a!isNullOrEmpty(local!choice), "Decision saved", local!choice.done),
          message: "In a copy, the process saved the decision here. This sample saves nothing.",
          announce: true()
        ),
        if(
          local!canDecide,
          {},
          rule!CDG_AlertBanner(
            type: "INFO",
            title: "You can't decide on this request",
            message: "You sent it yourself, so somebody else has to decide. You can follow it here.",
            announce: false()
          )
        )
      ),
      a!cardLayout(
        padding: "STANDARD",
        marginBelow: "STANDARD",
        contents: a!forEach(
          items: {
            a!map(label: "Access for", value: local!request.period),
            a!map(label: "Why", value: local!request.reason)
          },
          expression: a!richTextDisplayField(
            label: fv!item.label,
            labelPosition: "ADJACENT",
            marginBelow: if(fv!isLast, "NONE", "LESS"),
            value: a!richTextItem(text: fv!item.value, color: cons!CDG_TXT_COLOR_INK)
          )
        )
      ),
      a!sectionLayout(
        label: "Your Decision",
        labelHeadingTag: "H2",
        labelColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        showWhen: local!isEditing,
        contents: {
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: a!richTextItem(text: "Required fields are marked with an asterisk (*).", color: cons!CDG_TXT_COLOR_BASE_DARK)
          ),
          a!radioButtonField(
            label: "Decision",
            required: true(),
            requiredMessage: "Choose a decision.",
            choiceStyle: "CARDS",
            choiceLayout: if(a!isPageWidth({"PHONE", "TABLET_PORTRAIT"}), "STACKED", "COMPACT"),
            choiceLabels: local!choices.label,
            choiceValues: local!choices.value,
            value: local!decision,
            saveInto: local!decision
          ),
          if(
            a!isNullOrEmpty(local!choice),
            {},
            rule!CDG_AlertBanner(
              type: if(local!decision = "DENY", "WARNING", "INFO"),
              title: "What happens next",
              message: local!choice.effect,
              announce: true()
            )
          ),
          a!paragraphField(
            label: if(local!isReasonRequired, "Reason", "Reason (optional)"),
            instructions: "The person who asked can read this.",
            required: local!isReasonRequired,
            requiredMessage: "Enter a reason, so the person knows what to do.",
            characterLimit: 250,
            showCharacterCount: true(),
            value: local!reason,
            saveInto: local!reason,
            validations: if(
              and(len(a!defaultValue(local!reason, "")) > 0, len(trim(a!defaultValue(local!reason, ""))) = 0),
              "The reason can't be only spaces.",
              null
            )
          )
        }
      )
    },
    buttons: a!buttonLayout(
      primaryButtons: a!buttonWidget(
        label: if(a!isNullOrEmpty(local!choice), "Save decision", local!choice.button),
        style: "SOLID",
        color: if(a!defaultValue(local!decision, "") = "DENY", "NEGATIVE", "ACCENT"),
        validate: true(),
        showWhen: local!isEditing,
        value: true(),
        saveInto: local!isDone
      ),
      secondaryButtons: a!buttonWidget(
        label: if(local!isDone, "Start again", "Clear"),
        style: "OUTLINE",
        validate: false(),
        showWhen: local!canDecide,
        saveInto: {
          a!save(local!decision, null),
          a!save(local!reason, ""),
          a!save(local!isDone, false())
        }
      )
    )
  )
)
