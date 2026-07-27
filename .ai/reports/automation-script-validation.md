# Validation Report — `.ai/skills/automation-script.md` vs Current Source

**Date:** 2026-07-14
**Scope:** Full revalidation of the automation-script skill against live project code.
**Verdict:** Skill is **~95% accurate**. No wrong locators/steps, but the **Survey Manager section is stale** (it documents 3 page objects; there are now 4 — `CreateSurveyPage` and its wizard pattern are entirely undocumented, along with new survey enum constants).

---

## Analysis by dimension

### 1. Folder / package structure — ✅ NO CHANGE
All 13 step packages named in the skill exist: `common`, `charts/designerConfigurationBasedCharts`, `charts/dynamicCharts`, `typesOfWidgets`, `dashboardFilters`, `accessPermission`, `multiFactorAuthentication`, `userGroupInRepository`, `usersInRepository`, `userGroupManagement`, `usersAndLicenseManagement`, `signUpSettings`, `surveyManager`.
All documented feature↔package divergences still hold:
- `accessPermissions/` ↔ `accessPermission/` ✓
- `userAndLicenseManagement/` ↔ `usersAndLicenseManagement/` ✓
- `charts/dynamicChats/` (typo) ↔ `charts/dynamicCharts/` ✓
- `multiDashboardFilter/`, `multiDashboardFilterQuery/`, `dashboardFilter/` → no 1:1 package (`dashboardFilters/`) ✓
- `surveyManager/` ↔ `surveyManager/` ✓
- `src/test/resources/templates/FilterTemplates.feature` still exists ✓

