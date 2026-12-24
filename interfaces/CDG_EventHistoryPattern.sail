/* EVENT HISTORY. Who changed what and when, newest first, with a search box because people come here to check something.
WHEN TO USE: the second view of every record type whose changes matter. Needs record events on the record type.
INPUTS: projectId.
REPLACE WHEN COPYING: the CDG_ prefix, the read rule, the header rule, the event history record type and all texts.
KNOWN TRAPS: a!eventHistoryListField cannot run in a saved test case; check this page on the site. a!writeRecords writes
no events: only a Write Records node with event capture does. An event comment holds 255 characters. */
a!localVariables(
  local!project: a!refreshVariable(
    value: rule!CDG_GetSampleProject(projectId: ri!projectId),
    refreshAfter: "RECORD_ACTION"
  ),
  if(
    a!isNullOrEmpty(local!project),
    rule!CDG_SampleProjectMissing(),
    a!headerContentLayout(
      backgroundColor: cons!CDG_TXT_COLOR_PAGE_CANVAS,
      header: rule!CDG_SampleProjectHeader(project: local!project, currentView: "HISTORY"),
      contents: a!cardLayout(
        padding: "STANDARD",
        decorativeBarPosition: "TOP",
        decorativeBarColor: cons!CDG_TXT_COLOR_PRIMARY_DARKER,
        contents: {
          a!headingField(text: "Event History", headingTag: "H2", size: "MEDIUM", color: cons!CDG_TXT_COLOR_PRIMARY_DARKER),
          a!eventHistoryListField(
            label: "Project event history",
            labelPosition: "COLLAPSED",
            emptyListMessage: "No events to show. Changes appear here from the first save on. If you searched, try another word.",
            eventStyle: "TIMELINE",
            showSearchBox: true(),
            collapseDetailsByDefault: false(),
            formatTimestamp: "DATE_TIME_TIMEZONE",
            displayUser: "INITIALS",
            pageSize: 5,
            refreshAfter: "RECORD_ACTION",
            eventData: a!eventData(
              recordType: 'recordType!{fa0a38d9-cf92-4a3e-8d6c-bf0d229c1073}CDG Sample Project Event History',
              filters: a!queryFilter(field: 'recordType!{fa0a38d9-cf92-4a3e-8d6c-bf0d229c1073}CDG Sample Project Event History.fields.{ba8a2b0e-5dbc-4258-ac63-1da9ef5018d5}recordId', operator: "=", value: ri!projectId),
              timestamp: 'recordType!{fa0a38d9-cf92-4a3e-8d6c-bf0d229c1073}CDG Sample Project Event History.fields.{5c03542a-8a8d-411b-94e1-0b8ee679f552}timestamp',
              user: 'recordType!{fa0a38d9-cf92-4a3e-8d6c-bf0d229c1073}CDG Sample Project Event History.fields.{d5e23c35-3f30-4158-88a2-b65f38621dcc}user',
              eventTypeName: fv!data['recordType!{fa0a38d9-cf92-4a3e-8d6c-bf0d229c1073}CDG Sample Project Event History.relationships.{987945cd-a934-496f-bc32-fc7155ce5f13}eventType.fields.{a2dcbc44-fef6-49a1-a9ac-c94b60a615dd}eventName'],
              details: fv!data['recordType!{fa0a38d9-cf92-4a3e-8d6c-bf0d229c1073}CDG Sample Project Event History.fields.{b86db723-a6e3-4c0c-8b1a-fcda6b025486}comment'],
              allowUsersToComment: false(),
              allowUsersToReply: false()
            )
          )
        }
      )
    )
  )
)
