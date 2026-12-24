# Compass Design Guide (CDG): note for builders

## What to tell a builder (paste this)

> Use the application Compass Design Guide (prefix CDG) as a read-only guide for every screen. Start at
> CDG_DesignGuideHome (the pattern catalog) and CDG_ColorPalettePage (the colors). Before you build a screen, read the
> closest CDG pattern, copy its expression into a new object with our own prefix, and follow the comment at its top.
> Never call a CDG object from our application and never change anything in CDG.

## Copy in this order

1. The 17 `CDG_TXT_COLOR_*` constants
2. The components: CDG_PageHeader, CDG_RecordHeader, CDG_AlertBanner, CDG_EmptyState, CDG_StatusTag, CDG_StepIndicator
3. The pattern you need

| Need | Object |
|---|---|
| Find a record | CDG_ListPagePattern |
| One record | CDG_RecordSummaryPattern, CDG_EventHistoryPattern |
| Figures and charts | CDG_DashboardPattern |
| Up to five fields | CDG_SimpleFormPattern |
| Six to fifteen fields, create and edit | CDG_EditFormPattern |
| More fields, steps, draft, review | CDG_WizardPattern |
| Work list with groups | CDG_QuickFilterCardsPattern |
| Approve, return, deny | CDG_DecisionFormPattern |
| Occasional request with help | CDG_GuidedRequestPattern |
| People in roles | CDG_TeamRosterPattern |
| Files | CDG_AttachmentUploadPattern |

For the save, read the processes CDG Save Sample Project and CDG Change Sample Status. Everything in the Sample Support
folder is example data and logic: replace it, do not copy it as it is.

## Checked with the tools

- UX checker: 23 files, 0 failures, 8 warnings, all deliberate.
- Form states rendered without errors: simple form (saved, changed meanwhile, unknown project), edit form (create,
  unknown project), wizard steps 1 to 4, decision (ready, done, not allowed), guided request (ready, review, done), the
  summary of an unknown project, and the event history.
- Processes run: create, edit, status change, cancel; refused: empty name, duplicate code, outdated copy. The edit kept
  the fields the form does not send (status, creator, created date) and logged its event.
- Security read, not tried as a person: CDG Users have Viewer on the sample project, its event history and the patterns.

## Not fully checked

Saves in the browser, phone width, keyboard use, and a person who is not an administrator.

The saved test case of CDG_EventHistoryPattern always fails, because the event list component cannot run in a saved test
case; it renders normally.

## Try it after an import (about ten minutes)

1. Pattern Catalog: open "States and checks" on one card, then every "See it live" link.
2. Colors: each swatch shows its hex code and is easy to read. Components: choose an allowed file, then one that is not.
3. Projects: search for a nonsense word, then clear it. Open a project.
4. In the project: Change Status, save with no reason (the field complains), then with one. The form shows the answer and
   stays open. Close it: header and status are new. Event History shows the change.
5. Edit Details: change the description and save. Open it again and press Cancel: nothing changes.
6. Create Project with the code RDIG: it is refused and your answers stay. Then use a new code.
7. Create Project Step by Step: all four steps, back from the review, then finish.
8. Dashboard: choose a department; figures, charts and list agree.
9. Plug and Play: open all four pages. In Decision Form, Deny must ask for a reason.
10. Narrow the window to phone width on the catalog, a project and one form: everything stacks, nothing is cut off.
11. If you can, repeat 3 and 4 as a person who is in CDG Users only.
