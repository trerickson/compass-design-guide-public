/* Reads one sample project under the security of the person looking; null when it does not exist or may not be seen.
The summary page, the history page and the forms all read through this one rule, so they show the same thing.
Input: projectId. */
if(
  a!isNullOrEmpty(ri!projectId),
  null,
  index(
    a!queryRecordType(
      recordType: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project',
      fields: {
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{1f2e5313-0fbf-4777-812d-5fd23254a15f}projectName',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{3e08c453-4df5-4c43-b60d-f2edda8aa96a}projectCode',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{a49dd1b8-3565-4e91-90c9-26d67c5239c7}description',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{508bea81-5356-4295-9c09-be540d7901e9}department',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{6e699a82-054b-4674-9763-92f454465501}leadName',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{01f7c495-bc7c-418e-bef2-a9d533bdd8de}dueDate',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{c8dc8328-8cd9-4cbb-a233-f40cb229817b}statusId',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.relationships.{8911cef4-b524-427d-9bbf-0334c382e9d0}status.fields.{9f778c64-1057-4fdd-8611-8d4aadf398b0}label',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{0fd76e3f-f365-47f5-bcc0-083d0edf9a44}statusReason',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{cfbff7a6-e75c-4c14-98ff-e5518760ffe0}createdBy',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{4849de0f-5de6-429c-82ee-4457354b9522}createdOn',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{a7243cd7-5dce-4c12-ac6e-e4d368ecc44a}modifiedBy',
        'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{57611363-09ef-46c1-bf7c-3c514782c080}modifiedOn'
      },
      filters: a!queryFilter(field: 'recordType!{0b862668-0f93-420c-8dc9-cdce6248f6c6}CDG Sample Project.fields.{045a5655-3b67-469a-bd3c-794394dcd5f3}id', operator: "=", value: ri!projectId),
      pagingInfo: a!pagingInfo(startIndex: 1, batchSize: 1)
    ).data,
    1,
    null
  )
)
