# Gotchas: building with the Appian Dev MCP plug-in tools

Read before creating or updating objects, or running test cases, with the tools of the community plug-in Appian Dev MCP. Check version-sensitive facts again after a platform upgrade.

## Where objects land
- Always pass the application id (`appUuid`) when creating an object, **even when you also pass `parentFolderUuid`**; otherwise the object lands in the folder but is not added to the application. Confirm afterwards with `listApplicationObjects`. Passing both can print a harmless "duplicate role map entry" notice (explicit plus inherited security).
- Forgetting `appUuid` has two more effects: `validateDesignObjects` on the application skips the object **and its saved tests**, so the scan looks clean, and the object lists your own account as an administrator instead of the application's groups. Repair with `addObjectsToApplication`, then `updateObjectSecurity`, then scan again.
- `createExpressionRule` and `createConstant` with only `appUuid` put the object in the application's default rules folder, not your own folder: pass `parentFolderUuid` too, or move it afterwards with `moveObjectsToFolder`.
- Design object names are unique across the whole environment: search before creating (`listObjects`, `listExpressionRules`, and so on), never assume a name is free.

## Creating and updating
- List before create, get before update. An update replaces whole lists, so send the full state (all fields, all views, all test inputs).
- `updateInterface` and `updateExpressionRule` with only a description (or name) echo the whole expression back, which can be tens of thousands of characters. Send the description together with the expression update instead.
- `updateExpressionRule` with only `testInputs` is refused ("At least one field must be provided"); add the description. A rule's stored test inputs also count as dependents in `getObjectDependents`, separately from the saved test case of the same name.
- Several record-type tools echo the whole record type back (`addRecordTypeRelationship`, `updateRecordType` with security rules, `updateRecordData` returns every row it wrote). There is no quiet mode: batch such calls knowingly.
- `insertRecordData` must not include a record type's calculated (custom) fields: the insert fails with an "Unknown column" error.
- After adding parameters to a process model, an interface that starts it through a constant (`a!startProcessLink`, `a!startProcess`) can be refused with "Invalid Process Parameter" even though the model is published: the validator caches the parameter list per constant. Re-save the constant with the same value (`updateConstant`), then save the interface. `validateExpression` does not check process parameters at all.
- An interface or rule re-saves against its **stored** test inputs. If those name rows that no longer exist (a data reset), every update fails, even an unchanged one, sometimes with an evaluation error with no message. Pass fresh `testInputs` with the update.
- Group removals can fail with "Group not found or access denied" for a group the connection's account cannot see (for example a group nested from another application): an administrator removes it in the Admin Console.

## Test cases
- `testInterface` and `testRule` `inputs` are literal values, not SAIL; `testInputs` and saved test-case inputs are SAIL expressions (text needs embedded quotes).
- Assertions use `test!output`. List **every** input, null if unused: a case with an empty input list passes zero parameters and fails. `assertionType` values are `NO_ERRORS`, `EXPECTED_OUTPUT` (with `expectedOutput`) and `RESULT_ASSERTIONS` (with `resultAssertion`); other values are refused.
- Updating an expression-rule test case without `inputs` clears its inputs: re-send the full input list. Updating one case re-mints the ids of the other cases on that object; for several cases on one rule: update, list again, update the next. Different rules can be updated in parallel.
- Interface test-case ids change on every save, including deleting a case: delete one, list again, repeat. Create all cases in one batch call (`createInterfaceTestCases`) with every input listed.
- Passing `testInputs` to an interface that had none creates a saved default case that can never pass on a page with a record-data grid (`flow!userFilterSetData` is not found). Check such pages with one `testInterface` call and delete the automatic case, or do not pass `testInputs` when the inputs are optional. Saved cases also fail on `a!eventHistoryListField`: verify those on the live site.
- A test case on a row that was deleted often still **passes**, silently on the not-found branch, so "all cases pass" can mean nothing is covered. Write record inputs as literal rows with an id that cannot exist (999999) and say in the description which branch the case is meant to reach. Test cases that assert on live rows break when the environment's data is reset; prefer literal inputs.
- `validateExpression` can accept a made-up keyword (seen with `isDisabled`); only a save proves it.
- `validateExpression` returns no value. To read one without saving anything, wrap it: `error(joinarray({...}, " | "))` shows the text in the error message.
- A record test value needs field-reference keys: `'recordType!{uuid}Name'('recordType!{uuid}Name.fields.{uuid}field': "x")`.
- `validateExpression` really evaluates (queries included) but returns no value. To read a small number without creating a rule, end the expression with `{0}[n + 10000]`: the error "Invalid index (10123)" carries `n`. Encode a check as 0 = pass so a clean run raises nothing.

## Keeping output small
- `runAllInterfaceTestCases`, `testInterface` (even with a small `maxResponseSizeBytes`) and `validateDesignObjects` on a single **interface** return full render trees inline, often 50 to 190 thousand characters. Never print a full render tree. Check one interface with one `testInterface` call and read only `diagnostics.error`; for a sweep, use `validateDesignObjects(appUuid, objectTypes)` at application level, which reports only failures. Do not repeat a call just to confirm a pass.
- `runAllExpressionRuleTestCases` and `testRule` print every output in full: test a rule with large output through a wrapper that returns few fields.
- `validateDesignObjects` pages are reshuffled by saves: after a round of edits re-run every page, not only the one that failed. Run pages one after another, never many in parallel (a parallel run can hang and then fail).
