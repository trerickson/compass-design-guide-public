/* The page header of a sample project: CDG_RecordHeader filled in once, so both views of the record show the same
header, way back and tabs. Write one such rule for each record type that has more than one view.
Inputs: project (the record), currentView ("SUMMARY" or "HISTORY"). */
rule!CDG_RecordHeader(
  code: ri!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode'],
  name: ri!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName'],
  subtitle: a!defaultValue(ri!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department'], "N/A"),
  statusLabel: ri!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label'],
  statusTone: rule!CDG_SampleStatusTone(statusId: ri!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId']),
  isPage: true(),
  backLabel: "Back to Projects",
  backLink: a!safeLink(
    label: "Back to Projects",
    uri: a!urlForSite(sitePage: 'site!{a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5}CDG Design Guide.pages.{3159979f-f5eb-44be-9501-a1fba0c8a543}list-page'),
    openLinkIn: "SAME_TAB"
  ),
  tabs: {
    a!map(
      label: "Summary",
      isCurrent: ri!currentView = "SUMMARY",
      link: a!recordLink(recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project', identifier: ri!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id'], dashboard: "summary")
    ),
    a!map(
      label: "Event History",
      isCurrent: ri!currentView = "HISTORY",
      link: a!recordLink(recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project', identifier: ri!project['recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id'], dashboard: "_3qM1sQ")
    )
  }
)
