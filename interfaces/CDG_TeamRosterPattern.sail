/* TEAM ROSTER. Who has which role: one row per role with its limit, one role per person, and the changes before saving.
WHEN TO USE: every screen that puts people into the roles of a project, an application or a case.
INPUTS: none. The sample starts with you as the lead and saves nothing.
REPLACE WHEN COPYING: the CDG_ prefix, local!roles (read your role table: id, label, hint, limit, required),
local!stored (read your team rows) and the saveInto of Save team: start your process as CDG_SimpleFormPattern does.
KNOWN TRAPS: rows come from the role list, so a new role needs no new SAIL. Choosing somebody who already has a role moves
them, and the banner says so. Compare user names as text. Check limits and rights again in the process. Reading the
members of a group fails the whole page for a person who may not see that group. */
a!localVariables(
  local!roles: {
    a!map(id: 1, label: "Lead", hint: "Decides and is the person to ask.", limit: 1, isRequired: true()),
    a!map(id: 2, label: "Editor", hint: "Changes everything except the team.", limit: 5, isRequired: false()),
    a!map(id: 3, label: "Viewer", hint: "Reads everything and changes nothing.", limit: 20, isRequired: false())
  },
  /* The team as saved, and the same list while it is edited: one entry per person. */
  local!stored: {a!map(roleId: 1, username: tostring(loggedInUser()))},
  local!team: {a!map(roleId: 1, username: tostring(loggedInUser()))},
  local!movedMessage: "",
  local!isSaved: false(),
  local!changes: a!flatten(
    {
      a!forEach(
        items: local!team,
        expression: a!localVariables(
          local!person: fv!item,
          local!oldRoleId: a!flatten(
            a!forEach(items: local!stored, expression: if(fv!item.username = local!person.username, fv!item.roleId, {}))
          ),
          local!name: user(touser(local!person.username), "firstName") & " " & user(touser(local!person.username), "lastName"),
          if(
            a!isNullOrEmpty(local!oldRoleId),
            local!name & " joins as " & index(local!roles.label, local!person.roleId, ""),
            if(
              local!oldRoleId[1] = local!person.roleId,
              {},
              local!name & " moves from " & index(local!roles.label, local!oldRoleId[1], "") & " to " & index(local!roles.label, local!person.roleId, "")
            )
          )
        )
      ),
      a!forEach(
        items: local!stored,
        expression: if(
          contains(touniformstring(index(local!team, "username", {})), fv!item.username),
          {},
          user(touser(fv!item.username), "firstName") & " " & user(touser(fv!item.username), "lastName") & " leaves the team"
        )
      )
    }
  ),
  a!formLayout(
    titleBar: a!headerTemplateSimple(title: "Manage Team", titleColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
    contentsWidth: "WIDE",
    focusOnFirstInput: false(),
    contents: {
      if(
        local!isSaved,
        rule!CDG_AlertBanner(
          type: "SUCCESS",
          title: "Team saved",
          message: "In a copy, the process saved the team here. This sample keeps nothing.",
          announce: true()
        ),
        if(
          len(local!movedMessage) = 0,
          {},
          rule!CDG_AlertBanner(type: "INFO", title: "One role per person", message: local!movedMessage, announce: true())
        )
      ),
      a!cardLayout(
        padding: "STANDARD",
        marginBelow: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: {
          a!headingField(text: "Roles", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER, marginBelow: "NONE"),
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: a!richTextItem(
              text: "Each person has one role. Choose somebody in another role to move them. The lead is required.",
              color: cons!CDG_TXT_COLOR_BASE_DARK
            )
          ),
          a!forEach(
            items: local!roles,
            expression: a!localVariables(
              local!role: fv!item,
              local!people: a!flatten(
                a!forEach(items: local!team, expression: if(fv!item.roleId = local!role.id, touser(fv!item.username), {}))
              ),
              a!columnsLayout(
                stackWhen: {"PHONE"},
                showDividers: false(),
                marginBelow: "STANDARD",
                columns: {
                  a!columnLayout(
                    width: "MEDIUM",
                    contents: a!richTextDisplayField(
                      labelPosition: "COLLAPSED",
                      value: {
                        a!richTextItem(text: local!role.label, style: "STRONG", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
                        a!richTextItem(
                          text: "   " & length(local!people) & " of " & local!role.limit,
                          size: "SMALL",
                          color: cons!CDG_TXT_COLOR_BASE_DARK
                        ),
                        char(10),
                        a!richTextItem(text: local!role.hint, size: "SMALL", color: cons!CDG_TXT_COLOR_BASE_DARK)
                      }
                    )
                  ),
                  a!columnLayout(
                    contents: a!pickerFieldUsers(
                      label: local!role.label & " (up to " & local!role.limit & ")",
                      placeholder: "Type a name",
                      maxSelections: local!role.limit,
                      required: local!role.isRequired,
                      requiredMessage: "Choose the " & lower(local!role.label) & ".",
                      value: local!people,
                      saveInto: {
                        a!save(local!isSaved, false()),
                        a!save(
                          local!movedMessage,
                          joinarray(
                            touniformstring(
                              a!flatten(
                                a!forEach(
                                  items: local!team,
                                  expression: if(
                                    and(
                                      fv!item.roleId <> local!role.id,
                                      contains(touniformstring(a!defaultValue(save!value, {})), fv!item.username)
                                    ),
                                    user(touser(fv!item.username), "firstName") & " " & user(touser(fv!item.username), "lastName") & " moved from " & index(local!roles.label, fv!item.roleId, "") & " to " & local!role.label & ".",
                                    {}
                                  )
                                )
                              )
                            ),
                            " "
                          )
                        ),
                        a!save(
                          local!team,
                          a!flatten(
                            {
                              a!forEach(
                                items: local!team,
                                expression: if(
                                  or(
                                    fv!item.roleId = local!role.id,
                                    contains(touniformstring(a!defaultValue(save!value, {})), fv!item.username)
                                  ),
                                  {},
                                  fv!item
                                )
                              ),
                              a!forEach(
                                items: a!defaultValue(save!value, {}),
                                expression: a!map(roleId: local!role.id, username: tostring(fv!item))
                              )
                            }
                          )
                        )
                      }
                    )
                  )
                }
              )
            )
          )
        }
      ),
      a!cardLayout(
        padding: "STANDARD",
        style: cons!CDG_TXT_COLOR_SURFACE_TINT,
        showWhen: not(local!isSaved),
        contents: {
          a!headingField(text: "Changes to Save", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
          a!richTextDisplayField(
            labelPosition: "COLLAPSED",
            value: if(
              a!isNullOrEmpty(local!changes),
              a!richTextItem(text: "No changes yet.", color: cons!CDG_TXT_COLOR_BASE_DARK),
              a!richTextBulletedList(items: local!changes)
            )
          )
        }
      )
    },
    buttons: a!buttonLayout(
      primaryButtons: a!buttonWidget(
        label: "Save team",
        style: "SOLID",
        validate: true(),
        disabled: a!isNullOrEmpty(local!changes),
        saveInto: {
          a!save(local!stored, local!team),
          a!save(local!movedMessage, ""),
          a!save(local!isSaved, true())
        }
      ),
      secondaryButtons: a!buttonWidget(
        label: "Undo changes",
        style: "OUTLINE",
        validate: false(),
        disabled: a!isNullOrEmpty(local!changes),
        saveInto: {
          a!save(local!team, local!stored),
          a!save(local!movedMessage, "")
        }
      )
    )
  )
)
