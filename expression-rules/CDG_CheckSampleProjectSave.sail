/* Every check on a new or changed sample project, in one place. The process calls it before it writes; a form may call
it too. Returns a map: resultCode (OK, NOT_FOUND, CHANGED_MEANWHILE or VALIDATION_FAILED) and messages in plain words.
In your application add the check of who may save here or as the first step of the process.
Inputs: projectId (empty for a new project), projectName, projectCode, department, dueDate, openedModifiedOn (when the
project was last changed, as the form saw it on opening). */
a!localVariables(
  local!isNew: a!isNullOrEmpty(ri!projectId),
  local!stored: rule!CDG_GetSampleProject(projectId: ri!projectId),
  local!name: trim(a!defaultValue(ri!projectName, "")),
  local!code: upper(trim(a!defaultValue(ri!projectCode, ""))),
  local!sameCode: if(
    len(local!code) = 0,
    0,
    a!queryRecordType(
      recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
      fields: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id',
      filters: {
        a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode', operator: "=", value: local!code),
        a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', operator: "<>", value: ri!projectId, applyWhen: not(local!isNew))
      },
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 1),
      fetchTotalCount: true
    ).totalCount
  ),
  local!messages: touniformstring(
    a!flatten(
      {
        if(len(local!name) = 0, "Enter a project name.", {}),
        if(len(local!name) > 255, "The project name can have at most 255 characters.", {}),
        if(len(local!code) = 0, "Enter a project code.", {}),
        if(len(local!code) > 10, "The project code can have at most 10 characters.", {}),
        if(local!sameCode > 0, "Another project already uses the code " & local!code & ". Choose a different one.", {}),
        if(a!isNullOrEmpty(ri!department), "Choose a department.", {}),
        if(a!isNullOrEmpty(ri!dueDate), "Enter a due date.", {})
      }
    )
  ),
  if(
    and(not(local!isNew), a!isNullOrEmpty(local!stored)),
    a!map(resultCode: "NOT_FOUND", messages: {"This project can't be opened. It may have been removed."}),
    if(
      and(
        not(local!isNew),
        tostring(ri!openedModifiedOn) <> tostring(index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{57611363-09ef-46c1-bf7c-3c514782c080}modifiedOn', null))
      ),
      a!map(
        resultCode: "CHANGED_MEANWHILE",
        messages: {"Somebody else saved this project after you opened it. Your changes are still here. Copy what you need, close the form and open it again."}
      ),
      if(
        a!isNotNullOrEmpty(local!messages),
        a!map(resultCode: "VALIDATION_FAILED", messages: local!messages),
        a!map(resultCode: "OK", messages: touniformstring({}))
      )
    )
  )
)
