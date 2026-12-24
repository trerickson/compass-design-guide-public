/* SIMPLE FORM. A short form for one decision about one record; here: change the status and say why.
WHEN TO USE: up to about five fields that belong together. More fields: CDG_EditFormPattern; steps: CDG_WizardPattern.
HOW IT SAVES: it is the start form of the process behind a record action. The main button does not submit; it starts the
same process a second time with a!startProcess(isSynchronous: true) and shows the answer here. So the form stays open, a
refused save keeps what was typed, and no Appian task is needed. Cancel and Close submit with isCancelled = true.
INPUTS: projectId, isCancelled (saved by Cancel and Close), previewCode (only for looking at a result without saving:
SAVED, VALIDATION_FAILED, CHANGED_MEANWHILE; leave it empty in the process).
REPLACE WHEN COPYING: the CDG_ prefix, the record type, the read rule, the process constant, the fields and all texts.
KNOWN TRAPS: people need Initiator AND Viewer on the process, or the form cannot read the answer. A synchronous start
waits 30 seconds at most. onError also runs when the process did start but may not be viewed. A field's validations take
text only, not a!validationMessage. One process start per click. */
a!localVariables(
  local!resultCode: a!defaultValue(ri!previewCode, ""),
  local!resultMessages: touniformstring({}),
  local!isSaved: local!resultCode = "SAVED",
  local!saveCount: 0,
  /* Read on opening and after each save, never while typing: its status is the one the person saw. */
  local!project: a!refreshVariable(
    value: rule!CDG_GetSampleProject(projectId: ri!projectId),
    refreshOnReferencedVarChange: false(),
    refreshOnVarChange: local!saveCount
  ),
  local!hasProject: a!isNotNullOrEmpty(local!project),
  local!statusId: tointeger(a!defaultValue(index(local!project, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', null), 0)),
  local!canChange: and(local!hasProject, not(local!isSaved)),
  local!statuses: a!queryRecordType(
    recordType: 'recordType!{d784415f-6482-473a-96ac-621a7bedae99}CDG Sample Status',
    fields: {'recordType!{d784415f-6482-473a-96ac-621a7bedae99}CDG Sample Status.fields.{7f29b3ef-2c42-4ae0-96f8-16d3f6cfbeaf}id', 'recordType!{d784415f-6482-473a-96ac-621a7bedae99}CDG Sample Status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'},
    filters: a!queryFilter(field: 'recordType!{d784415f-6482-473a-96ac-621a7bedae99}CDG Sample Status.fields.{bfbd3049-2340-4fd5-a38c-50c2e626d7bd}isActive', operator: "=", value: true()),
    pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 50, sort: a!sortInfo(field: 'recordType!{d784415f-6482-473a-96ac-621a7bedae99}CDG Sample Status.fields.{593d46a3-b2d8-44d6-9592-7a705f77147a}sortOrder', ascending: true()))
  ).data,
  local!moveIds: rule!CDG_GetSampleStatusMoves(statusId: local!statusId),
  local!newStatusId: tointeger(null),
  local!reason: "",
  local!chosenLabel: a!defaultValue(
    joinarray(
      index(
        touniformstring(index(local!statuses, 'recordType!{d784415f-6482-473a-96ac-621a7bedae99}CDG Sample Status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label', {})),
        wherecontains(tointeger(a!defaultValue(local!newStatusId, 0)), tointeger(index(local!statuses, 'recordType!{d784415f-6482-473a-96ac-621a7bedae99}CDG Sample Status.fields.{7f29b3ef-2c42-4ae0-96f8-16d3f6cfbeaf}id', {}))),
        touniformstring({})
      ),
      ""
    ),
    "the new status"
  ),
  a!formLayout(
    titleBar: a!headerTemplateSimple(title: "Change Status", titleColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
    contentsWidth: "MEDIUM",
    focusOnFirstInput: false(),
    contents: {
      if(
        local!hasProject,
        rule!CDG_RecordHeader(
          code: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode'],
          name: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName'],
          subtitle: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode'],
          statusLabel: local!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'],
          statusTone: rule!CDG_SampleStatusTone(statusId: local!statusId),
          isPage: false()
        ),
        {}
      ),
      if(
        local!isSaved,
        rule!CDG_AlertBanner(
          type: "SUCCESS",
          title: "Status changed",
          message: "The new status and your reason are in the event history.",
          announce: true()
        ),
        if(
          not(local!hasProject),
          rule!CDG_AlertBanner(
            type: "WARNING",
            title: "You can't change this project",
            message: "It may not exist, or you may not have access to it. Close this form and open the project from the list.",
            announce: false()
          ),
          if(
            len(local!resultCode) = 0,
            {},
            rule!CDG_AlertBanner(
              type: if(contains({"CHANGED_MEANWHILE", "NOT_CONFIRMED"}, local!resultCode), "WARNING", "ERROR"),
              title: if(local!resultCode = "NOT_CONFIRMED", "The save is not confirmed", "Nothing was saved"),
              message: if(
                a!isNullOrEmpty(local!resultMessages),
                "Check your answers and try again.",
                joinarray(local!resultMessages, char(10))
              ),
              announce: true()
            )
          )
        )
      ),
      a!sectionLayout(
        label: "Status Change",
        labelHeadingTag: "H2",
        labelColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        showWhen: local!canChange,
        contents: {
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: a!richTextItem(
              text: "Required fields are marked with an asterisk (*).",
              color: cons!CDG_TXT_COLOR_BASE_DARK
            )
          ),
          a!radioButtonField(
            label: "New status",
            required: true(),
            requiredMessage: "Choose a new status.",
            choiceStyle: "CARDS",
            choiceLayout: "STACKED",
            choiceLabels: a!forEach(
              items: local!moveIds,
              expression: a!match(
                value: fv!item,
                equals: cons!CDG_INT_SAMPLE_STATUS_PAUSED_ID,
                then: "Paused: work stops for now. You can make it active again at any time.",
                equals: cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID,
                then: "Complete: the work is finished. You can reopen it later.",
                default: "Active: work can start or go on."
              )
            ),
            choiceValues: local!moveIds,
            value: if(contains(local!moveIds, a!defaultValue(local!newStatusId, 0)), local!newStatusId, null),
            saveInto: local!newStatusId
          ),
          a!paragraphField(
            label: "Reason",
            instructions: "Everyone who can open the project sees this in the event history.",
            required: true(),
            requiredMessage: "Enter a reason for this change.",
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
      primaryButtons: {
        a!buttonWidget(
          label: "Change status",
          style: "SOLID",
          validate: true(),
          loadingIndicator: true(),
          showWhen: local!canChange,
          confirmHeader: "Change the status?",
          confirmMessage: index(local!project, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName', "This project") & " changes from " & a!defaultValue(index(local!project, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label', null), "its status") & " to " & local!chosenLabel & ".",
          confirmButtonLabel: "Change status",
          cancelButtonLabel: "Keep editing",
          saveInto: a!startProcess(
            processModel: cons!CDG_PM_CHANGE_SAMPLE_STATUS,
            processParameters: a!map(
              projectId: ri!projectId,
              newStatusId: local!newStatusId,
              reason: local!reason,
              openedStatusId: local!statusId,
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
                  {"Check the project before you try again."},
                  touniformstring(a!defaultValue(index(index(fv!processInfo, "pv", null), "errorMessages", null), {}))
                )
              ),
              a!save(local!saveCount, local!saveCount + 1)
            },
            onIncomplete: {
              a!save(local!resultCode, "NOT_CONFIRMED"),
              a!save(local!resultMessages, {"The save did not finish in time. Check the project before you try again."}),
              a!save(local!saveCount, local!saveCount + 1)
            },
            onError: {
              a!save(local!resultCode, "NOT_CONFIRMED"),
              a!save(local!resultMessages, {"The save could not be started or checked. Your answers are still here. Check the project, then try again."})
            }
          )
        ),
        a!buttonWidget(
          label: "Close",
          style: "SOLID",
          submit: true(),
          validate: false(),
          showWhen: local!isSaved,
          saveInto: a!save(ri!isCancelled, true())
        )
      },
      secondaryButtons: a!buttonWidget(
        label: if(local!canChange, "Cancel", "Close"),
        style: "OUTLINE",
        submit: true(),
        validate: false(),
        showWhen: not(local!isSaved),
        saveInto: a!save(ri!isCancelled, true())
      )
    )
  )
)