### 2. New / deleted step-definition classes — ✅ NO CHANGE
`common/` holds exactly **20** step classes (matches the skill's "~20"). `accessPermission/` still holds `SingleAccessSteps` + `CustomizedAccessSteps`. `surveyManager/SurveyManagerSteps` present. No classes deleted; no undocumented new classes.

### 3. New reusable Cucumber steps — ⚠️ MINOR GAP
`surveyManager/SurveyManagerSteps` still exposes only the 2 documented steps (`the {string} menu should be displayed in the header`, `the Survey sidebar should list the following options:`). The Create Survey wizard is driven entirely by **reused generic steps** — no new survey steps were added, consistent with the skill's reuse-first policy.
A handful of `CommonUiSteps` steps are not listed in the canonical library (minor, optional to add): `Invite user via email`, `Get the invite link from mail`, `Fill the porlaborate registration`, `Get copy url link`.

### 4. Changed common step annotations — ✅ NONE CHANGED
Every canonical annotation in the skill matches the live code verbatim, including the recently-noted variants: `User (select|unselect) from dropdown "{value}"`, the table action alternation `(User|Group|ACP|Repository|MDG|Profile|ReportConfiguration|Dashboards)`, `User click filter icon of (Status|Group Name|Associated Repositories) column`, and the "no bare `User click on {string}`" rule. No wording drift.

### 5. New helper classes — ✅ NO CHANGE
`helpers/` holds exactly the two documented helpers: `charts/ChartConfigurationHelper`, `reports/ReportConfigurationHelper`. None added.

### 6. New utility methods — ✅ NO CHANGE
- `WaitUtils` public API matches the skill's list exactly (`waitForAppReady`, `waitForCommonLoader`, `waitForChartFullyLoaded`, `waitForLoaderToDisappear`, `waitForInvisibility`, `waitForRepositoryPage`, `waitForClickable`, `waitUntilVisible`, `waitUntil`, `safeClick`, `sleep`).
- `ClickUtils`: `buildLocator`, `clickIfEnabled`, `clickFirstVisible`, `isDisabled`, `scrollToCenter` — all match.
- `ActionUtils`: `mouseHover`, `mouseHoverUsingJS`, `scroll`, `doubleClick`, `leftClick`, `enter`, `paste` — all match.
- `TableUtil.getColumnIndex(String)` — matches.

### 7. New Page Object rules — ⚠️ STALE INVENTORY
The two-registration rule (PageObjectManager field/getter + BaseSteps accessor) is still correct. **But the inventories are out of date** — a new page object `CreateSurveyPage` exists and is fully registered (`PageObjectManager.createSurveyPage()` + `BaseSteps.createSurveyPage()`), yet it is absent from:
- the pages list in **§ Actual Framework Layout** (skill line ~41), and
- the BaseSteps accessor list (skill line ~65).

### 8. New components / enums — ⚠️ MISSING
- **`Dropdown`** gained survey constants: `TEMPLATE("Template (recommended)")`, `CO_AUTHORS("Co-Authors")`.
- **`Toggle`** gained `SURVEY_EMAIL_NOTIFICATIONS("Email Notifications","surveyEmailNotif")`.
- **`Card`** — survey cards present; two `dataTest` values were corrected this session: Cloud Readiness → `survey-manage-cloud-card`, Application Rationalization → `survey-manage-rationalization-card` (Create/Lifecycle/Stakeholder already correct).
- **`RadioButton`** — no survey additions.
The skill's Component Enum section documents the `Card` survey additions but not the new `Dropdown`/`Toggle` survey constants.

### 9. New framework patterns — ⚠️ MISSING
`CreateSurveyPage` introduces a **multi-step wizard page-object pattern** (4 stages: Basic Details / Design / Invite / Preview) with an explicit, reuse-first design documented in its javadoc: buttons via the generic `User click "{button}" (button|icon)`; Survey Name via `User enter {string} into {string}`; Template/Co-Authors ng-selects via the component `Dropdown` steps; Email Notifications via the `Toggle` step. It also documents **deliberate non-reuse with reasons** (Description/Invite-message textareas, datepicker popups, ngb-nav tabs, per-row Add buttons). This is a good exemplar the skill does not mention.

### 10. Removed / deprecated patterns — ✅ NONE
Nothing documented was removed. The `FRAMEWORK_REDESIGN.md` "aspirational only" caveat and the MSSQL restore-asset note (`ms_ea_db.sql`, `ms_prolaborate.sql`) remain accurate.

---

## Requested Output

### 1. Still-valid sections
- Actual Framework Layout (except the pages line — see below)
- Feature-folder ≠ package-name divergences
- BaseSteps / PageObjectManager Rules (the *rules*; not the accessor inventory)
- Mandatory Reuse Sources + Canonical Common Step Library (all steps verified present & unchanged)
- Navigation / Hamburger Menu rules
- WaitUtils Usage, Helper Layer Usage, Step Definition Rules (ClickUtils/ActionUtils/TableUtil)
- Database Hook Rules
- All policy/guardrail/validation sections

### 2. Outdated sections
- **§ Actual Framework Layout (pages line ~41)** — missing `CreateSurveyPage`.
- **§ BaseSteps rule (accessor list ~65)** — missing `createSurveyPage()`.
- **§ Survey Manager Module Standards (~193–204)** — says "backed by **three** page objects"; now **four**. Also the sidebar now lists **four** options (feature `SurveyMenuVisibility.feature` TC-SURV-N002: Manage Surveys, Create Survey, My Surveys, Templates).

### 3. Missing new standards
- `CreateSurveyPage` + `createSurveyPage()` accessor (4th survey page object).
- New enum constants: `Dropdown.TEMPLATE`, `Dropdown.CO_AUTHORS`, `Toggle.SURVEY_EMAIL_NOTIFICATIONS`.
- The Create Survey wizard page-object pattern + its documented deliberate-non-reuse exceptions.
- (Optional) the 4 undocumented `CommonUiSteps` invite/registration steps.

### 4. Wrong instructions
- "Survey Manager … backed by **three** page objects" — factually wrong; it is four.
- Pages-list (line ~41) and BaseSteps accessor-list (line ~65) are incomplete (omit `CreateSurveyPage`/`createSurveyPage()`).
- No incorrect step phrasings, locators, util signatures, or navigation rules were found.

### 5. Recommended updates (when the skill is edited)
1. Add `CreateSurveyPage` to the pages line (~41) and `createSurveyPage()` to the BaseSteps accessor list (~65).
2. In § Survey Manager Module Standards: change "three page objects" → "four", add `CreateSurveyPage` (`createSurveyPage()`; wizard stages Basic Details / Design / Invite / Preview), and update the sidebar option list to include **Create Survey**.
3. In § Component Enum Standards: add `Dropdown.TEMPLATE` / `Dropdown.CO_AUTHORS` and `Toggle.SURVEY_EMAIL_NOTIFICATIONS`; note the corrected `Card` dataTest values for Cloud Readiness / Application Rationalization.
4. Add a short "wizard page-object" note (reuse generic click/input/component steps; promote only genuinely non-reusable reads) using `CreateSurveyPage` as the exemplar.
5. (Optional) list the 4 extra `CommonUiSteps` invite/registration steps in the canonical library.

*No skill file was modified — report only, per request.*
