/* The statuses a sample project may move to from the one it has. The form offers these and the process checks them again,
so both always agree. Input: statusId. Returns a list of ids; empty for an unknown status. */
a!match(
  value: tointeger(a!defaultValue(ri!statusId, 0)),
  equals: cons!CDG_INT_SAMPLE_STATUS_DRAFT_ID,
  then: tointeger({cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID}),
  equals: cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID,
  then: tointeger({cons!CDG_INT_SAMPLE_STATUS_PAUSED_ID, cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID}),
  equals: cons!CDG_INT_SAMPLE_STATUS_PAUSED_ID,
  then: tointeger({cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID, cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID}),
  equals: cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID,
  then: tointeger({cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID}),
  default: tointeger({})
)
