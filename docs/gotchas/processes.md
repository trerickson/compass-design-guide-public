# Gotchas: process models

Read before changing a process model.

## Saving models
- `createProcessModel` refuses a model unless every path reaches an end event that terminates the process: give each End node `"eventProducers": [{"type": "TERMINATE"}]`.
- Unattended nodes run as DESIGNER = the account that last saved the model; its record-level access applies to their queries. Check who saved the model last after you create or update it.
- An existing node's type can't be changed ("node type cannot be changed"): give replacement nodes new ids.
- Activity chaining: user-facing models are chained from the start node through the last Write Records node the user needs to see (never emails, async subprocesses, folder security, group changes, or Cancelled/Refused paths). Async subprocesses stay unchained.

## Started from a record action
- A process started from a record action can receive a partial record: only some fields are set (seen once: the id and a few text fields arrived, a status field was null, so an Active check failed and the process ended quietly). Re-read the row by its id in the first step and use that. Stored test cases pass the id only, so they fail the way the real start would; a case with a full record proves nothing here.

## Writing and deleting records
- Write Records (and Related Records) also writes any related data held in the record. Write rows read again by id or freshly built records, never relationship-laden query results or `RecordsUpdated` (it carries new event-history rows).
- Write Records updates only the fields present in the record passed in: a missing field is left alone, a field present with null is cleared (documented). Send the id plus the fields the process owns, never the whole stored row, or two processes can undo each other. `RecordsUpdated` then holds only those fields.
- Delete Records and Related Records deletes related data too: pass records rebuilt with only the primary key (its hidden `Version` input is filled on save).

## Nodes
- Script-task custom outputs can't see each other's saves: split dependent steps into separate nodes.
- Subprocess PV mappings are schema `inputs` named after the PVs. Select the child model directly in the node, not through `cons!APP_PM_*` (a constant shows the inputs as one raw expression with no parameter table or link to the child). An unmapped subprocess input passes null, which overrides the subprocess PV's default value: map every subprocess parameter explicitly (re-saving a parent model adds inputs for parameters added to the child since).
- An unattended Send E-Mail node must fill every required input; `From` is the one usually missed.
- A subprocess (or any node) input expression that is a bare word is stored as a process-variable reference: `"isAiEnabled": "false"` was saved as `pv!false`. Write `false()` / `true()` for Boolean literals, and read the saved node back.
- AI agents: ticking **Required** on an agent output isn't enforced, and an output named `reasoning` gets dropped. Use another name, such as `rationale`, and default every output in the rule that reads them.
- **Nodes that read or write fresh uploads run as INITIATOR.** An uploaded file that no record references yet is visible only to its uploader, so `document(doc, ...)` and a Write Records node that references it fail as DESIGNER. Run only those nodes as INITIATOR; every other node keeps DESIGNER.
- Adding a process parameter to a model: re-save its `cons!APP_PM_*` constant, else interfaces' `a!startProcess` reject the new parameter.
- A process variable casts what it receives to its type (an Integer PV given 123.45 behaves like `tointeger`).
- A send-message event with no destination process id broadcasts to every running instance: always set the destination on the Data tab.
- Activity chaining limits: never chain into an MNI node; keep the chained span under 50 nodes.
- Agent **Required** flags are not enforced on inputs either (test panel): validate required inputs in the calling process and route empties to the exception path.
- Execute Generative AI Skill outputs: Success, Response, Error Message, AI Actions Consumed, Model; old nodes must be replaced to get AI Actions. No concurrency setting for AI Skills; Standard mode times out in minutes and supports chaining; Long Running mode (up to an hour) does not chain; pinned models get no fallback.
- AI Skill prompts have no placeholders: the runtime input is appended. Send one JSON text built by an expression rule; a Runtime Prompt input replaces the prompt and drops stored examples.
- AI process shape: call skill (inputs in a named PV) > store raw response text > parse once > validate with rules > cast in a script task > Write Records > clear large PVs. Retries: retryCount (failed call, timer 30-60 s, max 3) and formatCount (parse failed, max 1-2); store each attempt; the exception path creates a task. Agent calls get a watchdog: a parallel timer branch that marks the run errored and escalates when the agent overruns.
- Process-model tools for agents: turn on output filtering (else every PV is returned); one task, no child processes; return the process id; catch errors into an output; no synchronous human step; fixed 30-minute tool timeout.
- **User input tasks and Cancel:** a required input of a user input task is checked on every submit, also on Cancel with `validate: false`, and fails with "Missing required value for ac!...".
- A process with a user input task is refused without labeled swim lanes ("has no swim lanes"). Saving worked with one attended lane (`assignTo: pp!initiator`) that holds only the user input task, one unattended lane for everything else (gateways and end events included), and `overrideLane: true` on every activity. An end event in the attended lane with `overrideLane: false` on the activities gave "Activity Class attendedness does not match".
