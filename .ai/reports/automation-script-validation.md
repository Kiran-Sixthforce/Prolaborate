# Validation Report — `.ai/skills/automation-script.md` vs Current Source

**Date:** 2026-09-01
**Scope:** Full revalidation of the automation-script skill against live project code (`src/main`, `src/test`, `src/test/resources`, `.ai/`).
**Previous report:** 2026-08-17 (its recommendations were applied to the skill; the framework has since moved again).
**Skill file:** unchanged by this report — validation only.

**Verdict:** Skill is **~70% accurate**, down from ~85% at the last review. The rule layer (reuse-first policy, decomposition, banned phrasing, navigation, DB hooks, workflow) is still sound. The **inventory layer is materially stale**: the Survey Manager module tripled in size since the last commit and the skill still describes the pre-expansion shape. Three claims are now **factually wrong in a way that will produce broken code** (§4).

### What changed in the framework since the last report
Everything below is uncommitted work on top of `fc82b59` (verified via `git status`):

| Kind | New artifacts |
|---|---|
| Page objects | `SurveyRespondPage`, `SurveyTemplatesPage` |
| Step classes | `surveyManager/SurveyWizardSteps`, `SurveyRespondSteps`, `SurveyTemplateSteps`, `SurveyNotificationSteps` |
| Feature files | `surveyManager/SurveyNotifications.feature`, `SurveyRespond.feature`, `SurveyTemplates.feature` |
| Modified | `CreateSurveyPage`, `ManageSurveysPage`, `MySurveysPage`, `SurveyDetailPage`, `SurveyManagerPage`, `TopNavigationBar`, `Toggle`, `Dropdown`, `RadioButton`, `SurveyManagerSteps`, 8 survey feature files |

---

## Analysis by dimension

### 1. Folder / package structure — ✅ NO CHANGE

All 13 step packages named in the skill exist, unchanged. All documented feature↔package divergences still hold:

| Feature folder | Step package | Status |
|---|---|---|
| `accessPermissions/` | `accessPermission/` | ✓ |
| `userAndLicenseManagement/` | `usersAndLicenseManagement/` | ✓ |
| `charts/dynamicChats/` (typo) | `charts/dynamicCharts/` | ✓ |
| `multiDashboardFilter/`, `multiDashboardFilterQuery/`, `dashboardFilter/` | no 1:1 (`dashboardFilters/`) | ✓ |
| `surveyManager/` | `surveyManager/` | ✓ |

`src/test/resources/templates/FilterTemplates.feature` still exists ✓
`helpers/` still holds exactly `charts/ChartConfigurationHelper` + `reports/ReportConfigurationHelper` ✓

### 2. New / deleted step-definition classes — ❌ MAJOR GAP

`common/` holds exactly **20** classes (matches "~20") ✓. `accessPermission/` and `dashboardFilters/` unchanged ✓.

**`surveyManager/` grew from 1 class to 5.** The skill states, twice, that survey steps live in a single class:

> `surveyManager/SurveyManagerSteps` is the Survey Manager module
> *"All of the following are defined in `surveyManager/SurveyManagerSteps`."*

Actual layout:

| Class | Lines | Steps | Concern |
|---|---|---|---|
| `SurveyManagerSteps` | 524+ | 33 | sidebar, Manage Surveys table, questions, participants, detail, export |
| `SurveyWizardSteps` | 529 | 22 | wizard validation, question-type selector, element/attribute modal, table column controls, download timing |
| `SurveyTemplateSteps` | 180 | 14 | Templates page: System/Custom sections, preview modal, delete |
| `SurveyRespondSteps` | 234 | 9 | participant Respond screen, My Surveys listing, answer retention |
| `SurveyNotificationSteps` | 154 | 6 | invite message, in-app bell notifications, Mailpit email assertions |

**Consequence:** a reuse search that follows the skill and looks only in `SurveyManagerSteps` misses **51 of 84** survey steps and will re-create them as duplicates — an ambiguous-glue failure, not just noise.

### 3. New reusable Cucumber steps — ❌ MAJOR GAP (53 undocumented)

**3a. Two new steps in `SurveyManagerSteps` (skill documents 31 of 33):**
```
User update a Q{int} question {string}
Recommendation percentage should be calculated correctly for source {string} attribute {string}
```

