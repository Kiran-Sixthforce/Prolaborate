---
name: automation-script
description: Generate Prolaborate Cucumber automation from Excel testcases by creating feature files and separate step definition classes, reusing existing steps first and adding only missing steps.
---

## Purpose of This Skill

This file contains AUTOMATION GENERATION RULES only.

It is NOT a complete inventory of the automation framework.

For current classes, methods, step definitions, Page Objects,
utilities, helpers, enums, and other framework inventory,
use `.ai/project-index.md`.

Do not update this skill merely because a new class, method,
step, or Page Object was added.

Update this skill only when a framework change introduces,
modifies, or removes a RULE that affects how automation should
be generated.

# Automation Script

## Use This Skill When
- The user provides an Excel testcase document (`.xlsx`) and asks to automate it.
- The user asks to create or update Cucumber `.feature` files and Java step definitions.
- The user wants reuse of existing steps before creating new ones.

## Inputs Expected
- Testcase source file path (usually `.xlsx`).
- Target module name (for folder placement).
- Scope:
    - `single` testcase
    - `multiple` selected testcases
    - `all` testcases in sheet

## Project Conventions (Prolaborate)
- Feature files location: `src/test/resources/featureFiles/<module>/`
- Step definitions location: `src/test/java/org/test/prolaborate/stepDefinitions/<module>/`
- Keep step definitions in a separate class for the feature/module.
- Reuse existing shared steps where available:
    - `Login as {string}`
    - `User open repository`
    - `User click on burger menu`
    - `User click on the "{option}" option under (Repository Configuration|Portal Settings|License Configuration)`
    - `User click "{button}" (button|icon)`
    - `Sign out the user`

## Actual Framework Layout (Source of Truth)
> `FRAMEWORK_REDESIGN.md` in the repo is an **aspirational proposal only**. Its `config/`, `actions/`, `api/`, `exceptions/`, `core/wait/`, `LoggerUtil`, `UIActions` classes DO NOT exist. Always validate against real code, never that doc.

Production code — `src/main/java/prolaborate/`
- `base/BaseClass.java` — session `initialize()`/`quit()`/`getTitle()`/`getUrl()`
- `core/context/ScenarioContext.java` — per-scenario `put/get/contains/clear`
- `core/driver/{DriverManager, DriverFactory}` — thread-local driver (parallel-safe)
- `core/db/{DatabaseService, DatabaseFactory, MySqlDatabaseUtils, MsSqlDatabaseUtils}`
- `pages/{BasePage, LoginPage, RepositoryPage, AccessPermissionPage, CreateDashboardPage, MyProfilePage, ArtifactPropertiesPage, MySurveysPage, ManageSurveysPage, SurveyManagerPage, CreateSurveyPage, SurveyDetailPage, SurveyResponsesPage, SurveyRespondPage, SurveyTemplatesPage}` — the current class list is maintained in `.ai/project-index.md`; check it there before assuming a page is missing
- `pages/components/{TopNavigationBar, Dropdown, RadioButton, Toggle, Card}` — Dropdown/RadioButton/Toggle/Card are **enums**; `TopNavigationBar` is NOT an enum — it is a page object (`extends BasePage`) reached via the `topNavigationBar()` accessor (methods: `clickHeaderLogo`, `clickHomeButton`, `clickProfileIcon`, `clickTopNavigationBarBackButton`, `openTopMenu(ariaLabel)`, `clickTopMenuItem(ariaLabel)`, `isTopMenuVisible(menuName)`, `openNotificationPanel()`, `getNotificationTexts()`, `hasNotificationContaining(text)`, `isNotificationPanelDisplayed()`)
- `utils/{WaitUtils, ClickUtils, ActionUtils, TableUtil, ConfigReader, MailUtil, MFAUtil, MFAQRUtil, QueryReader, FeatureUtil, FileUtil}`

Test code — `src/test/java/org/test/prolaborate/`
- `base/{BaseSteps, PageObjectManager}`
- `hooks/Hooks.java` — `@Before`/`@After` lifecycle + DB restore
- `runnerClass/TestRunner.java` — glue = `org.test.prolaborate.stepDefinitions` + `org.test.prolaborate.hooks`
- `helpers/{charts/ChartConfigurationHelper, reports/ReportConfigurationHelper}` — reusable multi-step flow orchestration
- `stepDefinitions/` — nested sub-packages: `common/`, `charts/designerConfigurationBasedCharts/`, `charts/dynamicCharts/`, `typesOfWidgets/`, `dashboardFilters/`, `accessPermission/`, `multiFactorAuthentication/`, `userGroupInRepository/`, `usersInRepository/`, `userGroupManagement/`, `usersAndLicenseManagement/`, `signUpSettings/`, `surveyManager/`, `reviews/` (the current package list is maintained in `.ai/project-index.md` §7 — check it there before assuming a package is missing)
    - `accessPermission/` holds two classes: `SingleAccessSteps` and `CustomizedAccessSteps` (search both when reusing access-permission steps).
    - `dashboardFilters/` holds two classes: `DashboardFilterSteps` and `MultiDashboardFilter` (search both — searching only `DashboardFilterSteps` misses half the package).
    - `surveyManager/` holds **eight** classes: `SurveyManagerSteps`, `SurveyWizardSteps`, `SurveyRespondSteps`, `SurveyTemplateSteps`, `SurveyNotificationSteps`, `SurveyListSteps`, `SurveyQuestionEditSteps`, `SurveyResponsesSteps` (search ALL eight — see Survey Manager Module Standards).

### Reusable steps live outside their "obvious" package
A step's package does not always match the module that uses it. Confirmed cross-package reuse in current features — search these before declaring a step missing:
- `Breadcrumbs should shown {string}` → `userGroupManagement/UserGroupManagementSteps` (reused by survey features)
- `^Select AD (user|group)$` / `^Select AD (user|group) "([^"]*)"$` → `usersInRepository/UsersInRepositorySteps` (reused verbatim by `SurveyParticipants.feature`)
- `Select the active directory domain` → `usersInRepository/UsersInRepositorySteps`

### Feature folder name != step-definition package name
Do not assume a 1:1 mapping. Confirmed divergences:
- feature `accessPermissions/` ↔ step pkg `accessPermission/` (singular)
- feature `userAndLicenseManagement/` ↔ step pkg `usersAndLicenseManagement/`
- feature `charts/dynamicChats/` (existing typo "Chats") ↔ step pkg `charts/dynamicCharts/`
- feature `multiDashboardFilter/`, `multiDashboardFilterQuery/`, `dashboardFilter/` have no direct 1:1 package
- feature `surveyManager/` ↔ step pkg `surveyManager/` (Survey Manager module — new)
- feature `reviews/create/` (nested sub-folder) ↔ step pkg `reviews/` — Reviews feature files do not sit directly under `featureFiles/<module>/`; add new Reviews features to the existing sub-folder that matches their area
Also note `src/test/resources/templates/FilterTemplates.feature` exists.

