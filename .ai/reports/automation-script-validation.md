# Validation Report — `.ai/skills/automation-script.md` vs Current Source

**Date:** 2026-08-17 **Scope:** Full revalidation of the automation-script skill against live project code (`src/main`,
`src/test`, `.ai/`). **Previous report:** 2026-07-14 (all 5 of its recommendations were applied to the skill; one was
applied **incorrectly** — see §7 / Wrong Instructions). **Verdict:** Skill is **~85% accurate**. Rules, policies and
navigation guidance remain correct. Drift is concentrated in three places: the **Survey Manager inventory** (5th page
object + 28 new survey steps undocumented), the **Page Object Design Rules** (now contradicted by shipped code), and
**stale factual claims** (survey `Background`, sidebar option count, table-action alternation).

---

## Analysis by dimension

### 1. Folder / package structure — ✅ NO CHANGE

All 13 step packages named in the skill exist. All documented feature↔package divergences still hold:

| Feature folder                                                            | Step package                 | Status |
|---------------------------------------------------------------------------|------------------------------|--------|
| `accessPermissions/`                                                      | `accessPermission/`          | ✓     |
| `userAndLicenseManagement/`                                               | `usersAndLicenseManagement/` | ✓     |
| `charts/dynamicChats/` (typo)                                             | `charts/dynamicCharts/`      | ✓     |
| `multiDashboardFilter/`, `multiDashboardFilterQuery/`, `dashboardFilter/` | no 1:1 (`dashboardFilters/`) | ✓     |
| `surveyManager/`                                                          | `surveyManager/`             | ✓     |

`src/test/resources/templates/FilterTemplates.feature` still exists ✓

### 2. New / deleted step-definition classes — ✅ NO CHANGE (one undocumented class)

`common/` holds exactly **20** classes (matches "~20"). `accessPermission/` still holds `SingleAccessSteps` +
`CustomizedAccessSteps` ✓. `surveyManager/` still holds a single class, `SurveyManagerSteps` (now **524 lines**) ✓.
Minor: `dashboardFilters/` holds **two** classes — `DashboardFilterSteps` **and `MultiDashboardFilter`**; the skill
never enumerates this package, so a reuse search that only checks `DashboardFilterSteps` would miss half of it.

### 3. New reusable Cucumber steps — ❌ MAJOR GAP

`SurveyManagerSteps` grew from **2 steps → 31 steps**. The skill's Survey section lists only 3 reusable entries. The 28
undocumented survey steps (all verified present in glue):

```
User open {string} from the Survey sidebar
Permission Denied page should be displayed
Manage Surveys table should contain columns:
Survey template cards should be displayed
User filter surveys by status {string}
Survey list should show only {string} surveys
Survey name error should be {string}
User add a Q{int} {string} question {string}
User add a Q{int} {string} question {string} with options:
Survey should contain {int} questions
User drag survey question {string} above {string}
survey questions should be displayed in the following order
Add question control should be disabled
Survey questions should be editable
User add participant {string}
User add participant group {string}
Participant list should contain {string}
Survey Detail should show {string} and {string} tabs
Overview should show info cards:
Due Date card should show a days-left sub-label
Downloaded survey file {string} should have sheet {string} with columns:
Header panel Surveys dropdown should show actions {string}
In Name field should have copied survey name along with Copy in suffix {string}
User answers the survey:
Recommendation percentage should be calculated correctly for {string}
Manager Survey page should display message {string}
survey {string} should have the following values
User group {string} should not be listed in the User Groups panel
User {string} should not be listed in the Individual Users panel
```

Also **undocumented common steps** that a generator would otherwise re-invent:

