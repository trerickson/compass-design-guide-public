# CDG gotchas

- A dropdown's `choiceValues` cannot hold an empty string: the save is refused. Use a word such as `"ALL"`.
- Text columns hold 255 characters unless made longer: set `characterLimit` to match.
- `a!eventHistoryListField` cannot run in a saved test case, so the case of `CDG_EventHistoryPattern` always fails. One `testInterface` call with a real project id does render it.
- `updateSite` answered HTTP 500 when an existing page was moved into a page group. Projects stays a top-level page; new pages could be added to the group.
- `createExpressionRule` needs at least two test cases.
- The main button of a form starts its process with `isSynchronous: true` and reads `resultCode` and `errorMessages`. The person needs Initiator **and** Viewer on the process.
- After adding a parameter to a process model, save its `CDG_PM_` constant again before saving the form.
