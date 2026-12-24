/* WIZARD. A longer form in named steps, with a review before saving and the choice to save a draft.
WHEN TO USE: more than about ten fields, or fields that depend on earlier answers. If everything fits one screen, use
CDG_EditFormPattern: steps cost clicks.
HOW IT WORKS: the step cards show Ready, Pending or Optional and are links once the steps before them are ready. Next
checks the fields of the step. Every answer stays in local variables until the last step.
HOW IT SAVES: as CDG_SimpleFormPattern: a synchronous process start whose answer shows here; nothing is written before.
INPUTS: isCancelled (saved by Cancel and Close), startStep (only for looking at one step with sample answers; leave it
empty in the process).
REPLACE WHEN COPYING: the CDG_ prefix, the process constant, the steps, the fields and all texts.
KNOWN TRAPS: only one main button per step: Next, and on the last step the final action. Back and Cancel are outlined, on
the left. A step that is hidden does not check its fields, so the gates below check them again. Do not use
a!wizardLayout when you need Save as Draft or your own step states. */
a!localVariables(
  local!isPreview: a!isNotNullOrEmpty(ri!startStep),
  local!step: a!defaultValue(ri!startStep, 1),
  local!projectName: if(local!isPreview, "Lost and Found Register", null),
  local!projectCode: if(local!isPreview, "LFR", null),
  local!department: if(local!isPreview, "Facilities", null),
  local!dueDate: if(local!isPreview, today() + 90, null),
  local!leadName: null,
  local!description: null,
  local!resultCode: "",
  local!resultMessages: touniformstring({}),
  local!savedProjectId: tointeger(null),
  local!isSaved: local!resultCode = "SAVED",
  /* The gates: one per step that has required answers. */
  local!isStep1Ready: and(
    len(trim(a!defaultValue(local!projectName, ""))) > 0,
    len(trim(a!defaultValue(local!projectCode, ""))) > 0
  ),
  local!isStep2Ready: and(a!isNotNullOrEmpty(local!department), a!isNotNullOrEmpty(local!dueDate)),
  local!isReady: and(local!isStep1Ready, local!isStep2Ready),
  local!steps: {
    a!map(number: 1, label: "Details", isReady: local!isStep1Ready, isOptional: false(), isOpen: true()),
    a!map(number: 2, label: "People and Dates", isReady: local!isStep2Ready, isOptional: false(), isOpen: local!isStep1Ready),
    a!map(number: 3, label: "Background", isReady: a!isNotNullOrEmpty(local!description), isOptional: true(), isOpen: local!isReady),
    a!map(number: 4, label: "Review", isReady: local!isReady, isOptional: false(), isOpen: local!isReady)
  },
  a!formLayout(
    titleBar: a!headerTemplateSimple(
      title: "Create Project Step by Step",
      titleColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER
    ),
    contentsWidth: "WIDE",
    focusOnFirstInput: false(),
    contents: {
      a!cardLayout(
        showWhen: not(local!isSaved),
        padding: "STANDARD",
        marginBelow: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: a!columnsLayout(
          stackWhen: {"PHONE", "TABLET_PORTRAIT"},
          columns: a!forEach(
            items: local!steps,
            expression: a!columnLayout(
              contents: a!cardLayout(
                padding: "LESS",
                style: if(local!step = fv!item.number, cons!CDG_TXT_COLOR_SURFACE_TINT, cons!CDG_TXT_COLOR_WHITE),
                borderColor: if(local!step = fv!item.number, cons!CDG_TXT_COLOR_PRIMARY, cons!CDG_TXT_COLOR_BASE_LIGHT),
                link: if(
                  or(local!step = fv!item.number, not(fv!item.isOpen)),
                  null,
                  a!dynamicLink(value: fv!item.number, saveInto: local!step)
                ),
                accessibilityText: "Step " & fv!item.number & ", " & fv!item.label & if(local!step = fv!item.number, ", current step", ""),
                contents: a!sideBySideLayout(
                  alignVertical: "MIDDLE",
                  items: {
                    a!sideBySideItem(
                      item: a!richTextDisplayField(
                        labelPosition: "COLLAPSED",
                        marginBelow: "NONE",
                        value: a!richTextItem(
                          text: fv!item.number & ". " & fv!item.label,
                          style: if(local!step = fv!item.number, "STRONG", "PLAIN"),
                          color: cons!CDG_TXT_COLOR_PRIMARY_DARKER
                        )
                      )
                    ),
                    a!sideBySideItem(
                      width: "MINIMIZE",
                      item: rule!CDG_StatusTag(
                        label: if(fv!item.isReady, "Ready", if(fv!item.isOptional, "Optional", "Pending")),
                        tone: if(fv!item.isReady, "DONE", "NEUTRAL"),
                        isSmall: true()
                      )
                    )
                  }
                )
              )
            )
          )
        )
      ),
      if(
        local!isSaved,
        {
          rule!CDG_AlertBanner(
            type: "SUCCESS",
            title: "Project created",
            message: a!defaultValue(local!projectName, "The project") & " is saved. You can change its details at any time.",
            announce: true()
          ),
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            showWhen: a!isNotNullOrEmpty(local!savedProjectId),
            value: a!richTextItem(
              text: "Open the project",
              link: a!recordLink(recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project', identifier: local!savedProjectId, openLinkIn: "SAME_TAB"),
              linkStyle: "STANDALONE"
            )
          )
        },
        if(
          len(local!resultCode) = 0,
          {},
          rule!CDG_AlertBanner(
            type: if(local!resultCode = "NOT_CONFIRMED", "WARNING", "ERROR"),
            title: if(local!resultCode = "NOT_CONFIRMED", "The save is not confirmed", "Nothing was saved"),
            message: joinarray(local!resultMessages, char(10)),
            announce: true()
          )
        )
      ),
      a!cardLayout(
        showWhen: not(local!isSaved),
        padding: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: {
          a!headingField(
            text: index(local!steps.label, local!step, ""),
            headingTag: "H2",
            size: "MEDIUM",
            color: cons!CDG_TXT_COLOR_PRIMARY_DARKER
          ),
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: a!richTextItem(
              text: choose(
                local!step,
                "Required fields are marked with an asterisk (*).",
                "Required fields are marked with an asterisk (*).",
                "Optional. You can skip this step and add it later.",
                "Check your answers. To change one, choose its step above."
              ),
              color: cons!CDG_TXT_COLOR_BASE_DARK
            )
          ),
          a!match(
            value: local!step,
            equals: 1,
            then: {
              a!textField(
                label: "Project name",
                required: true(),
                requiredMessage: "Enter a project name.",
                characterLimit: 255,
                value: local!projectName,
                saveInto: a!save(local!projectName, trim(a!defaultValue(save!value, "")))
              ),
              a!textField(
                label: "Code",
                instructions: "Up to 10 letters or digits. No other project may use it.",
                required: true(),
                requiredMessage: "Enter a project code.",
                characterLimit: 10,
                value: local!projectCode,
                saveInto: a!save(local!projectCode, upper(trim(a!defaultValue(save!value, ""))))
              )
            },
            equals: 2,
            then: {
              a!dropdownField(
                label: "Department",
                required: true(),
                requiredMessage: "Choose a department.",
                placeholder: "Choose a department",
                choiceLabels: cons!CDG_TXT_SAMPLE_DEPARTMENTS,
                choiceValues: cons!CDG_TXT_SAMPLE_DEPARTMENTS,
                value: local!department,
                saveInto: local!department
              ),
              a!dateField(
                label: "Due date",
                required: true(),
                requiredMessage: "Enter a due date.",
                value: local!dueDate,
                saveInto: local!dueDate,
                validations: if(
                  and(a!isNotNullOrEmpty(local!dueDate), local!dueDate < today()),
                  "Choose today or a later date.",
                  null
                )
              ),
              a!textField(
                label: "Project lead",
                characterLimit: 255,
                value: local!leadName,
                saveInto: local!leadName
              )
            },
            equals: 3,
            then: a!paragraphField(
              label: "Description",
              instructions: "One or two sentences: what it is and who it is for.",
              characterLimit: 255,
              showCharacterCount: true(),
              value: local!description,
              saveInto: local!description
            ),
            default: a!forEach(
              items: {
                a!map(label: "Project name", value: local!projectName),
                a!map(label: "Code", value: local!projectCode),
                a!map(label: "Department", value: local!department),
                a!map(label: "Due date", value: if(a!isNullOrEmpty(local!dueDate), null, text(local!dueDate, "mmm d, yyyy"))),
                a!map(label: "Project lead", value: local!leadName),
                a!map(label: "Description", value: local!description)
              },
              expression: a!richTextDisplayField(
                label: fv!item.label,
                labelPosition: "ADJACENT",
                value: a!richTextItem(
                  text: if(a!isNullOrEmpty(fv!item.value), "N/A", fv!item.value),
                  color: cons!CDG_TXT_COLOR_INK
                )
              )
            )
          )
        }
      )
    },
    buttons: a!buttonLayout(
      primaryButtons: a!flatten(
        {
          /* Draft and final save differ only in the status, so both buttons come from one definition. */
          a!forEach(
            items: {
              a!map(label: "Save as draft", style: "OUTLINE", statusId: cons!CDG_INT_SAMPLE_STATUS_DRAFT_ID, isShown: and(local!isReady, not(local!isSaved))),
              a!map(label: "Create project", style: "SOLID", statusId: cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID, isShown: and(local!step = 4, not(local!isSaved)))
            },
            expression: a!buttonWidget(
              label: fv!item.label,
              style: fv!item.style,
              validate: true(),
              loadingIndicator: true(),
              showWhen: fv!item.isShown,
              disabled: not(local!isReady),
              saveInto: a!startProcess(
                processModel: cons!CDG_PM_SAVE_SAMPLE_PROJECT,
                processParameters: a!map(
                  projectId: null,
                  projectName: local!projectName,
                  projectCode: local!projectCode,
                  description: local!description,
                  department: local!department,
                  leadName: local!leadName,
                  dueDate: local!dueDate,
                  newStatusId: fv!item.statusId,
                  openedModifiedOn: null,
                  isCancelled: false()
                ),
                isSynchronous: true(),
                onSuccess: {
                  a!save(
                    local!resultCode,
                    a!defaultValue(index(index(fv!processInfo, "pv", null), "resultCode", null), "NOT_CONFIRMED")
                  ),
                  a!save(
                    local!resultMessages,
                    if(
                      a!isNullOrEmpty(index(index(fv!processInfo, "pv", null), "resultCode", null)),
                      {"Check the project list before you try again."},
                      touniformstring(a!defaultValue(index(index(fv!processInfo, "pv", null), "errorMessages", null), {}))
                    )
                  ),
                  a!save(local!savedProjectId, index(index(fv!processInfo, "pv", null), "savedProjectId", null))
                },
                onIncomplete: {
                  a!save(local!resultCode, "NOT_CONFIRMED"),
                  a!save(local!resultMessages, {"The save did not finish in time. Check the project list before you try again."})
                },
                onError: {
                  a!save(local!resultCode, "NOT_CONFIRMED"),
                  a!save(local!resultMessages, {"The save could not be started or checked. Your answers are still here. Check the project list, then try again."})
                }
              )
            )
          ),
          a!buttonWidget(
            label: "Next",
            style: "SOLID",
            validate: true(),
            showWhen: and(local!step < 4, not(local!isSaved)),
            value: local!step + 1,
            saveInto: local!step
          ),
          a!buttonWidget(
            label: "Close",
            style: "SOLID",
            submit: true(),
            validate: false(),
            showWhen: local!isSaved,
            saveInto: a!save(ri!isCancelled, true())
          )
        }
      ),
      secondaryButtons: {
        a!buttonWidget(
          label: "Back",
          style: "OUTLINE",
          validate: false(),
          showWhen: and(local!step > 1, not(local!isSaved)),
          value: local!step - 1,
          saveInto: local!step
        ),
        a!buttonWidget(
          label: "Cancel",
          style: "OUTLINE",
          submit: true(),
          validate: false(),
          showWhen: not(local!isSaved),
          confirmHeader: "Leave without saving?",
          confirmMessage: "Your answers will be lost.",
          confirmButtonLabel: "Leave",
          cancelButtonLabel: "Keep editing",
          saveInto: a!save(ri!isCancelled, true())
        )
      }
    )
  )
)