**3b. `SurveyWizardSteps` — 22 steps, none documented:**
```
User enter survey description {string}
User enter a survey name of {int} characters
Survey {string} date error should be {string}
Create Survey wizard should still be displayed
Survey wizard control {string} should be disabled
Survey wizard control {string} tooltip should be {string}
Question type selector should offer only:            (DataTable)
Question type selector should not offer:             (DataTable)
User open the element attribute modal
Attribute modal should offer the following tagged value types:   (DataTable)
Generated questions should be:                       (DataTable)
Survey {string} should not be listed in the Manage Surveys table
survey {string} status badge should use style {string}
Manage Surveys column {string} should not offer sort or filter control
Responses tab should not be available
User clears the downloaded file {string}
Downloaded survey file {string} should be available within {int} seconds
PB Alert message {string} should not be displayed
User select element {string}
User select element {string} with type {string} and stereotype {string}
User select attributes for element {string}:         (DataTable)
User applies recommended value to model for source {string} attribute {string}
```

**3c. `SurveyTemplateSteps` — 14 steps, none documented:**
```
Templates page should list system templates:         (DataTable)
System Templates section should be displayed
Custom Templates section should be displayed
User open template {string} preview
Template preview should be displayed for {string}
Template preview should show {int} questions and primary type {string}
Template preview should contain {int} questions
Template preview should list questions:              (DataTable)
Template {string} should be listed
Template {string} should not be listed
User delete template {string}
Custom Templates section should list {string} exactly {int} time
Delete option should be available for template {string}
Delete option should not be available for template {string}
```

**3d. `SurveyRespondSteps` — 9 steps, none documented:**
```
My Surveys should list the following surveys:        (DataTable)
Survey {string} should not be listed in My Surveys
completed survey should be in read-only mode
My Survey page should display message {string} when hover in survey name {string}
Respond header badge should be {string}
Respond progress should be {string}
User enters only spaces in question {string}
Survey answers should be retained:                   (DataTable)
Completed survey answers should be:                  (DataTable)
```

**3e. `SurveyNotificationSteps` — 6 steps, none documented:**
```
User enter invite message {string}
In-app notification {string} should be received
In-app notification {string} should not be received
survey invitation email should be received for {string}
survey invitation email should be received for {string} with the following details:   (DataTable)
survey invitation email should not be received for {string}
```

**3f. New in `common/CommonUiSteps` — undocumented:**
```
Mailpit inbox is cleared
```

### 4. Changed common step annotations — ⚠️ THREE WRONG, rest valid

Every canonical step listed in the skill's "Canonical Common Step Library" was verified present in glue. Three entries are quoted with wrong text:

| Skill says | Actual annotation | Impact |
|---|---|---|
| `User config single level "{string}" chart` | `User config single level {string} chart` | Feature line copied verbatim from the skill gets **no glue match** — the skill wraps `{string}` in literal quotes. |
| `User choose "{string}" chart type` | `User choose {string} chart type` | Same failure mode. Appears in the "Choose chart" setup template, which the skill tells you to copy exactly. |
| `User click on Header Profile icon` | `^User click on Header (Profile\|Notification) icon$` | Still matches, but the skill hides the `Notification` variant that `SurveyNotificationSteps` scenarios depend on. |

