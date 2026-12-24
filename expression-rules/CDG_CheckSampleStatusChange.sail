/* Every check on a change of status, in one place; the process calls it before it writes. Returns a map: resultCode (OK,
NOT_FOUND, CHANGED_MEANWHILE or VALIDATION_FAILED) and messages in plain words.
In your application add the check of who may change the status here or as the first step of the process.
Inputs: projectId, newStatusId, openedStatusId (the status the form showed when it opened), reason. */
a!localVariables(
  local!stored: rule!CDG_GetSampleProject(projectId: ri!projectId),
  local!statusId: tointeger(a!defaultValue(index(local!stored, 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId', null), 0)),
  local!reason: trim(a!defaultValue(ri!reason, "")),
  local!messages: touniformstring(
    a!flatten(
      {
        if(
          contains(
            rule!CDG_GetSampleStatusMoves(statusId: local!statusId),
            tointeger(a!defaultValue(ri!newStatusId, 0))
          ),
          {},
          "Choose a new status."
        ),
        if(len(local!reason) = 0, "Enter a reason for this change.", {}),
        if(len(local!reason) > 250, "The reason can have at most 250 characters.", {})
      }
    )
  ),
  if(
    a!isNullOrEmpty(local!stored),
    a!map(resultCode: "NOT_FOUND", messages: {"This project can't be opened. It may have been removed."}),
    if(
      local!statusId <> tointeger(a!defaultValue(ri!openedStatusId, 0)),
      a!map(
        resultCode: "CHANGED_MEANWHILE",
        messages: {"Somebody else changed the status after you opened this form. Look at the status it has now and choose again."}
      ),
      if(
        a!isNotNullOrEmpty(local!messages),
        a!map(resultCode: "VALIDATION_FAILED", messages: local!messages),
        a!map(resultCode: "OK", messages: touniformstring({}))
      )
    )
  )
)