## BaseSteps / PageObjectManager Rules (Mandatory)
- Every step-definition class (and every helper class) MUST `extends BaseSteps`.
- Never instantiate page objects directly in a step. Access them only through `BaseSteps` protected accessors (e.g. `loginPage()`, `repositoryPage()`, `accessPermissionPage()`, `createDashboardPage()`, `myProfilePage()`, `artifactPropertiesPage()`, `topNavigationBar()`, `surveyManagerPage()`, `mySurveysPage()`, `manageSurveysPage()`, `createSurveyPage()`, `surveyDetailPage()`, `surveyResponsesPage()`, `surveyRespondPage()`, `surveyTemplatesPage()`). The complete accessor list is in `.ai/project-index.md` §1 — confirm there before concluding that a page has no accessor.
- Page objects are created lazily and cached per thread by `PageObjectManager` (thread-local, set via `initPage()` in `Hooks`).
- Adding a NEW page object requires TWO registrations, or it will not be reachable:
    1. Add a private field + lazy getter in `PageObjectManager`.
    2. Add a matching `protected` accessor in `BaseSteps` delegating to `pages().<page>()`.
- Page objects extend `BasePage(WebDriver)` (initialised with `PageFactory`). Much UI logic currently lives inline in step classes using `By` + `WaitUtils`/`ClickUtils` — that is acceptable; only promote to a page object when it is genuinely reused.
- **Do NOT use `ScenarioContext`.** `prolaborate.core.context.ScenarioContext` exists in `src/main` but is **dead code** — it is referenced by no other file, there is **no `context()` accessor** in `BaseSteps`, and no `ScenarioContext` field in `PageObjectManager`. A generated step calling `context()` will not compile. To pass state between steps in a scenario, follow the house pattern: an instance/static field on the step class, or a `ThreadLocal` like the ones in `Hooks` / `BaseSteps`.

## Page Object Design Rules (Mandatory)

Only create Page Object methods for reusable business actions.

### Create Page Object methods only when:
- The interaction is reused by 2 or more testcases.
- The interaction contains multiple Selenium operations.
- The interaction is complex (drag & drop, date picker, ng-select, modal, table operations, etc.).
- The action represents a business operation rather than a UI assertion.

Examples:
- createSurvey()
- addQuestion()
- searchUser()
- selectTemplate()
- dragQuestion()
- openSurvey()

### Do NOT create Page Object methods for:

- One-time validations
- Single-use getters
- UI text retrieval used by only one scenario
- Simple visibility checks
- Assertions

Avoid methods such as:

- getSurveyNameError()  — read this inline in the step; the `Survey name error should be {string}` step does exactly that

These validations should remain inside Step Definitions unless reused by multiple scenarios.

### Exception: wizard / multi-stage pages
A multi-stage wizard page (`CreateSurveyPage`) is allowed to expose **stage-state readers** even when a reader is used by only one scenario. The reason is **locator scoping, not method count**: the locators behind them are stage-scoped (ngb-nav tab, question index, preview container) and only resolvable with the wizard's internal structure, so hoisting them out of the page object would leak that structure into steps.

