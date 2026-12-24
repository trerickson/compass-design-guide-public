/* EDIT FORM. One form that creates a record and edits it, in titled groups of fields.
WHEN TO USE: six to about fifteen fields that a person fills in once, in any order. Same form for create and edit, so the
two never drift apart.
HOW IT SAVES: as CDG_SimpleFormPattern: the main button starts the process synchronously and shows its answer here; the
form stays open; Cancel and Close submit with isCancelled = true.
INPUTS: projectId (empty: a new record), isCancelled (saved by Cancel and Close).
REPLACE WHEN COPYING: the CDG_ prefix, the record type, the read rule, the process constant, the fields and all texts.
KNOWN TRAPS: a text column holds 255 characters unless it was made longer in the database, so set characterLimit to what
the column holds. Pass modifiedOn as the form read it, so that a save over somebody else's change is refused. Two fields
side by side stack on phones. People need Initiator AND Viewer on the process. */
a!localVariables(
  local!isNew: a!isNullOrEmpty(ri!projectId),
  local!resultCode: "",
  local!resultMessages: touniformstring({}),
  local!savedProjectId: tointeger(null),
  local!isSaved: local!resultCode = "SAVED",
  /* Read once, on opening. */
  local!stored: a!refreshVariable(
    value: rule!CDG_GetSampleProject(projectId: ri!projectId),
    refreshOnReferencedVarChange: false()
  ),
  local!canEdit: and(or(local!isNew, a!isNotNullOrEmpty(local!stored)), not(local!isSaved)),
  local!projectName: index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName', null),
  local!projectCode: index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode', null),
  local!description: index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{a49dd1b8-3565-4e91-90c9-26d67c5239c7}description', null),
  local!department: index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department', null),
  local!leadName: index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{6e699a82-054b-4674-9763-92f454465501}leadName', null),
  local!dueDate: index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate', null),
  a!formLayout(
    titleBar: a!headerTemplateSimple(
      title: if(local!isNew, "Create Project", "Edit Details"),
      titleColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER
    ),
    contentsWidth: "MEDIUM",
    focusOnFirstInput: false(),
    contents: {
      if(
        a!isNullOrEmpty(local!stored),
        {},
        rule!CDG_RecordHeader(
          code: local!stored['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode'],
          name: local!stored['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName'],
          subtitle: local!stored['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode'],
          statusLabel: local!stored['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'],
          statusTone: rule!CDG_SampleStatusTone(statusId: local!stored['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId']),
          isPage: false()
        )
      ),
      if(
        local!isSaved,
        rule!CDG_AlertBanner(
          type: "SUCCESS",
          title: if(local!isNew, "Project created", "Changes saved"),
          message: if(
            local!isNew,
            a!defaultValue(local!projectName, "The project") & " starts as a draft. Open it from the list to make it active.",
            "Everyone who opens the project sees the new details."
          ),
          announce: true()
        ),
        if(
          not(local!canEdit),
          rule!CDG_AlertBanner(
            type: "WARNING",
            title: "You can't edit this project",
            message: "It may not exist, or you may not have access to it. Close this form and open the project from the list.",
            announce: false()
          ),
          if(
            len(local!resultCode) = 0,
            {},
            rule!CDG_AlertBanner(
              type: if(contains({"CHANGED_MEANWHILE", "NOT_CONFIRMED"}, local!resultCode), "WARNING", "ERROR"),
              title: if(local!resultCode = "NOT_CONFIRMED", "The save is not confirmed", "Nothing was saved"),
              message: joinarray(local!resultMessages, char(10)),
              announce: true()
            )
          )
        )
      ),
      a!richTextDisplayField(
        labelPosition: "COLLAPSED",
        showWhen: and(local!isSaved, a!isNotNullOrEmpty(local!savedProjectId)),
        value: a!richTextItem(
          text: "Open the project",
          link: a!recordLink(recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project', identifier: local!savedProjectId, openLinkIn: "SAME_TAB"),
          linkStyle: "STANDALONE"
        )
      ),
      a!sectionLayout(
        label: "Project",
        labelHeadingTag: "H2",
        labelColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        showWhen: local!canEdit,
        contents: {
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: a!richTextItem(
              text: "Required fields are marked with an asterisk (*).",
              color: cons!CDG_TXT_COLOR_BASE_DARK
            )
          ),
          a!columnsLayout(
            stackWhen: {"PHONE"},
            columns: {
              a!columnLayout(
                width: "3X",
                contents: a!textField(
                  label: "Project name",
                  required: true(),
                  requiredMessage: "Enter a project name.",
                  characterLimit: 255,
                  value: local!projectName,
                  saveInto: a!save(local!projectName, trim(a!defaultValue(save!value, "")))
                )
              ),
              a!columnLayout(
                width: "1X",
                contents: a!textField(
                  label: "Code",
                  required: true(),
                  requiredMessage: "Enter a project code.",
                  characterLimit: 10,
                  placeholder: "ABC",
                  value: local!projectCode,
                  saveInto: a!save(local!projectCode, upper(trim(a!defaultValue(save!value, ""))))
                )
              )
            }
          ),
          a!paragraphField(
            label: "Description",
            instructions: "One or two sentences: what it is and who it is for.",
            characterLimit: 255,
            showCharacterCount: true(),
            height: "SHORT",
            value: local!description,
            saveInto: local!description
          )
        }
      ),
      a!sectionLayout(
        label: "People and Dates",
        labelHeadingTag: "H2",
        labelColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        showWhen: local!canEdit,
        contents: {
          a!columnsLayout(
            stackWhen: {"PHONE"},
            columns: {
              a!columnLayout(
                contents: a!dropdownField(
                  label: "Department",
                  required: true(),
                  requiredMessage: "Choose a department.",
                  placeholder: "Choose a department",
                  choiceLabels: cons!CDG_TXT_SAMPLE_DEPARTMENTS,
                  choiceValues: cons!CDG_TXT_SAMPLE_DEPARTMENTS,
                  value: local!department,
                  saveInto: local!department
                )
              ),
              a!columnLayout(
                contents: a!dateField(
                  label: "Due date",
                  required: true(),
                  requiredMessage: "Enter a due date.",
                  value: local!dueDate,
                  saveInto: local!dueDate,
                  validations: if(
                    and(local!isNew, a!isNotNullOrEmpty(local!dueDate), local!dueDate < today()),
                    "Choose today or a later date.",
                    null
                  )
                )
              )
            }
          ),
          a!textField(
            label: "Project lead",
            instructions: "In a real application this is a people picker (a!pickerFieldUsers).",
            characterLimit: 255,
            value: local!leadName,
            saveInto: local!leadName
          )
        }
      )
    },
    buttons: a!buttonLayout(
      primaryButtons: {
        a!buttonWidget(
          label: if(local!isNew, "Create project", "Save changes"),
          style: "SOLID",
          validate: true(),
          loadingIndicator: true(),
          showWhen: local!canEdit,
          saveInto: a!startProcess(
            processModel: cons!CDG_PM_SAVE_SAMPLE_PROJECT,
            processParameters: a!map(
              projectId: ri!projectId,
              projectName: local!projectName,
              projectCode: local!projectCode,
              description: local!description,
              department: local!department,
              leadName: local!leadName,
              dueDate: local!dueDate,
              newStatusId: null,
              openedModifiedOn: index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{57611363-09ef-46c1-bf7c-3c514782c080}modifiedOn', null),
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
      secondaryButtons: {
        a!buttonWidget(
          label: if(local!canEdit, "Cancel", "Close"),
          style: "OUTLINE",
          submit: true(),
          validate: false(),
          showWhen: not(local!isSaved),
          saveInto: a!save(ri!isCancelled, true())
        )
      }
    )
  )
)