- Assertions in `CommonUiSteps` (skill's Assertions section lists only `PB Alert message`):
  `{string} button should be visible`, `{string} button should not be visible`, `{string} button should be disable`,
  `More option should not be visible`, `{string} should not exist in table {string} column {int}`
- `UserGroupManagementSteps`: `Breadcrumbs should shown {string}` — used by survey features, lives outside `common/`
- `DownloadReportsSteps`: `User initiates report download with file name {string}`,
  `User downloads the completed report {string}`
- `AccessPermissionsSteps` (3 steps), `ResourcesManagerSteps` (1), `ChartSteps`:
  `Click level {string} element {string}`, `User click inner Dashboard of dashboard`
- `UsersInRepositorySteps`: `^Select AD (user|group)$` — reused verbatim by `SurveyParticipants.feature`, proof that
  cross-module reuse is the live norm

### 4. Changed common step annotations — ⚠️ ONE DRIFT

The table-action step gained a `Survey` entity:

```java
// live code
@And("^User click (Edit|Delete|Copy|More|Remove) on action column of \"([^\"]*)\" (User|Group|ACP|Repository|MDG|Profile|ReportConfiguration|Dashboards|Survey)$")
// skill (line ~200) — missing |Survey
```

All other canonical annotations match verbatim, including `User (select|unselect) from dropdown "{value}"`,
`^User click "([^"]*)" (button|icon)$`, `User performs browser action (Refresh|Back|Forward)`, and the "no bare
`User click on {string}`" rule ✓

### 5. New helper classes — ✅ NO CHANGE

`helpers/` holds exactly the two documented helpers (`charts/ChartConfigurationHelper` → `configureSingleLevelChart` /
`configureLevel1` / `configureLevel2`; `reports/ReportConfigurationHelper` → `configure`). None added, none removed ✓

### 6. New utility methods — ⚠️ INCOMPLETE

- **`WaitUtils`** — skill's list is correct but missing two public members: `isDisplayed(By)` and the
  `waitForClickable(WebElement)` overload.
- **`TableUtil`** — skill documents only `getColumnIndex(String)`; live code also has **
  `getColumnValues(String tableName, int columnNo)`** and **
  `getTableColumnValue(String rowIdentifier, String columnName)`**.
- **`FileUtil`** — named in the layout list but **no method is documented anywhere**. It now carries the survey-export
  API: `isFileDownloaded(String,int)`, `validatePdf(String)`, **`readXlsxStrings(String)`**, **
  `xlsxContainsColumns(String,List)`**, **`xlsxHasSheet(String,String)`** — these back the
  `Downloaded survey file ... should have sheet ... with columns:` step.
- `ClickUtils` / `ActionUtils` / `ConfigReader` / `QueryReader` / `MailUtil` / `MFAUtil` / `MFAQRUtil` — match ✓

### 7. New Page Object rules — ❌ INVENTORY STALE + RULES CONTRADICTED BY CODE

The two-registration rule (PageObjectManager field/getter + BaseSteps accessor) is still correct ✓

**Stale inventory:** a 5th survey page object, **`SurveyDetailPage`**, exists and is fully registered
(`PageObjectManager.surveyDetailPage()` + `BaseSteps.surveyDetailPage()`), but is absent from the pages list (skill ~
line 41), the BaseSteps accessor list (~line 65), and the Survey Manager section (~line 272, which still says "four page
objects").

**Rules contradicted by shipped code** — the skill's *"Do NOT create Page Object methods for … Avoid methods such as"*
list names five methods; **four of them now exist in `CreateSurveyPage`**:

| Skill says "avoid"           | Live code                                                                    |
|------------------------------|------------------------------------------------------------------------------|
| `getPreviewBadgeText()`      | **exists** — `CreateSurveyPage`                                              |
| `isPreviewReadOnly()`        | **exists** — `CreateSurveyPage`                                              |
| `getNoParticipantsMessage()` | **exists** — `CreateSurveyPage`                                              |
| `getPreviewQuestionCount()`  | **exists** — `CreateSurveyPage`                                              |
| `getSurveyNameError()`       | not present (step `Survey name error should be {string}` reads it inline) ✓ |

**Size limit contradicted too** — skill says "10–15 reusable business methods, split if exceeded":

| Page object         | Public methods | LOC | vs limit      |
|---------------------|----------------|-----|---------------|
| `CreateSurveyPage`  | **52**         | 500 | **3.5× over** |
| `ManageSurveysPage` | 16             | 165 | marginal      |
| `SurveyDetailPage`  | 10             | 100 | ✓            |
| `SurveyManagerPage` | 9              | 94  | ✓            |
| `MySurveysPage`     | 4              | 49  | ✓            |

This is the single most damaging inconsistency: a generator following the skill literally would refuse to write methods
the framework already ships, or would split a page the team deliberately kept whole.

### 8. New components / enums — ⚠️ MINOR GAPS

- **`Dropdown`** — survey constants `TEMPLATE` / `CO_AUTHORS` documented ✓. Four newer constants undocumented:
  `EA_DATE_FORMAT`, `SELECT_USER_GROUPS`, `USER_GROUP_MEMBERSHIP`, `NUMBER_OF_ROWS_TO_SHOW_BY_DEFAULT`.
- **`Toggle`** — `SURVEY_EMAIL_NOTIFICATIONS("Email Notifications","surveyEmailNotif")` documented ✓
- **`Card`** — 5 survey constants + `dataTest` values all match the skill verbatim ✓
- **`RadioButton`** — gained `SUM("Sum","sum")` and `COUNT("Count","count")`; skill implies only the two access
  constants.
- **`TopNavigationBar`** — all 6 documented methods match ✓ (still correctly flagged as a page object, not an enum)

The *rule* ("add an enum constant, don't add a step") is correct and is the live practice ✓

### 9. New framework patterns — ⚠️ PARTIALLY CAPTURED

- The wizard page-object pattern for `CreateSurveyPage` is documented ✓ — but its stated size/validation discipline no
  longer matches the file (§7).
- **Undocumented:** `.ai/dom/*.html` DOM snapshots (7 files, incl. `survey-manager.html`,
  `create-survey step 2/3/4.html`) are the live input for locator design.
- **Undocumented:** the companion skill `.ai/skills/page-object-planning.md`, which reads `automation-script.md` and
  produces plan-only Page Object designs from those DOM snapshots. The two skills are coupled but neither references the
  other.
- **Undocumented:** the survey suite is now the framework's exemplar of **spreadsheet-driven assertion steps**
  (`FileUtil` xlsx helpers + `Downloaded survey file …` step) and **DataTable-driven steps**
  (`User answers the survey:`, `Overview should show info cards:`).

### 10. Removed / deprecated patterns — ⚠️ ONE FALSE CLAIM

- `FRAMEWORK_REDESIGN.md` "aspirational only" caveat still correct ✓ (`config/`, `actions/`, `api/`, `exceptions/`,
  `core/wait/` still do not exist). Two further root docs exist and are unmentioned: `FRAMEWORK_ANALYSIS_REPORT.md`,
  `Locator-Maintenance-AI-Plan.md`.
- MSSQL restore assets + `db.restore.enabled` + `@EA_DB_Update` hook — all verified in `Hooks.java` ✓
- **False claim:** *"Survey feature files currently use **no `Background`**"*. **6 of 8** survey features now use
  `Background` (`CreateSurvey`, `ManageSurveys`, `SurveyDetail`, `SurveyLifecycle`, `SurveyParticipants`,
  `SurveyQuestions`); only `SurveyAccess` and `SurveyMenuVisibility` don't. The instruction "do not force a `Background`
  in" now steers generation away from the established shape.

---

## Requested Output

### 1. Still-valid sections

- Folder layout & feature-folder ≠ package-name divergences (§ Actual Framework Layout, minus the pages line)
- BaseSteps / PageObjectManager **rules** (two-registration rule, lazy per-thread caching, no `new` in steps)
- Mandatory Reuse Sources + search order; Step Discovery Procedure
- Navigation Understanding Rules (Hamburger Menu) — every listed step verified verbatim
- Canonical Common Step Library — all listed phrasings verified present (one alternation drift, §4)
- WaitUtils Usage conventions; Helper Layer Usage; Step Definition Rules
- Component Enum Standards **rule** ("add a constant, not a step")
- Database Hook Rules
- Concrete Flow Reuse Rules, Banned Generic Phrasing, Forbidden Wrapper Steps, Step Decomposition Rules, Reuse-First
  Rules, User Creation & Login Mapping, Dashboard/Chart Setup Templates, Scenario Composition, Guardrails, Strict
  Validation Rules, Project Index Rules, Existing Feature File Reuse Rules

### 2. Outdated sections

| Skill location                                      | Problem                                                                                                                      |
|-----------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------|
| § Actual Framework Layout — pages line (~41)        | missing `SurveyDetailPage`                                                                                                   |
| § BaseSteps rules — accessor list (~65)             | missing `surveyDetailPage()`                                                                                                 |
| § Canonical Common Step Library — Tables (~200)     | action-column alternation missing `Survey`                                                                                   |
| § Canonical Common Step Library — Assertions (~216) | 5 `CommonUiSteps` assertion steps missing                                                                                    |
| § Survey Manager Module Standards (~272–283)        | "four page objects" (now 5); reusable-step list has 3 of 31 entries; `Background` claim inverted; sidebar option count wrong |
| § Component Enum Standards (~576–583)               | missing 4 `Dropdown` + 2 `RadioButton` constants                                                                             |
| § Step Definition Rules (~554)                      | `TableUtil` shown as `getColumnIndex` only                                                                                   |
| § WaitUtils Usage (~560)                            | missing `isDisplayed(By)`, `waitForClickable(WebElement)`                                                                    |

### 3. Missing new standards

1. `SurveyDetailPage` + `surveyDetailPage()` accessor (5th survey page object).
2. The 28 new `SurveyManagerSteps` reusable steps — without these, a generator will duplicate question-authoring,
   participant, filter and export steps.
3. `FileUtil` xlsx/pdf API as the standard for download-and-verify assertions.
4. `TableUtil.getColumnValues` / `getTableColumnValue`.
5. Cross-package reuse note: `dashboardFilters/` has 2 classes; `Breadcrumbs should shown {string}` lives in
   `userGroupManagement/`; `Select AD (user|group)` lives in `usersInRepository/`.
6. `.ai/dom/*.html` snapshots + the `page-object-planning` companion skill as the locator-design workflow.
7. DataTable-driven step pattern (`User answers the survey:`, `Overview should show info cards:`,
   `Manage Surveys table should contain columns:`).

### 4. Wrong instructions

1. **"Survey feature files currently use no `Background` … do not force a `Background` in"** — inverted; 6/8 survey
   features use `Background`.
2. **"The Survey sidebar lists four options: Manage Surveys, Create Survey, My Surveys, Templates"** — the sidebar has
   **three** links (`survey-sidebar-manage-link`, `survey-sidebar-my-surveys-link`, `survey-sidebar-templates-link`),
   confirmed in `SurveyManagerPage`, in `.ai/dom/survey-manager.html`, and by `SurveyMenuVisibility.feature`
   TC-SURV-N002. "Create Survey" is a **card** on Manage Surveys (`Card.Create_Survey`), not a sidebar option. *(This
   was introduced by recommendation #2 of the 2026-07-14 report — it should be reverted.)*
3. **"backed by four page objects"** — it is five.
4. **Page Object "avoid these methods" list** — 4 of the 5 named methods ship in `CreateSurveyPage`.
5. **Page Object size limit "10–15 methods, else split"** — `CreateSurveyPage` has 52 and was deliberately kept whole.
6. **Workflow step 7 / Output Checklist: "Run `mvn -q -DskipTests test-compile`"** — conflicts with the standing
   instruction that the agent must not run Maven builds unprompted.
7. Table-action alternation omits `Survey`, so a generated `User click More on action column of "X" Survey` would look
   invalid against the skill while being valid against the code.

### 5. Recommended updates (when the skill is edited)

1. Add `SurveyDetailPage` to the pages line and `surveyDetailPage()` to the BaseSteps accessor list.
2. Rewrite § Survey Manager Module Standards: five page objects; **three** sidebar options (drop "Create Survey", note
   it is a card); replace the "no `Background`" rule with "follow the existing file — most survey features use
   `Background: Given Login as "admin@prolaborate.com"` + repository/burger/Surveys/Manage Surveys navigation"; embed
   the full 31-step reusable list.
3. Reconcile the Page Object Design Rules with reality — either (a) relax them to "prefer step-level validation;
   page-object getters are acceptable for wizard/preview state, as in `CreateSurveyPage`", and raise/qualify the size
   limit for wizard pages, or (b) if the 10–15 rule is the intended forward standard, say so explicitly and mark
   `CreateSurveyPage` as grandfathered. Remove the four method names that now exist from the "avoid" list either way.
4. Append `|Survey` to the documented action-column alternation; add the 5 missing `CommonUiSteps` assertion steps to
   the Assertions list.
5. Expand § Step Definition Rules / WaitUtils with `TableUtil.getColumnValues` / `getTableColumnValue`,
   `WaitUtils.isDisplayed(By)` / `waitForClickable(WebElement)`, and a new `FileUtil` bullet for download verification.
6. Add the missing enum constants (`Dropdown`: `EA_DATE_FORMAT`, `SELECT_USER_GROUPS`, `USER_GROUP_MEMBERSHIP`,
   `NUMBER_OF_ROWS_TO_SHOW_BY_DEFAULT`; `RadioButton`: `SUM`, `COUNT`).
7. Add a "Search beyond the obvious package" note listing the three confirmed cross-package reuse cases.
8. Add a § DOM & Planning Inputs section covering `.ai/dom/*.html` and the `page-object-planning` skill.
9. Change Workflow step 7 and the Output Checklist from "run `mvn test-compile`" to "report the compile command for the
   user to run; do not run Maven unprompted".

---

## Notes on `.ai/project-index.md`

The index is **current** — it already documents `SurveyDetailPage`, all 8 survey feature files with their TC IDs, and
the 5 `Card` constants. It is a more reliable reuse source than the skill right now. Two small gaps: it does not list
the 31 `SurveyManagerSteps` phrasings individually, and it omits the `Card` `dataTest` values.

*No skill file was modified — report only, per request.*
