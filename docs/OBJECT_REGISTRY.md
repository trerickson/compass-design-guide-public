# Object registry

Look an id up with `python3 tools/registry.py <name>`.

These ids belong to the release package: importing it creates the objects with the same ids. A pattern you copy needs the ids of your own objects.

## Compass Design Guide

| Kind | Name | Id |
|---|---|---|
| Interface (component) | CDG_PageHeader | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326078` |
| Interface (component) | CDG_AlertBanner | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326084` |
| Interface (component) | CDG_EmptyState | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326090` |
| Interface (component) | CDG_StatusTag | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326096` |
| Interface (component) | CDG_StepIndicator | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326102` |
| Interface (component) | CDG_RecordHeader | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326237` |
| Interface (pattern) | CDG_RecordSummaryPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326225` |
| Interface (pattern) | CDG_EventHistoryPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326231` |
| Interface (pattern) | CDG_SimpleFormPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326243` |
| Interface (pattern) | CDG_EditFormPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326249` |
| Interface (pattern) | CDG_WizardPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326255` |
| Interface (pattern) | CDG_ListPagePattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326262` |
| Interface (pattern) | CDG_DashboardPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326268` |
| Interface (pattern) | CDG_QuickFilterCardsPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326295` |
| Interface (pattern) | CDG_DecisionFormPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326301` |
| Interface (pattern) | CDG_GuidedRequestPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326307` |
| Interface (pattern) | CDG_TeamRosterPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326313` |
| Interface (pattern) | CDG_AttachmentUploadPattern | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326361` |
| Interface (guide page) | CDG_DesignGuideHome | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326373` |
| Interface (guide page) | CDG_ColorPalettePage | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326343` |
| Interface (guide page) | CDG_ComponentsPage | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326367` |
| Interface (sample support) | CDG_SampleProjectHeader | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326275` |
| Interface (sample support) | CDG_SampleProjectMissing | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326281` |
| Expression rule | CDG_GetSampleProject | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326156` |
| Expression rule | CDG_SampleStatusTone | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326162` |
| Expression rule | CDG_GetSampleStatusMoves | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326168` |
| Expression rule | CDG_CheckSampleProjectSave | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326174` |
| Expression rule | CDG_CheckSampleStatusChange | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326180` |
| Expression rule | CDG_CheckAttachments | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326349` |
| Constant (color) | CDG_TXT_COLOR_PRIMARY_DARKER | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325962` |
| Constant (color) | CDG_TXT_COLOR_PRIMARY | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325968` |
| Constant (color) | CDG_TXT_COLOR_ACCENT_COOL | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325974` |
| Constant (color) | CDG_TXT_COLOR_ACCENT_WARM | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325980` |
| Constant (color) | CDG_TXT_COLOR_INK | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325986` |
| Constant (color) | CDG_TXT_COLOR_BASE_DARK | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325992` |
| Constant (color) | CDG_TXT_COLOR_BASE_LIGHT | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325998` |
| Constant (color) | CDG_TXT_COLOR_BASE_LIGHTEST | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326004` |
| Constant (color) | CDG_TXT_COLOR_WHITE | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326010` |
| Constant (color) | CDG_TXT_COLOR_PAGE_CANVAS | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326016` |
| Constant (color) | CDG_TXT_COLOR_SURFACE_TINT | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326022` |
| Constant (color) | CDG_TXT_COLOR_SUCCESS | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326028` |
| Constant (color) | CDG_TXT_COLOR_ERROR | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326034` |
| Constant (color) | CDG_TXT_COLOR_INFO_BG | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326040` |
| Constant (color) | CDG_TXT_COLOR_WARNING_BG | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326046` |
| Constant (color) | CDG_TXT_COLOR_ERROR_BG | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326052` |
| Constant (color) | CDG_TXT_COLOR_SUCCESS_BG | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326058` |
| Constant | CDG_INT_SAMPLE_STATUS_DRAFT_ID | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326132` |
| Constant | CDG_INT_SAMPLE_STATUS_ACTIVE_ID | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326138` |
| Constant | CDG_INT_SAMPLE_STATUS_PAUSED_ID | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326144` |
| Constant | CDG_INT_SAMPLE_STATUS_COMPLETE_ID | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326150` |
| Constant | CDG_INT_SAMPLE_EVENT_CREATED_ID | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326187` |
| Constant | CDG_INT_SAMPLE_EVENT_CHANGED_DETAILS_ID | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326193` |
| Constant | CDG_INT_SAMPLE_EVENT_CHANGED_STATUS_ID | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326199` |
| Constant | CDG_TXT_SAMPLE_DEPARTMENTS | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326205` |
| Constant | CDG_PM_SAVE_SAMPLE_PROJECT | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326213` |
| Constant | CDG_PM_CHANGE_SAMPLE_STATUS | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326219` |
| Constant | CDG_INT_SAMPLE_UPLOAD_MAX_FILES | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326319` |
| Constant | CDG_INT_SAMPLE_UPLOAD_MAX_MB | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326325` |
| Constant | CDG_TXT_SAMPLE_UPLOAD_EXTENSIONS | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326331` |
| Constant | CDG_FLD_SAMPLE_UPLOADS | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326355` |
| Constant | CDG_ARTIFACTS_FOLDER | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325926` |
| Folder | CDG Rules and Constants | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325906` |
| Folder | CDG Color Palette | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325938` |
| Folder | CDG Components | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325944` |
| Folder | CDG Patterns | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325950` |
| Folder | CDG Sample Support | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325956` |
| Folder | CDG Knowledge Center | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325913` |
| Folder | CDG Artifacts | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325920` |
| Folder | CDG Application Documentation | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325931` |
| Folder | CDG Sample Uploads | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1326337` |
| Folder | CDG Process Models | `_g-0000f0e1-6213-8000-3932-7f0000014e7a_2886` |
| Record type | CDG Sample Status | `d784415f-6482-473a-96ac-621a7bedae99` |
| Record type | CDG Sample Project | `0b862668-0f93-420c-8dc9-cdce6248f6c6` |
| Record type | CDG Sample Project Event History | `fa0a38d9-cf92-4a3e-8d6c-bf0d229c1073` |
| Record type | CDG Sample Project Event Type | `9c2aa9b2-a365-4f91-ac68-17b27221b1b1` |
| Record type | CDG Sample Project Reply Thread | `6f870b79-4425-44c4-9929-220f81cd9130` |
| Record type | CDG Sample Project Subscriber | `9436aed5-6fed-4259-9d1f-5608e1c02531` |
| Process model | CDG Save Sample Project | `0003f0ea-17b5-8000-3a70-7f0000014e7a` |
| Process model | CDG Change Sample Status | `0005f0ea-17b6-8000-3a71-7f0000014e7a` |
| Process model | CDG Open Sample Wizard | `0003f0ea-187f-8000-3a75-7f0000014e7a` |
| Site | CDG Design Guide | `a0c46ebf-36bb-40a1-9c11-32fc50dcc6f5` |
| Group | CDG Administrators | `_e-0000f0e1-614f-8000-9b56-01075c01075c_6934` |
| Group | CDG Users | `_e-0000f0e1-614f-8000-9b56-01075c01075c_6936` |
| Application | Compass Design Guide | `_a-0000f0e1-621c-8000-9c08-011c48011c48_1325899` |
