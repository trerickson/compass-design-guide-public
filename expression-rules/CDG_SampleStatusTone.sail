/* Turns a status id into a tone of CDG_StatusTag. One rule per value set, so a status has the same color everywhere.
Compares ids held in constants, never labels. Input: statusId. */
a!match(
  value: tointeger(a!defaultValue(ri!statusId, 0)),
  equals: cons!CDG_INT_SAMPLE_STATUS_DRAFT_ID,
  then: "NEW",
  equals: cons!CDG_INT_SAMPLE_STATUS_ACTIVE_ID,
  then: "ACTIVE",
  equals: cons!CDG_INT_SAMPLE_STATUS_PAUSED_ID,
  then: "ATTENTION",
  equals: cons!CDG_INT_SAMPLE_STATUS_COMPLETE_ID,
  then: "DONE",
  default: "NEUTRAL"
)