Also under-documented in `common/` (present in glue, absent from the skill's library):
`User expand filter row {int}`, `User click the applied filter chip edit icon`, `Remove filter value {string} in Filter by Conditions window`, `User initiates report download with file name {string}`, `User downloads the completed report {string}`, `^Select AD (user|group) with (AccessProfile|UserGroupMembership) "…"$` (in `common/UserSteps`, distinct from the `usersInRepository` variants the skill names).

Cross-package reuse claims re-verified — **all still correct** ✓
- `Breadcrumbs should shown {string}` → `userGroupManagement/UserGroupManagementSteps` ✓
- `^Select AD (user|group)$` / `^Select AD (user|group) "…"$` / `Select the active directory domain` → `usersInRepository/UsersInRepositorySteps` ✓

### 5. New helper classes — ✅ NO CHANGE

`helpers/` unchanged (2 classes). The skill's Helper Layer Usage section is fully valid.

Worth noting: the four new survey step classes did **not** become helpers — they are peer step classes. The skill's helper guidance ("reusable multi-step flow orchestration") correctly did not apply here.

### 6. New utility methods — ⚠️ PARTIALLY OUTDATED

**`MailUtil` — 5 new methods, and the util is not mentioned anywhere in the skill's util rules:**
```
static int     getMailCountFor(String recipient)
static boolean waitForMailFor(String recipient, int timeoutSeconds)
static String  getLatestMailSubjectFor(String recipient)
static String  getLatestMailBodyFor(String recipient)
static void    deleteAllMails()
```
Backed by the Mailpit REST API, hardcoded to `http://localhost:8025/api/v1` (not driven by `config.properties`). `SurveyNotificationSteps` routes **all** email assertions through these — the same "no inline parsing" rule the skill states for `FileUtil` now applies to mail, but is unwritten.

**`FileUtil` — 2 new methods:**
```
static boolean deleteDownloadedFile(String fileName)
static long    millisUntilDownloaded(String fileName, int timeoutSeconds)
```
These back `User clears the downloaded file {string}` and `Downloaded survey file {string} should be available within {int} seconds`.

**`WaitUtils` — one wrong claim.** The skill says:
> `sleep(int ms)` (and a no-arg `sleep()` overload)

There is **no no-arg `sleep()`**. `WaitUtils` exposes `sleep(int ms)` only. Generated code calling `sleep()` will not compile.

`ActionUtils`, `ClickUtils`, `TableUtil`, `ConfigReader`, `QueryReader`, `FeatureUtil`, `MFAUtil`, `MFAQRUtil` — all documented signatures verified correct ✓

### 7. New Page Object rules — ❌ THE EXAMPLES ARE DEAD CODE

The design *rules* (create only for reusable business actions; locator-resolvability test; locator preference order) are all still correct and still match how the new pages were written ✓.

The **worked examples are stale**. The skill's "Exception: wizard / multi-stage pages" paragraph reads:

> `isPreviewReadOnly()`, `getPreviewBadgeText()`, `getPreviewQuestionCount()`, `getNoParticipantsMessage()` **all ship today and are correct**.

Verified across the entire repo: `isPreviewReadOnly`, `getPreviewBadgeText`, `getNoParticipantsMessage` — **zero occurrences**. `getPreviewQuestionCount()` exists but has **moved to `SurveyTemplatesPage`**, where it reads the template preview modal, not a wizard stage. The skill's central justification for the wizard exemption points at methods that no longer exist.

**Every size figure in "Page Object Size Limit" is wrong** (counts exclude constructors):

| Page | Skill claims | Actual |
|---|---|---|
| `CreateSurveyPage` | ~52 | **23** |
| `ManageSurveysPage` | ~16 | **6** |
| `SurveyDetailPage` | ~10 | **3** |
| `SurveyManagerPage` | ~9 | **5** |
| `MySurveysPage` | ~4 | **1** |
| `SurveyRespondPage` | — | **5** (new) |
| `SurveyTemplatesPage` | — | **15** (new) |

The pages were **refactored down**, not up. `CreateSurveyPage` at 23 methods no longer needs a special "don't split it" exemption argued from a 52-method count; and `SurveyTemplatesPage` at 15 sits exactly at the stated 10–15 ceiling for a single-screen page — the guideline now describes reality and the alarmist framing around it is obsolete.

`getSurveyNameError()` is still correctly named as a method that must NOT exist — confirmed absent ✓

### 8. New components / enums — ⚠️ TOGGLE OUTDATED

`Dropdown` (26 constants), `RadioButton` (4), `Card` (5) — every constant the skill names verified present, none added, none removed ✓

**`Toggle` gained 5 constants the skill does not list** — the Notification Settings → Surveys event toggles:
```
SURVEY_NOTIFY_INVITED           "Invited"          / id SurveyInvited
SURVEY_NOTIFY_SCOPE_MODIFIED    "Scope Modified"   / id SurveyScopeModified
SURVEY_NOTIFY_COMPLETED         "Completed"        / id SurveyCompleted
SURVEY_NOTIFY_EXPIRY_REMINDER   "Expiry Reminder"  / id SurveyExpiry
SURVEY_NOTIFY_CO_AUTHOR_ADDED   "Co-Author Added"  / id SurveyCoAuthor
```
These are the **best available worked example of the skill's own enum rule** — the class comment in `Toggle.java` says so explicitly ("Added as enum constants so the existing generic toggle step drives them — no new step"). The skill still cites only the `Card` example.

**`TopNavigationBar` gained 4 methods** (skill lists 6 of 10):
```
openNotificationPanel()
getNotificationTexts()
hasNotificationContaining(String)
isNotificationPanelDisplayed()
```
`SurveyNotificationSteps` reads in-app notifications through these rather than owning bell locators.

### 9. New framework patterns — ❌ NOT CAPTURED

**9a. One module package, many step classes — split by concern.** The skill says *"Keep step definitions in a separate class for the feature/module"* and *"Place new step in module-specific class"*, implying one class per module. The shipped pattern is now: keep the existing module class untouched and add a **new peer class in the same package** scoped to a concern (wizard / respond / templates / notifications). `SurveyWizardSteps` documents the rationale in its javadoc:

> *Kept separate from `SurveyManagerSteps` so the shipped survey glue is left untouched; Cucumber scans the whole `stepDefinitions` package, so no runner change is needed.*

**9b. Javadoc-recorded reuse ledger.** All four new classes open with a "Reuse-first:" javadoc block enumerating which existing steps were reused and naming each deliberate non-reuse with a reason (e.g. *"Description is a `<textarea>`, so the generic input step's `following::input[1]` cannot reach it"*). This is now the house convention for justifying a new step and is not in the skill.

**9c. Email + in-app notification assertion layer.** New vertical: `MailUtil` (Mailpit) for email, `TopNavigationBar` for the in-app bell, `Toggle.SURVEY_NOTIFY_*` for the settings. No skill guidance exists.

**9d. DataTable-first is now dominant, not exemplary.** 11 of the 51 new steps take a `DataTable`. The skill already calls the survey suite "the house exemplar for DataTable-driven steps" ✓ — that guidance held up and should be strengthened, not changed.

**9e. New DB restore asset.** `src/test/resources/ms_prolaborateSurvey.sql` (and `my_prolaborate_with serverAD.sql`) exist; the skill names only `ms_ea_db.sql` and `ms_prolaborate.sql`.

### 10. Removed / deprecated patterns — ⚠️ ONE DEAD API STILL RECOMMENDED

**`ScenarioContext` is dead code.** The skill says:

> `ScenarioContext` (via `context()` where wired) is available to pass state between steps within a scenario.

Repo-wide search: `ScenarioContext` appears in **exactly one file — its own definition**. There is **no `context()` accessor** in `BaseSteps` and no `ScenarioContext` field in `PageObjectManager`. Any generated step calling `context()` will not compile. State is currently passed via `ThreadLocal` in `Hooks`/`BaseSteps` or via instance fields on step classes.

Nothing else was removed. No step, page accessor, enum constant, or util method named by the skill has been deleted (apart from the three `CreateSurveyPage` preview getters in §7).

---

## 1. Still valid sections ✅

These need no edit:

- **Use This Skill When / Inputs Expected**
- **Project Conventions** — feature and step paths correct
- **Actual Framework Layout** — the `FRAMEWORK_REDESIGN.md` warning, `base/`, `core/`, `utils/` inventories, the 13 step packages, and the `accessPermission/` + `dashboardFilters/` two-class warnings
- **Reusable steps live outside their "obvious" package** — all 3 cross-package claims re-verified
- **Feature folder name != step-definition package name** — all divergences hold
- **BaseSteps / PageObjectManager Rules** — the two-registration rule was followed exactly for `SurveyRespondPage` / `SurveyTemplatesPage`; this section proved its worth
- **Page Object Design Rules** — the create/don't-create lists, the locator-resolvability test, locator preference order
- **Locator Rules**
- **Mandatory Reuse Sources (Search Order)**
- **Navigation Understanding Rules (Hamburger Menu)** — burger-menu steps unchanged
- **Concrete Flow Reuse Rules** (except the two quoting bugs in §4)
- **Banned Generic Phrasing / Forbidden Wrapper Steps / STRICT VALIDATION RULES**
- **Feature Line Generation Pattern / Feature Template**
- **New Step Creation Policy / Step Discovery Procedure / STEP DECOMPOSITION RULES / Reuse-First Rules**
- **User Creation and Login Mapping Rules** — `User enter the user credentials` and `… userNo {int}` both verified present
- **Dashboard And Chart Setup Templates** — apart from the two quoting bugs
- **Scenario Composition Rules / Feature File Rules / Output Checklist / Guardrails**
- **Database Hook Rules** — `Hooks.java` structure, `db.restore.enabled` gate, `@EA_DB_Update` tag, `DatabaseFactory` selection all verified unchanged
- **Workflow** — including "do not run Maven automatically"
- **Project Index Rules** — `.ai/project-index.md` is **current** (it already documents both new page objects, all four new step classes, and the new `MailUtil` API). It is a more reliable reuse source than the skill right now.
- **Component Enum Standards** — the rule itself; only the `Toggle` constant list is stale
- **Existing Feature File Reuse Rules**

## 2. Outdated sections ⚠️

| Section | Problem |
|---|---|
| **Actual Framework Layout → `pages/`** | Missing `SurveyRespondPage`, `SurveyTemplatesPage` (12 pages listed, 14 exist) |
| **Actual Framework Layout → `stepDefinitions/`** | `surveyManager/` described as one class; it is five |
| **Actual Framework Layout → `TopNavigationBar`** | 6 of 10 methods listed; the 4 notification methods missing |
| **Survey Manager Module Standards (intro)** | "backed by **five** page objects" → seven. Per-page responsibility descriptions are wrong: `ManageSurveysPage` no longer owns *"No surveys found"*, `MySurveysPage` no longer owns *"No surveys assigned to you"* (it has one method, `isSurveyListed`), `SurveyDetailPage` never had *"export/close/revert availability, participant statuses"* — it has 3 methods. |
| **Survey steps that already exist** | 31 of 84 steps listed; the "All … are defined in `SurveyManagerSteps`" framing is wrong |
| **Pattern notes → Background** | "6 of 8" → **9 of 11**. `SurveyAccess` + `SurveyMenuVisibility` are still the only exceptions ✓ |
| **Exception: wizard / multi-stage pages** | 3 of 4 cited methods deleted; the 4th moved to another page |
| **Page Object Size Limit** | All 5 reference counts overstated 2–3× |
| **Component Enum Standards → `Toggle`** | 5 constants missing |
| **Canonical Common Step Library** | `Mailpit inbox is cleared`, the `Notification` header-icon variant, and ~6 other `common/` steps missing |
| **Step Definition Rules → `FileUtil`** | 2 new methods missing; `MailUtil` not covered at all |
| **Database Hook Rules** | `ms_prolaborateSurvey.sql` not listed among restore assets |
| **DOM & Planning Inputs** | No snapshot exists for the Respond page, Templates page, or Notification Settings — three screens that now have shipped page objects. The skill mandates reading a snapshot before designing locators; for these screens that is impossible. |

## 3. Missing new standards 🆕

1. **Multi-class module packages** — how to decide between extending `SurveyManagerSteps` and adding a peer class; the "don't touch shipped glue, Cucumber scans the package, no runner change needed" rationale.
2. **Reuse-ledger javadoc convention** — every new step class opens with a "Reuse-first:" block listing reused steps and justifying each non-reuse.
3. **Notification / email assertion layer** — `MailUtil` (Mailpit, `localhost:8025`) for email, `TopNavigationBar` for in-app, `Toggle.SURVEY_NOTIFY_*` for settings; never parse mail inline.
4. **`Toggle` as the canonical enum-extension example** — better than the `Card` example currently used, because `Toggle.java` documents the reasoning in-source.
5. **Download-lifecycle steps** — `User clears the downloaded file {string}` before an export scenario, `Downloaded survey file {string} should be available within {int} seconds` for timing assertions.
6. **Negative-alert assertion** — `PB Alert message {string} should not be displayed` (`SurveyWizardSteps`) is the counterpart to the documented positive form.
7. **Element/attribute-driven survey generation** — `User select element {string} with type {string} and stereotype {string}`, `User select attributes for element {string}:`, `Generated questions should be:`, `User applies recommended value to model for source {string} attribute {string}`. A whole EA-model-backed survey flow with no skill coverage.

## 4. Wrong instructions ❌

Ranked by blast radius. The first three produce code that fails at compile or glue time.

1. **`ScenarioContext` / `context()`** — recommends a non-existent accessor for a class that is dead code. *Won't compile.*
2. **`WaitUtils.sleep()` no-arg overload** — does not exist. *Won't compile.*
3. **`User config single level "{string}" chart` and `User choose "{string}" chart type`** — literal quotes around the placeholder; real annotations have none. Both sit inside setup templates the skill instructs you to copy verbatim. *Undefined step.*
4. **"All of the following are defined in `surveyManager/SurveyManagerSteps`"** — 51 of 84 survey steps are not. Steers the reuse search into the wrong file and causes duplicate-step creation.
5. **"`CreateSurveyPage` carries ~52 methods … do not split it"** — it carries 23. The exemption may still be worth keeping on wizard-cohesion grounds, but not on this evidence.
6. **"`isPreviewReadOnly()`, `getPreviewBadgeText()`, `getPreviewQuestionCount()`, `getNoParticipantsMessage()` all ship today and are correct"** — three do not exist; one moved.
7. **"backed by five page objects"** (Survey Manager) — seven, and three of the five per-page descriptions no longer match the code.
8. **"6 of 8 survey features use `Background`"** — 9 of 11.

## 5. Recommended updates

Ordered by risk reduction. **No edits applied — awaiting approval.**

1. **Fix the three compile/glue breakers** (§4.1–4.3): delete the `ScenarioContext`/`context()` sentence (or add it back to `BaseSteps` if state-passing is wanted — a code decision, not a doc one); drop the no-arg `sleep()` claim; strip the literal quotes from the two chart step phrasings.
2. **Rewrite § Survey Manager Module Standards** as a five-class / seven-page inventory. Replace the flat 31-step list with a per-class table (class → concern → steps) so the reuse search lands in the right file. Correct the per-page responsibility descriptions against actual method lists. Update Background to 9 of 11.
3. **Add the 53 undocumented survey steps** (§3a–3e) to the reusable inventory, grouped by owning class, marking DataTable steps.
4. **Refresh § Page Object Size Limit** with measured counts (23 / 6 / 3 / 5 / 1 / 5 / 15) and rewrite the wizard-exemption justification without the deleted preview getters — argue it from stage-scoped locators, which is the surviving rationale.
5. **Add the 5 `Toggle.SURVEY_NOTIFY_*` constants** and promote `Toggle` to the primary worked example of the enum-extension rule.
6. **Add the notification/email standard** (§3 new-standards item 3) to § Step Definition Rules, alongside the existing `FileUtil` rule; add `MailUtil`'s 6 methods and `FileUtil`'s 2 new ones.
7. **Add the multi-class module-package pattern** to § New Step Creation Policy, replacing the implicit one-class-per-module assumption.
8. **Add the reuse-ledger javadoc convention** to § Step Definition Rules — it is already followed by 100% of new classes.
9. **Add the 4 `TopNavigationBar` notification methods**, the `Notification` header-icon step variant, `Mailpit inbox is cleared`, and the ~6 other missing `common/` steps to the canonical library.
10. **Add `ms_prolaborateSurvey.sql`** to § Database Hook Rules.
11. **Capture DOM snapshots** for the Respond page, Templates page, and Notification Settings into `.ai/dom/`, then reference them in § DOM & Planning Inputs — otherwise the "read the snapshot before designing locators" rule is unfollowable for three shipped screens.
12. **Consider a staleness guard:** the numeric claims (method counts, step counts, "N of M features") have now been wrong at two consecutive reviews. Either drop the exact figures in favour of "see `.ai/project-index.md`" — which *is* current — or accept that they need refreshing every cycle.

---

## Cross-check: `.ai/project-index.md`

**Current and accurate.** It already documents `SurveyRespondPage`, `SurveyTemplatesPage`, all four new step classes with their TC-ID ranges, and the full new `MailUtil` API including the Mailpit endpoint. Where the skill and the index disagree, **the index is right**. This strengthens the case for recommendation #12: let the index carry the inventory and let the skill carry the rules.

## Verification method

- Full file enumeration of `src/main/java` (39 files) and `src/test/java` (57 files).
- Regex extraction of every `@Given/@When/@Then/@And/@But/@ParameterType` annotation across all step packages; each skill-quoted phrase matched against actual annotation text.
- Direct read of `BaseSteps`, `PageObjectManager`, `Hooks`, `TestRunner`, all four component enums, `MySurveysPage`, and the javadoc headers of the four new step classes.
- Public-method inventory per page object.
- Repo-wide searches for each method and class the skill names, to catch deletions (`ScenarioContext`, `isPreviewReadOnly`, `getPreviewBadgeText`, `getNoParticipantsMessage`, `getSurveyNameError`, `sleep()`).
- `git status` to separate committed baseline from new work.
- No Maven build was run.