Shipped examples of the exemption in use: `getDateValidationError(field)`, `isWizardControlDisabled(control)`, `getWizardControlTooltip(control)`, `getQuestionTypeOptions()`, `isQuestionEditable(index)`, `isAttributeTypeListed(type)` — all on `CreateSurveyPage`. The same reasoning puts the row-scoped reads on `SurveyTemplatesPage` (`getPreviewQuestionCount()`, `getPreviewQuestionRows()`, `countCustomTemplate(name)`) and `MySurveysPage` (`isSurveyListed(name)`, whose locator needs the table's internal row structure).

The distinction is **not** "getter vs action". It is:
- Locator resolvable by a generic step (`buildLocator`, `data-test`, label text) → keep it in the Step Definition.
- Locator requires page-internal structure (stage scoping, question index, ngb-nav tab, preview container) → put it on the Page Object, even if it is a single-use getter.

### Locator Rules

Create locators only when they are required by reusable methods.

Do NOT generate a locator simply because an element exists in the HTML.

Prefer:

1. data-test
2. id
3. aria-label
4. CSS selector
5. XPath only when CSS cannot uniquely identify the element.

### Page Object Size Limit

A **single-screen** Page Object should typically contain:

- 10–15 reusable business methods
- Only the locators required by those methods

If a single-screen Page Object exceeds this size, re-check that its methods belong to one cohesive concern. Move one-time validations into Step Definitions, and split into multiple page classes only when the class is genuinely covering more than one screen or distinct responsibility.

**Wizard pages are exempt.** A multi-stage wizard is one page object per wizard, not one per stage — splitting it would fragment shared stage-navigation state. `CreateSurveyPage` spans four stages (Basic Details → Design → Invite → Preview) in one class and is the intended shape; do not split it, and do not refuse to add a genuinely stage-scoped method to it because of the 10–15 guideline.

**The 10–15 guideline is a design prompt, not a hard limit.** `ManageSurveysPage` legitimately exceeds it because a list screen can accumulate search, filter, sort, pagination and data-seeding capabilities that all belong to the same concern. Before adding a method, inspect the current Page Object and its concerns in `.ai/project-index.md`. Do not split a cohesive Page Object solely to satisfy the numeric guideline, and do not quote a method count from this file — `.ai/project-index.md` is the maintained inventory.

### Reuse Existing Framework

Before creating a new Page Object method, check whether the interaction is already handled by:

- User click "{button}" (button|icon)
- User enter {string} into {string}
- User open {dropdown} dropdown
- User select from dropdown
- Toggle
- RadioButton
- Card
- Existing helper classes

If an existing reusable step exists, DO NOT create a new Page Object method.

## Mandatory Reuse Sources (Search Order)
1. `src/test/java/org/test/prolaborate/stepDefinitions/common/`
2. `src/test/java/org/test/prolaborate/stepDefinitions/**` (all modules)
3. `src/test/resources/featureFiles/**` (existing feature wording)

Always prefer exact text reuse from existing steps/features before creating new lines.
If an existing feature already contains a full setup flow for the same area (for example dashboard creation, chart creation, filter opening, save flow), reuse that exact flow structure and wording instead of summarizing it.

## Common Step Reuse Rules (Use Existing Steps First)

> **The authoritative current step list is §7 of `.ai/project-index.md`.** Search the index before creating a step. Never generate or reuse a step phrase unless its existence has been confirmed in the current index or source. This skill deliberately does **not** keep a second copy of the step-definition inventory — a phrase quoted here that no longer exists in the glue produces an undefined step.

### Where to search
The `stepDefinitions/common/` package holds ~20 step classes — far more than `CommonUiSteps` and `BurgerMenuSteps`. Search **all** of them. Their concerns:

| Class | Concern |
|---|---|
| `CommonUiSteps` | clicks, inputs, components, tables, browser/window control, top-menu navigation, date pickers, generic email assertions, generic assertions |
| `BurgerMenuSteps` | burger menu + repository-configuration / portal-settings options |
| `RepositorySteps` | repository open / listing / creation |
| `ChartSteps` | chart-type selection, single-level chart config, query levels, report widget query/subreport |
| `WidgetConfigurationSteps` | widget creation and configuration, source selection, milestones/colors, text/image widgets |
| `DashboardOverviewSteps` | chart interaction on a rendered dashboard, widget toolbar, chart burger menu |
| `DashboardFilterPanelSteps` | add-filter modal, filter values, conditions, min/max, filter removal (date selection lives in `CommonUiSteps`) |
| `DashboardSteps`, `UserSteps`, `UserGroupSteps`, `MFASteps`, `SecuritySteps`, `AccessPermissionsSteps`, `SignUpUserSteps`, `DownloadReportsSteps`, `ResourcesManagerSteps`, `ModelingLanguageSteps`, `LifecycleConfigurationSteps`, `SectionSteps`, `PropertiesWindowSteps` | their named areas |

### Composition rules that govern these steps
These are **rules**, not inventory — they hold regardless of how the step list evolves:

- **Generic click:** use the single combined `(button|icon)` click step — button and icon are **not** separate steps. There is **no bare `User click on {string}`**: it has no glue, and emitting it produces an undefined step. Only qualified variants exist (`… in model window`, `… widget plus icon`, `… widget`, `… in chart settings`).
- **Dropdowns are two lines** — open, then select/unselect (stated in full under Feature Line Generation Pattern and Reuse-First Rules).
- **Components go through the enum-backed generic steps** — dropdown, toggle, radio button and card. See Component Enum Standards.
- **Action-column row actions** use the generic action-column step; the `Survey` entity is supported there — use it for Manage Surveys row actions rather than creating a survey-specific row-action step.
- **Mail assertions:** clear the Mailpit inbox with the existing inbox-clearing step before an email-assertion scenario. Do not create a new mail-cleanup step. Survey features assert email with the existing `survey …` email steps (`SurveyNotificationSteps`); **every other module** uses the generic `CommonUiSteps` email steps (`Email notification should be received for {string} with the following details:` / `Email notification should not be received for {string}`). Do **not** create a module-specific email step.
- **Dates:** the single shared date step in `CommonUiSteps` — `^Select a (From|To|ApprovalStart|ApprovalEnd) Date "([^"]*)"$` — covers every date picker (filter panel From/To, review/approval dates). Do **not** create survey-specific, review-specific or any module-specific date steps; if a new date picker cannot be reached, extend this step rather than adding a new one.
- **Date values:** the date step resolves its value through `CommonUiSteps.resolveDate`, which accepts `Today`, `Tomorrow`, `Yesterday`, `<n> days from now` (case-insensitive, e.g. `"4 Days From Now"`), `dd/MMM/yyyy` and `dd/MM/yyyy`. When a testcase describes a date relative to today (future due date, "earlier than start date", etc.), use a relative value rather than a hardcoded calendar date so the scenario does not go stale.
- **Cross-module steps are normal.** A step's package does not always match the module that uses it — breadcrumb assertions live in `userGroupManagement`, AD-selection steps in `usersInRepository`, and both are reused by other modules. Confirm absence across the whole index before declaring a step missing.
- **Negative counterparts may live in a different class** from the positive form. Search for both wordings before adding one.

## Navigation Understanding Rules (Hamburger Menu)
"Open the X menu / Open X" from a repository context means the **hamburger (burger) menu**, NOT the top navigation dropdown. Use the existing canonical burger-menu steps — never invent module-open steps.

Canonical pattern (reuse exactly; search `BurgerMenuSteps` before creating anything new):
```gherkin
And User click on burger menu
And User click on the "{option}" option under (Repository Configuration|Portal Settings|License Configuration)
```

**Repository Configuration navigation:**
```gherkin
And User click on burger menu
And User click on the "{option}" option under Repository Configuration
```
Examples:
- `And User click on the "Surveys" option under Repository Configuration`
- `And User click on the "Sections" option under Repository Configuration`
- `And User click on the "Dashboards" option under Repository Configuration`

**Portal Settings navigation:**
```gherkin
And User click on burger menu
And User click on the "{option}" option under Portal Settings
```
Examples:
- `And User click on the "User and License Management" option under Portal Settings`
- `And User click on the "Repositories" option under Portal Settings`
- `And User click on the "General Settings" option under Portal Settings`

Rules:
- Do NOT generate `User open top menu "{module}"` for hamburger menu navigation — that step is only for the top navigation bar, not the burger menu.
- Always identify which section the target belongs to — **Portal Settings** or **Repository Configuration** (or **License Configuration**) — and place the option under that exact section text.
- Always search existing navigation step definitions (`BurgerMenuSteps`, then all `stepDefinitions/**`) before creating a new navigation step. These burger-menu steps already exist and cover every option via the free `{option}` capture — do not duplicate them.

## Navigation Understanding Rules (Top Navigation Bar)
The header (top navigation bar) has **two different** steps. They are not interchangeable — pick by what the header element does:

| Step | What it does | Use when |
|---|---|---|
| `User click top menu "<label>"` | clicks the header link itself (`header a[aria-label='<label>']`) and **navigates directly** to that module | the module is reached from a header link — e.g. `User click top menu "Reviews"`, `User click top menu "Diagrams"` |
| `User open top menu "<label>"` | clicks the caret next to the header link and **opens that header dropdown** | the scenario needs the header dropdown itself — e.g. `User open top menu "Dashboards"`, `User open top menu "Surveys"` (then assert or pick from the dropdown) |

Both go through `TopNavigationBar` (`clickTopMenuItem(ariaLabel)` / `openTopMenu(ariaLabel)`); a step class must not own header locators.

Rules:
- Reuse the entry point the module's existing feature files already use. Surveys are entered through the **burger menu** (`"Surveys"` option under Repository Configuration) even though a Surveys header dropdown exists; Reviews are entered with `User click top menu "Reviews"`.
- Do not use `User open top menu` to navigate to a module page, and do not use `User click top menu` to open a header dropdown.
- Do not create module-specific header-navigation steps (`User opens Reviews page`, etc.) — the `"<label>"` capture covers every header item.

## Survey Manager Module Standards

### Page objects and ownership boundaries
The Survey Manager module (step package `stepDefinitions/surveyManager/`, feature folder `surveyManager/`) is backed by **eight** page objects. This table exists to decide **where a new interaction belongs** — it is not a method inventory. Read the class (or `.ai/project-index.md`) before assuming a method exists.

| Page object | Accessor | Owns |
|---|---|---|
| `SurveyManagerPage` | `surveyManagerPage()` | Survey sidebar navigation and the permission-denied gate |
| `ManageSurveysPage` | `manageSurveysPage()` | management table, template cards, search/filter/sort concerns, pagination, and the bulk seeding used for pagination scenarios |
| `MySurveysPage` | `mySurveysPage()` | assigned-survey list — search, filtering, sorting, pagination, row actions |
| `CreateSurveyPage` | `createSurveyPage()` | Create Survey wizard (all four stages) |
| `SurveyDetailPage` | `surveyDetailPage()` | Survey Detail **Overview tab** — overview information and the participant table within it |
| `SurveyResponsesPage` | `surveyResponsesPage()` | Survey Detail **Responses tab** |
| `SurveyRespondPage` | `surveyRespondPage()` | participant Respond screen |
| `SurveyTemplatesPage` | `surveyTemplatesPage()` | Templates screen — System/Custom sections, preview modal, delete availability |

- `SurveyDetailPage` and `SurveyResponsesPage` are **two page objects behind one route**: Overview and Responses are separate screens. Route a new Detail-page interaction to the tab that owns it; do not merge them and do not create a third.
- `SurveyResponsesPage` already exists and is registered in **both** `PageObjectManager` and `BaseSteps` (`surveyResponsesPage()`). Do not create it again.

The Survey sidebar lists **three** options: **Manage Surveys, My Surveys, Templates**. **Create Survey is a card on the Manage Surveys page, not a sidebar option** — reach it with the generic card step (`Card.Create_Survey`), never with a sidebar step.

`CreateSurveyPage` models a multi-step **wizard page-object pattern** (stages: Basic Details → Design → Invite → Preview). It follows reuse-first strictly: wizard buttons (Next / Save Draft / Cancel) use the generic `(button|icon)` click step; Survey Name uses the generic input step; the Template and Co-Authors ng-selects use the component dropdown steps (`Dropdown.TEMPLATE` / `Dropdown.CO_AUTHORS`); the Email Notifications toggle uses the toggle step (`Toggle.SURVEY_EMAIL_NOTIFICATIONS`). Only genuinely non-reusable reads/actions are promoted onto the page object, and the page's javadoc records each deliberate non-reuse with its reason (Description / Invite-message `<textarea>`, datepicker popups, ngb-nav tabs, per-row Add buttons). Do not invent new survey wizard steps when a generic step or component enum already covers the interaction.

### Survey step-definition search scope (reuse before creating anything new)
The survey glue is spread across **eight** classes in `surveyManager/`. Searching only `SurveyManagerSteps` misses most of it. Search **all eight**, then confirm exact wording in `.ai/project-index.md` §7.2 before writing a line.

| Class | Concern |
|---|---|
| `SurveyManagerSteps` | sidebar, Manage Surveys table, questions, participants, Survey Detail, export |
| `SurveyWizardSteps` | wizard validation, question-type selector, element/attribute modal, table column controls, download lifecycle |
| `SurveyTemplateSteps` | Templates page — System/Custom sections, preview modal, delete |
| `SurveyRespondSteps` | participant Respond screen, My Surveys listing, answer retention |
| `SurveyNotificationSteps` | invite message, co-author removal, in-app bell notifications, Mailpit email assertions |
| `SurveyListSteps` | Manage/My Surveys search, filtering, sorting, pagination, row-action enablement |
| `SurveyQuestionEditSteps` | Step-2 structural edit rules, option editing |
| `SurveyResponsesSteps` | Overview participant table, Responses tab |

Composition rules for this module:
- Answering a survey, Save Progress / Submit, toasts and participant status all reuse existing steps — answering has a DataTable step of its own, the buttons use the generic `(button|icon)` click, the toast uses the generic alert assertion, and status uses the survey-values DataTable step. Do not add steps for these.
- Saving a survey as a template is composed **entirely from existing generic steps** in the feature file (row More menu → dropdown → name input → Save). Do not create a "save as template" step.
- Do not create survey-specific date steps — use the shared `CommonUiSteps` date step `Select a (From|To|ApprovalStart|ApprovalEnd) Date "<date>"` (see Composition rules → Dates).

### Cross-module entry points reused by survey features
- Entry point (burger menu): the `"Surveys"` option under **Repository Configuration**.
- Header top-menu visibility and in-app bell notifications go through the `TopNavigationBar` page object — a step class must not own the bell locator.
- Opening a survey from the table and row actions use the generic table/action-column steps (the action-column step supports the `Survey` entity).
- **Apply-to-Model verification:** apply via `SurveyWizardSteps`, then verify with the generic common step `In element overview page attribute value of {string} should be {string}` (`common/PropertiesWindowSteps`). **Do not create survey-specific Apply-to-Model assertion steps** — Apply-to-Model verification must use the generic element-overview attribute validation step.

Pattern notes:
- Survey feature files **do use `Background`** — most open with `Background: Given Login as "admin@prolaborate.com"` followed by the repository → burger menu → Surveys → sidebar navigation. `SurveyAccess.feature` and `SurveyMenuVisibility.feature` are the exceptions (per-scenario logins, because each scenario logs in as a different user). Follow the shape of the file you are extending.
- The survey suite is the house exemplar for **DataTable-driven steps**. When a step needs a list or a set of rows, take a `DataTable` instead of inventing one step per value.

## Concrete Flow Reuse Rules (Very Important)
- Prefer concrete existing feature lines over abstract intent summaries.
- Do not generate high-level paraphrases when the repository already has step-by-step lines for the same behavior.
- If the testcase says something like:
    - `Navigate to dashboard view page`
    - `Open filters`
    - `Create chart widget`
    - `Save dashboard`
      then first search existing dashboard/chart/filter features and reuse the exact existing line sequence.

Examples of preferred reuse:
- Use `And  User click "Filters" button`
    - Do not generate `When User opens the filter panel`
- Use:
    - `When User open repository`
    - `And  User click on burger menu`
    - `And  User click on the "Dashboards" option under Repository Configuration`
      instead of:
    - `When User navigates to dashboard view page`
- Use:
    - `And  User click "Create Dashboard" button`
    - `And  User click "Create New" button`
    - `And  User click "Add Widget" icon`
    - `And  User click "Add New" button`
      instead of generic phrases such as:
    - `User creates a dashboard`
    - `User creates a widget`
- Use existing chart configuration steps such as:
    - `User config single level {string} chart`  (no literal quotes around the placeholder — the annotation is `User config single level {string} chart`)
    - `User configures Level {int} filter with:`  (parameterized level — use `Level 1`, `Level 2`, ... as the value)
      when those patterns already exist in the repo.

## Banned Generic Phrasing
Do not generate these kinds of lines if an equivalent concrete line already exists:
- `User navigates to ... page`
- `User opens ... page`
- `User creates a dashboard`
- `User creates a widget`
- `User opens filter panel`
- `User saves the configuration`
- `User proceeds to next step`

Replace them with the exact reusable lines already present in step definitions or feature files.

## Forbidden Wrapper Steps

The following patterns are strictly forbidden:

- User execute ... testcase steps {string}
- User validate ... expected result {string}
- Any step that accepts full testcase text
- Any step that accepts full expected result text

These are considered invalid output.

If reuse is not possible:
→ Decompose into smaller steps
→ Create only missing atomic reusable steps

## Feature Line Generation Pattern (Mandatory)
For every generated scenario, build lines in this order where applicable:
1. `Given` authentication/setup line (prefer `Login as {string}`)
2. `When` first business action
3. `And` continuation actions
4. `Then` expected outcome/assertion
5. `And` additional validations only if required

Rules:
- Keep one action per line.
- Keep dropdown as two lines:
    - `User open {dropdown} dropdown`
    - `User (select|unselect) from dropdown "{value}"`
- Prefer `User click "{button}" (button|icon)` over creating new click phrasing (button and icon are one combined step).
- Prefer existing navigation lines (`User open repository`, burger menu, module option).
- Prefer exact existing click lines such as `User click "Filters" button`, `User click "Create Dashboard" button`, `User click "Save" button`.
- Avoid generating synonym lines if a canonical line exists.

## Feature Template (Default Output Shape)
```gherkin
@<module>
Feature: <Module Feature Name>

	Background:
		Given Login as "Admin"
		When User open repository
		And User click on burger menu
		And User click on the "<menu option>" option under Repository Configuration

	@TC-<id>
	Scenario: <scenario name>
		When <first action>
		And <next action>
		Then <expected result>
```

## New Step Creation Policy
- Create a new step only if all of these are true:
    - No exact or equivalent step exists in reusable sources.
    - Existing step text cannot be used in feature line without changing behavior.
    - Behavior cannot be composed from existing common lines.
- New step text must be generic and parameterized.
- Place new step in module-specific class, not in `common`, unless explicitly requested.

### Which class does a new module step go in?
A module package may hold **several** step classes split by concern — `surveyManager/` holds eight. Prefer adding a **new peer class in the same package** over growing the shipped module class when the new steps form their own concern (a distinct screen, a distinct assertion layer). Rationale, recorded in `SurveyWizardSteps`:

> *"Kept separate from `SurveyManagerSteps` so the shipped survey glue is left untouched; Cucumber scans the whole `stepDefinitions` package, so no runner change is needed."*

Rules:
- Cucumber's glue is the whole `org.test.prolaborate.stepDefinitions` package — a new class in an existing package needs **no `TestRunner` change**.
- Name the class for its concern, not for the testcase batch (`SurveyRespondSteps`, not `SurveySteps2`).
- Do not duplicate a step that already exists in a sibling class in the same package — Cucumber will fail with an ambiguous-step error, not silently pick one.
- Extending the existing module class is still correct when the new step genuinely belongs to the concern it already owns.

## Workflow
1. Read testcase rows from the input document.
2. Convert each testcase into Gherkin scenarios:
    - Title -> Scenario name
    - Steps -> `Given/When/And`
    - Expected Result -> `Then/And`
3. Discover reusable steps by searching existing step definitions and feature files.
4. Build feature file first using existing step phrases where possible.
5. Create a separate step definition class only for missing behavior.
6. Keep new steps generic and reusable across scenarios.
7. Compile-check glue:
- **Do not run Maven automatically.** Report the command for the user to run: `mvn -q -DskipTests test-compile`
- Run it only when the user explicitly asks for a build.

## Step Discovery Procedure (Before Writing Any New Step)
1. Extract candidate action/outcome text from testcase row.
2. Search common step annotations for exact phrase match.
3. Search all module step annotations for equivalent behavior.
4. Search existing feature files for canonical line wording.
5. If the action belongs to an existing multi-step flow, copy the full canonical flow from existing feature files instead of summarizing it.
6. Rephrase generated feature line to match existing canonical wording exactly.
7. Only then create missing step definitions.

## STEP DECOMPOSITION RULES

If a testcase step or expected result cannot be matched to an existing reusable step:

- DO NOT wrap the entire sentence into a single step
- DO NOT pass raw text as a parameter

Instead:

1. Break the sentence into smallest UI-level actions:
    - Click actions
    - Input actions
    - UI visibility checks
    - Layout/size validations
    - Data validations

2. Convert each into atomic Gherkin lines

Example:

Input:
"panel slides in from left with 310px width and grid resizes"

Output:
Then filter panel should be visible
And filter panel should slide from left
And filter panel width should be 310px
And dashboard grid should resize to available space

Rule:
Unmatched steps must be decomposed, never wrapped.

## Reuse-First Rules
- Do not create duplicate steps if equivalent behavior already exists.
- Prefer exact existing step text to avoid glue ambiguity.
- If similar behavior exists but text differs, reuse the existing step text in feature.
- If an existing feature already covers the same module flow, copy that sequence and only swap the variable values such as chart type, widget title, dashboard name, property name, or filter value.
- Add new step methods only for truly missing behavior.
- For dropdowns, always use existing shared step lines instead of creating module-specific dropdown steps:
    - `User open {dropdown} dropdown`
    - `User (select|unselect) from dropdown "{value}"`
- Keep dropdown actions split into two separate feature lines (open first, then select).

## User Creation and Login Mapping Rules
When automation creates users and later logs in as those users, reuse the existing user-creation and login steps — never invent new user-creation or login wrappers. Always search existing user steps first.

Existing user creation step:
- `And User enter the user credentials` — creates a user from framework-configured test data (`ConfigReader`: `user.email` / `user.firstname` / `user.lastname` / `user.password`).

For single user creation — correct:
```gherkin
And User enter the user credentials
And Sign out the user
And Login as "testuser@mail.com"
```

Do NOT create:
- `Login as created user`
- `Login as repository user`
- `Login with generated user`
- any new wrapper login steps

For multiple user creation — use indexed user data:
```gherkin
And User enter the user credentials userNo 1
And User enter the user credentials userNo 2
```

Login mapping:
- `userNo 1` → `Login as "testuser1@mail.com"`
- `userNo 2` → `Login as "testuser2@mail.com"`

Rules:
1. Always search existing user creation steps first.
2. Reuse `Login as {string}`.
3. Do not create duplicate login methods.
4. Do not hardcode passwords in new steps.
5. User creation data and login user must match.

Examples:

Correct:
```gherkin
Given Login as "Admin"
And User enter the user credentials userNo 1
And Sign out the user
And Login as "testuser1@mail.com"
```

Wrong:
```gherkin
Given Login as "Admin"
And User enter the user credentials userNo 1
And Login as "newly created user"
```

## Dashboard And Chart Setup Templates
When testcase intent maps to dashboard/chart creation, prefer these existing setup chains before inventing new wording.

Dashboard navigation:
- `When User open repository`
- `And  User click on burger menu`
- `And  User click on the "Dashboards" option under Repository Configuration`

Create dashboard:
- `And  User click "Create Dashboard" button`
- `And  User click "Create New" button`

Add widget:
- `And  User click "Add Widget" icon`
- `And  User click "Add New" button`
- `And  Enter the widget title "{string}"`

Choose chart:
- `And  User click on "Charts" widget plus icon`
- `And  User close the choose report window`
- `And  User choose {string} chart type`

Single-level chart configuration:
- `And  User config single level {string} chart`
- followed by the existing data table structure already used in current chart features

Save flow:
- `And  User click "Next" button`
- `And  User click "Next" button`
- `And  User click "Save" in model window`
- `And  User enter "{string}" into "Name *"`  (dashboard name — the dedicated `Enter the dashboard name` step does NOT exist; use this generic input step)
- `And  User click "Save" button`

Filter opening:
- `And  User click "Filters" button`

Use these exact lines whenever the testcase describes the same user flow.

## Scenario Composition Rules
- Put shared preconditions in `Background` when repeated by 2+ scenarios in the same feature.
- Keep scenario names action-focused and business-readable.
- Do not include testcase IDs in step lines; keep IDs only as tags or scenario metadata.
- Reuse existing assertion phrasing from current module features for consistency.

## Step Definition Rules
- Every step class `extends BaseSteps`; get pages via accessors (never `new` a page).
- For steps with several fixed variants, follow the house pattern of regex annotations with capture groups/alternations anchored by `^...$` (e.g. `@And("^User (Enable|Disable) (Sign Up Settings|Mailer Configuration)$")`) instead of creating separate steps per variant.
- Prefer robust locators with stable attributes (`id`, `aria-*`, strong labels) and the app's Angular/PrimeNG structures (`p-datatable`, `ng-select`, `ng-dropdown-panel`, `ngb-modal-window`, `p-paginator`, `fa-icon`).
- Reuse centralized helpers instead of hand-rolling: `ClickUtils` (`buildLocator`, `clickIfEnabled`, `clickFirstVisible`, `isDisabled`, `scrollToCenter`), `ActionUtils` (`mouseHover`, `mouseHoverUsingJS`, `scroll`, `doubleClick`, `leftClick`, `enter`, `paste`).
- `TableUtil` for header-driven table reads: `getColumnIndex(header)`, `getColumnValues(tableName, columnNo)`, `getTableColumnValue(rowIdentifier, columnName)` — use these instead of index-hardcoded XPaths.
- `FileUtil` for download-and-verify assertions: `isFileDownloaded(fileName, timeoutSeconds)`, `deleteDownloadedFile(fileName)`, `millisUntilDownloaded(fileName, timeoutSeconds)`, `validatePdf(fileName)`, `readXlsxStrings(fileName)`, `xlsxContainsColumns(fileName, columns)`, `xlsxHasSheet(fileName, sheetName)`. Any "exported file should contain …" expectation goes through these — do not parse workbooks inline in a step. Clear a stale download with `deleteDownloadedFile` before an export scenario; use `millisUntilDownloaded` for "available within N seconds" timing assertions.
- `MailUtil` for email assertions (Mailpit REST, `http://localhost:8025/api/v1`): `getActivationLink()`, `getInviteLink()`, `deleteAllMails()`, and the recipient-scoped reads `getMailCountFor(recipient)`, `waitForMailFor(recipient, timeoutSeconds)`, `getLatestMailSubjectFor(recipient)`, `getLatestMailBodyFor(recipient)`. Any "email should be received / should not be received" expectation goes through these — never open a mail client, parse MIME, or hit the Mailpit endpoint inline in a step. Clear the inbox first with the existing `Mailpit inbox is cleared` step.
- Handle loader/page readiness before interaction (see WaitUtils Conventions).
- Assert visible outcomes with clear failure messages.
- Keep methods focused: one behavior per step.
- **Open every new step class with a "Reuse-first:" javadoc block.** This is the house convention — every survey step class added after the shipped `SurveyManagerSteps` follows it. The block names the existing steps the feature reuses, and records each deliberate non-reuse with its reason. Example from `SurveyNotificationSteps`: *"the five per-event notification toggles were added as `Toggle` constants so they reuse that same step rather than getting steps of their own"*; from `SurveyWizardSteps`: *"Description is a `<textarea>`, so the generic `User enter {string} into {string}` step cannot reach it — it resolves `following::input[1]`"*. A new step with no recorded justification is a review failure.

### Notification and email assertion layer
Survey notifications span three mechanisms — use the existing one for each, and create no new steps:
- **Settings toggles** → `Toggle.SURVEY_NOTIFY_*` constants driven by `User (enable|disable) the "{toggle}" toggle`.
- **In-app (bell)** → `TopNavigationBar` (`openNotificationPanel`, `getNotificationTexts`, `hasNotificationContaining`, `isNotificationPanelDisplayed`), reached with `User click on Header Notification icon`. Assert with the two separate steps `In-app notification {string} should be received` and `In-app notification {string} should not be received` (these are Cucumber expressions — there is no `(not )?` regex form).
- **Email** → `MailUtil` (Mailpit). Assert with the existing survey email steps (a plain recipient form and a DataTable detail form both exist) — confirm the current wording in `.ai/project-index.md` §7.2 rather than inventing a phrase, and clear the inbox first with the existing inbox-clearing step. For email assertions **outside** the survey module, use the generic `CommonUiSteps` email steps instead (see Composition rules → Mail assertions).

## WaitUtils Usage (Current API)
Static-import `prolaborate.utils.WaitUtils.*`. Available methods:
- `waitForAppReady()` — document.readyState + loaders gone + DOM stability
- `waitForCommonLoader()` — waits out block-ui / spinners / "Loading Data" / "Generating Chart"
- `waitForChartFullyLoaded()` — loader + highcharts container + series rendered + stabilized
- `waitForLoaderToDisappear(By)` / `waitForInvisibility(By)`
- `waitForRepositoryPage()` — repository list readiness
- `waitForClickable(By)` / `waitForClickable(WebElement)` / `waitUntilVisible(By)` — return the `WebElement`
- `isDisplayed(By)` — guarded visibility check that returns `false` instead of throwing (use for optional/negative assertions)
- `waitUntil(BooleanSupplier)` — wait for a custom condition
- `safeClick(WebElement)` — app-ready + scroll + retry click
- `sleep(int ms)` and a no-arg `sleep()` (defaults to 1300 ms) — last resort only.

Conventions:
- Before interacting after a navigation/action, call `waitForAppReady()` and, when a loader can appear, `waitForCommonLoader()`.
- For any chart assertion/interaction, use `waitForChartFullyLoaded()` before reading the chart.
- Prefer explicit `waitForClickable` / `waitUntilVisible` over `sleep()`.

## Component Enum Standards (Dropdown / RadioButton / Toggle / Card)
UI controls are modeled as enums in `prolaborate.pages.components` and resolved by display name via `@ParameterType` in `CommonUiSteps`:
- `Dropdown` — `uiValue` (visible label); used by `User open {dropdown} dropdown`. Includes the Survey wizard ng-selects `TEMPLATE` (`"Template (recommended)"`) and `CO_AUTHORS` (`"Co-Authors"`), plus `EA_DATE_FORMAT` (`"EA Date Format"`), `SELECT_USER_GROUPS` (`"Select User Groups"`), `USER_GROUP_MEMBERSHIP` (`"User Group Membership"`), `NUMBER_OF_ROWS_TO_SHOW_BY_DEFAULT` (`"Number of rows to show by default"`).
- `RadioButton` — `displayName` + `id`; used by `User select {radioButton} radio button`. Constants: `CUSTOMIZED_ACCESS`, `SINGLE_ACCESS`, `SUM` (`"Sum"` / id `sum`), `COUNT` (`"Count"` / id `count`).
- `Toggle` — `displayName` + `id`; used by `User (enable|disable) the "{toggle}" toggle`. Includes the Survey wizard toggle `SURVEY_EMAIL_NOTIFICATIONS` (`"Email Notifications"` / id `surveyEmailNotif`) and the five Notification Settings → Surveys event toggles: `SURVEY_NOTIFY_INVITED` (`"Invited"` / id `SurveyInvited`), `SURVEY_NOTIFY_SCOPE_MODIFIED` (`"Scope Modified"` / id `SurveyScopeModified`), `SURVEY_NOTIFY_COMPLETED` (`"Completed"` / id `SurveyCompleted`), `SURVEY_NOTIFY_EXPIRY_REMINDER` (`"Expiry Reminder"` / id `SurveyExpiry`), `SURVEY_NOTIFY_CO_AUTHOR_ADDED` (`"Co-Author Added"` / id `SurveyCoAuthor`).
- `Card` — `displayName` + `dataTest`; used by `User click the {string} card`. Now includes the Survey Manager cards: `Create Survey` → `survey-manage-create-card`, `Cloud Readiness Assessment` → `survey-manage-cloud-card`, `Lifecycle Assessment` → `survey-manage-lifecycle-card`, `Application Rationalization` → `survey-manage-rationalization-card`, `Stakeholder Assessment` → `survey-manage-stakeholder-card`.

Rule: to support a NEW dropdown / radio / toggle / card, **add a constant to the enum** (display name + id/uiValue/dataTest). Do NOT create a new locator-based step for it — reuse the existing generic component step. Only add a new step when the interaction pattern itself is new.

Worked example (canonical): the five `SURVEY_NOTIFY_*` toggles above drive five distinct Notification Settings controls and produced **zero** new steps — they were added as `Toggle` constants and reuse `User (enable|disable) the "{toggle}" toggle`. `Toggle.java` records the reasoning in-source:

> *"Survey notification event types (Notification Settings -> Surveys category). Added as enum constants so the existing generic `User (enable|disable) the "{toggle}" toggle` step drives them - no new step."*

Second example: the Survey cards were added as `Card` constants and reuse the existing `User click the {string} card` step.

## DOM & Planning Inputs
- `.ai/dom/` is the location for captured DOM snapshots (`*.html`) of the screens being automated. **Snapshots may be absent** — the directory can be empty, and `.ai/project-index.md` §9 records what is currently present. Never assume a snapshot exists; check the directory first.
- When a snapshot for the target screen exists, read it before designing locators — it is the source for `data-test` / `id` / `aria-label` values, and it is how the locator preference order above is actually satisfied.
- **When no snapshot exists** for the target screen: derive locators from the existing page class (and the step classes that already touch that screen) first. If new locators are still needed, capture a snapshot into `.ai/dom/` before adding them rather than guessing.
- **Provisional locators.** Where `.ai/project-index.md` marks a locator or selector as **PROVISIONAL**, verify it against the live application before extending or relying on it for new automation, and recapture/update the relevant DOM snapshot as part of the change when required. Do not treat a PROVISIONAL locator as a verified locator.
- `.ai/skills/page-object-planning.md` is the companion skill: given a DOM snapshot it returns a **plan only** (required page classes, elements, best locators, existing reusable methods, `PageObjectManager` / `BaseSteps` updates) and writes no Java. Use it before adding a page object; it reads this file for its rules.
- If a snapshot and the live app disagree, the live app wins — recapture rather than coding against a stale snapshot.

## Helper Layer Usage
`src/test/java/org/test/prolaborate/helpers/` holds reusable multi-step flow orchestration (e.g. `charts/ChartConfigurationHelper`, `reports/ReportConfigurationHelper`). Helpers `extend BaseSteps` and compose existing step classes.
- Before writing a repeated multi-step configuration flow (chart level config, report config, etc.), search `helpers/` first and reuse it.
- Prefer reusing `ChartConfigurationHelper.configureSingleLevelChart(...)` / `configureLevel1(...)` / `configureLevel2(...)` over re-expressing full chart setup in a new step.
- Add to an existing helper (or create one) only when the flow is genuinely reused and not already covered.

## Database Hook Rules (Awareness)
`hooks/Hooks.java` drives the DB lifecycle around each scenario — respect these when authoring:
- DB smart-restore runs in `@After` and is gated by config `db.restore.enabled` (via `ConfigReader.getBoolean`). Do not add manual cleanup steps that duplicate this.
- Tag a scenario `@EA_DB_Update` when it needs the EA demo-data pre-update hook (`@After(value = "@EA_DB_Update")`). Use this tag instead of inventing DB-seeding steps.
- **EA object seeding is generic.** To seed an EA object property for a scenario, tag the scenario `@EA_DB_Update` and add the required `dbService.updateObjectProperty(objectId, propertyName, value)` call to `Hooks.eaDataBaseUpdate()`. **Never add a testcase-specific method to `DatabaseService` or its implementations for a new EA seed** — the per-testcase `updateDemoValueFor…` pattern was removed in favour of this one generic call.
- A DB timestamp is captured in `@Before`; restore targets only tables modified during the scenario. Keep scenarios self-contained so restore stays correct.
- The DB provider is selected via `DatabaseFactory` (`DatabaseService` backed by `MySqlDatabaseUtils` or `MsSqlDatabaseUtils`); restore assets exist for both engines under `src/test/resources/` — MSSQL: `ms_ea_db.sql`, `ms_prolaborate.sql`, `ms_prolaborateSurvey.sql`; MySQL: `my_ea_db.sql`, `my_prolaborate.sql`, `my_prolaborate_with serverAD.sql`. Do not hardcode a specific DB engine in steps.

## MCP / Framework Discovery Rules (Before Generation)
- Always inspect the ACTUAL framework before generating: current step annotations, component enums, helpers, page accessors, and feature wording.
- Current code is the source of truth. If code and any doc (including this skill or `FRAMEWORK_REDESIGN.md`) disagree, the code wins — follow the code and flag the drift.
- Discover reusable assets in this order: `stepDefinitions/common/` → all `stepDefinitions/**` → `helpers/**` → existing `featureFiles/**` wording → `pages/components/**` enums.
- Never emit a step phrase you have not confirmed exists (or are deliberately creating as a new atomic step).

## Feature File Rules
- Add a clear module tag and testcase tag (`@TC-...`).
- Use `Background` for shared login/navigation setup.
- Keep scenario language business-readable.
- Map negative cases with explicit expected failure behavior.

## Output Checklist
- Created/updated feature file path.
- Created/updated step definition class path.
- List of reused step phrases.
- List of newly added steps.
- The `test-compile` command for the user to run (or its result, if the user asked for the build to be run).
- **The `TestRunner` change required to execute the generated scenario.** The checked-in runner is pinned to one feature file and one testcase tag, so a newly generated feature or tag does **not** execute automatically. State the required `features` and `tags` values. Do **not** silently modify `TestRunner.java` unless explicitly asked. (This is separate from glue: a new step class in an existing `stepDefinitions` sub-package needs no glue change — see "Which class does a new module step go in?".)

## Guardrails
- Do not modify unrelated files.
- Do not remove or rename existing steps unless explicitly requested.
- Avoid hardcoding environment-only data unless already standardized in project.
- Do not compress a known reusable setup flow into one invented sentence.
- Do not prefer natural-language readability over exact reusable step text; in this project, glue reuse is more important than paraphrased feature prose.

## STRICT VALIDATION RULES (MUST FOLLOW)

The generated output is INVALID if any of the below occurs:

- Any step contains full testcase Steps text as a parameter
- Any step contains full Expected Result text as a parameter
- Any step matches patterns like:
    - User execute ... testcase steps {string}
    - User validate ... expected result {string}
- Any step definition contains PendingException
- Any feature step performs multiple actions in a single line
- Any Expected Result is not split into multiple Then/And steps

If any invalid condition is detected:
→ The model MUST NOT return output
→ The model MUST decompose the testcase further and regenerate

## Project Index Rules

### Primary Knowledge Source

Before searching the filesystem:

1. Read `.ai/project-index.md`.
2. Treat `project-index.md` as the primary source for:
    - Feature files
    - Step Definition classes
    - Page Objects
    - Helper classes
    - Component enums
    - Utility classes
3. Reuse the information from the current Claude Code session first, then `project-index.md`.
4. Search the filesystem only if:
    - the required class, method, feature, or step is not found in `project-index.md`,
    - or the user explicitly requests verification,
    - or the index appears outdated.
5. Do not perform a full project scan if the required information already exists in `project-index.md`.
   **Precedence:** where this skill and `project-index.md` disagree on an *inventory* fact (class lists, method counts, step lists, file counts), **the index wins** — it is maintained per change, while this skill's counts are periodic snapshots. Where they disagree on a *rule*, this skill wins. Where either disagrees with the code, the code wins.
6. Update `.ai/project-index.md` only when new reusable automation is created or existing reusable automation has changed.
   Do not rewrite unrelated sections.
   Update only the affected entries.
7. Never create duplicate Step Definitions or Page Object methods without first verifying they do not already exist in `project-index.md`.

### Session Memory

Within the same Claude Code session:

- Do not re-read or re-index `.ai/project-index.md` if it has already been loaded.
- Reuse the existing project knowledge from the current session.
- Reload `.ai/project-index.md` only if:
    - the session has restarted,
    - the user explicitly requests a refresh,
    - or the index has been updated.

### MCP Optimization

Minimize filesystem operations.

Do not repeatedly scan the same directories if the required information is already available in:
- project-index.md
- the current Claude Code session

Search only the specific directory required to resolve missing information.

### Reuse Decision Order

Before creating any new automation:

1. Check the current Claude Code session knowledge.
2. Check `.ai/project-index.md`.
3. Search the relevant directory only.
4. Create new automation only if reuse is not possible.

## Existing Feature File Reuse Rules (Mandatory)

Before creating a new feature file:

1. Search existing feature files in the target module.
2. If an existing feature represents the same functional area, append the new scenario to that feature.
3. Create a new feature file ONLY when:
    - no suitable feature file exists, or
    - the user explicitly requests a new feature file.
4. Do not reorganize scenarios into new feature files based on business categories.
5. Prefer updating existing feature files over creating new ones.