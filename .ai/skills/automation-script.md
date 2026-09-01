---
name: automation-script
description: Generate Prolaborate Cucumber automation from Excel testcases by creating feature files and separate step definition classes, reusing existing steps first and adding only missing steps.
---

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
- `pages/{BasePage, LoginPage, RepositoryPage, AccessPermissionPage, CreateDashboardPage, MyProfilePage, ArtifactPropertiesPage, MySurveysPage, ManageSurveysPage, SurveyManagerPage, CreateSurveyPage, SurveyDetailPage, SurveyRespondPage, SurveyTemplatesPage}`
- `pages/components/{TopNavigationBar, Dropdown, RadioButton, Toggle, Card}` — Dropdown/RadioButton/Toggle/Card are **enums**; `TopNavigationBar` is NOT an enum — it is a page object (`extends BasePage`) reached via the `topNavigationBar()` accessor (methods: `clickHeaderLogo`, `clickHomeButton`, `clickProfileIcon`, `clickTopNavigationBarBackButton`, `openTopMenu(ariaLabel)`, `isTopMenuVisible(menuName)`, `openNotificationPanel()`, `getNotificationTexts()`, `hasNotificationContaining(text)`, `isNotificationPanelDisplayed()`)
- `utils/{WaitUtils, ClickUtils, ActionUtils, TableUtil, ConfigReader, MailUtil, MFAUtil, MFAQRUtil, QueryReader, FeatureUtil, FileUtil}`

Test code — `src/test/java/org/test/prolaborate/`
- `base/{BaseSteps, PageObjectManager}`
- `hooks/Hooks.java` — `@Before`/`@After` lifecycle + DB restore
- `runnerClass/TestRunner.java` — glue = `org.test.prolaborate.stepDefinitions` + `org.test.prolaborate.hooks`
- `helpers/{charts/ChartConfigurationHelper, reports/ReportConfigurationHelper}` — reusable multi-step flow orchestration
- `stepDefinitions/` — nested sub-packages: `common/`, `charts/designerConfigurationBasedCharts/`, `charts/dynamicCharts/`, `typesOfWidgets/`, `dashboardFilters/`, `accessPermission/`, `multiFactorAuthentication/`, `userGroupInRepository/`, `usersInRepository/`, `userGroupManagement/`, `usersAndLicenseManagement/`, `signUpSettings/`, `surveyManager/`
    - `accessPermission/` holds two classes: `SingleAccessSteps` and `CustomizedAccessSteps` (search both when reusing access-permission steps).
    - `dashboardFilters/` holds two classes: `DashboardFilterSteps` and `MultiDashboardFilter` (search both — searching only `DashboardFilterSteps` misses half the package).
    - `surveyManager/` holds **five** classes: `SurveyManagerSteps`, `SurveyWizardSteps`, `SurveyRespondSteps`, `SurveyTemplateSteps`, `SurveyNotificationSteps` (search ALL five — see Survey Manager Module Standards).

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
Also note `src/test/resources/templates/FilterTemplates.feature` exists.

## BaseSteps / PageObjectManager Rules (Mandatory)
- Every step-definition class (and every helper class) MUST `extends BaseSteps`.
- Never instantiate page objects directly in a step. Access them only through `BaseSteps` protected accessors (e.g. `loginPage()`, `repositoryPage()`, `accessPermissionPage()`, `createDashboardPage()`, `myProfilePage()`, `artifactPropertiesPage()`, `topNavigationBar()`, `surveyManagerPage()`, `mySurveysPage()`, `manageSurveysPage()`, `createSurveyPage()`, `surveyDetailPage()`, `surveyRespondPage()`, `surveyTemplatesPage()`).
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

If a single-screen Page Object exceeds this size, split it into multiple page classes or move one-time validations into Step Definitions.

**Wizard pages are exempt.** A multi-stage wizard is one page object per wizard, not one per stage — splitting it would fragment shared stage-navigation state. `CreateSurveyPage` spans four stages (Basic Details → Design → Invite → Preview) in one class and is the intended shape; do not split it, and do not refuse to add a genuinely stage-scoped method to it because of the 10–15 guideline.

Measured sizes (public methods, excluding constructors) — every survey page currently sits **at or under** the guideline, so the ceiling describes reality rather than being an exception everywhere:

| Page | Methods |
|---|---|
| `CreateSurveyPage` (wizard, exempt) | 23 |
| `SurveyTemplatesPage` | 15 |
| `ManageSurveysPage` | 6 |
| `SurveyRespondPage` | 5 |
| `SurveyManagerPage` | 5 |
| `SurveyDetailPage` | 3 |
| `MySurveysPage` | 1 |

Treat these counts as a snapshot, not a contract — `.ai/project-index.md` is the maintained inventory. Re-check the class before quoting a number.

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

## Canonical Common Step Library (Use These First)
Exact annotations as they exist today. Match this wording exactly.

> The `stepDefinitions/common/` package now holds ~20 step classes (not just `CommonUiSteps` and `BurgerMenuSteps`). Search ALL of them for reuse. Current common classes and their focus:
> - `CommonUiSteps` — clicks, inputs, components, tables, browser/window, assertions
> - `BurgerMenuSteps` — burger menu + repository-configuration options
> - `RepositorySteps` — `User open repository`, open specific repository, note repositories, `Create Repository with:`
> - `ChartSteps` — choose chart type, single-level chart config, `User configures Level {int} filter with:`, query level, report widget query/subreport, link condition
> - `WidgetConfigurationSteps` — widget plus icon, widget title, source selection, fully qualified name, milestones/colors, dependency mapping query, `User config level {int} Report with:`, text/image widget
> - `DashboardOverviewSteps` — click chart, widget toolbar actions, click element in chart, chart burger menu
> - `DashboardFilterPanelSteps` — add-filter model window, filter value, condition, from/to date, min/max, remove filter
> - `DashboardSteps`, `UserSteps`, `UserGroupSteps`, `MFASteps`, `SecuritySteps`, `AccessPermissionsSteps`, `SignUpUserSteps`, `DownloadReportsSteps`, `ResourcesManagerSteps`, `ModelingLanguageSteps`, `LifecycleConfigurationSteps`, `SectionSteps`, `PropertiesWindowSteps`
>
> Note: there is NO bare generic `User click on {string}` step. Only qualified variants exist — `User click on {string} in model window` (`CommonUiSteps`), and `User click on {string} widget plus icon` / `User click on {string} widget` / `User click on {string} in chart settings` (`WidgetConfigurationSteps`). For a generic button/icon click use `User click "{button}" (button|icon)`. Do not emit `User click on "X"` on its own — it has no glue and produces an undefined step.

Navigation / auth:
- `Login as {string}`
- `User open repository`
- `User click on burger menu`
- `User click on the "{option}" option under (Repository Configuration|Portal Settings|License Configuration)`
- `User open top menu {string}`  (note: "open", not "opens")
- `User click in top menu {string}`
- `User click prolaborate header`
- `User click Home Button`
- `User click application back button`
- `Sign out the user`

Clicks / inputs:
- `User click "{button}" (button|icon)`  (single combined step — button and icon are NOT separate steps; this is the generic click)
- `User click on {string} in model window` / `User click on {string} widget plus icon` / `User click on {string} widget` / `User click on {string} in chart settings`  (qualified variants only — there is NO bare `User click on {string}`)
- `User click {string} link`
- `User click on dashboard {string} name`
- `User click {string} in breadcrumbs`
- `User click {string} in data table`
- `User enter {string} into {string}`
- `User do keyboard action {string}`  (SPACE|ENTER|F5|TAB|ESC|BACKSPACE|DELETE|ARROW_DOWN|ARROW_UP)

Components (see Component Enum Standards):
- `User open {dropdown} dropdown`
- `User (select|unselect) from dropdown "{value}"`  (was `User select from dropdown` — now supports unselect + ng-select/bootstrap)
- `User (enable|disable) the "{toggle}" toggle`
- `User select {radioButton} radio button`  (custom `{radioButton}` ParameterType, not `{string}`)
- `User click the {string} card`

Tables:
- `User click (Edit|Delete|Copy|More|Remove) on action column of "{name}" (User|Group|ACP|Repository|MDG|Profile|ReportConfiguration|Dashboards|Survey)`  (the `Survey` entity is supported — use it for Manage Surveys row actions)
- `User selects checkbox for {string} in the table`
- `User select checkbox of "{string}" in table`
- `User click filter icon of (Status|Group Name|Associated Repositories) column`
- `User click (AssociatedRepositories|RepositoryMembership) (edit|view) icon of "{name}" (Group|User)`

Browser / windows / URL:
- `User performs browser action (Refresh|Back|Forward)`  (was Refresh-only)
- `Switch to window {int}`
- `Switch to (incognito|normal) window`
- `User navigate get {string}`
- `Copy current URL` / `User navigate to copied URL`
- `User navigate to incognito browser and get {string}`
- `User select {string} from repository browser`

Assertions:
- `PB Alert message {string} should be displayed`
- `{string} button should be visible`
- `{string} button should not be visible`
- `{string} button should be disable`
- `More option should not be visible`
- `{string} should not exist in table {string} column {int}`  (all above in `CommonUiSteps`)
- `Breadcrumbs should shown {string}`  (in `userGroupManagement/UserGroupManagementSteps` — reused across modules)

Tabs / dates / windows / user config (newer reusable common steps — reuse before creating):
- `User select {string} tab`
- `User open {string} from the {string} table`
- `User click on Header (Profile|Notification) icon`  (single combined step — the `Notification` variant opens the header bell panel; do NOT create a separate notification-icon step)
- `User select start date {string}`
- `User select end date {string}`
- `Close Configure window`
- `User close Pop Up model window`
- `User close {string} window`
- `Invite user via email`
- `Get the invite link from mail`
- `Fill the porlaborate registration`
- `Get copy url link`
- `Set password to the user`
- `Mailpit inbox is cleared`  (clears the Mailpit inbox before an email-assertion scenario — use this instead of any new mail-cleanup step; all above in `CommonUiSteps`)
- `Assign Access Control Profile {string}`
- `Select User Group Membership {string}`
- `Select Default Dashboard {string}`
- `User click bulk select check box`
- `^Select AD (user|group) with (AccessProfile|UserGroupMembership) "{value}"$`  (all five in `common/UserSteps` — note this is a **different** step from the `usersInRepository` `Select AD (user|group)` variants listed above)

Filters / reports (also in `common/`, easily missed):
- `User expand filter row {int}`
- `User click the applied filter chip edit icon`
- `Remove filter value {string} in Filter by Conditions window`  (all three in `DashboardFilterPanelSteps`)
- `User initiates report download with file name {string}`
- `User downloads the completed report {string}`  (both in `DownloadReportsSteps`)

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

## Survey Manager Module Standards
The Survey Manager module (step package `stepDefinitions/surveyManager/`, feature folder `surveyManager/`) is backed by **seven** page objects:

| Page object | Accessor | Owns |
|---|---|---|
| `SurveyManagerPage` | `surveyManagerPage()` | sidebar navigation (`navigateToManageSurveys/MySurveys/Templates`), `isSidebarItemVisible(name)`, `isPermissionDeniedDisplayed()` |
| `ManageSurveysPage` | `manageSurveysPage()` | template cards, management table headers, status filter, `isSurveyListed(name)`, `hasSortOrFilterControl(column)` |
| `MySurveysPage` | `mySurveysPage()` | assigned-survey row lookup — `isSurveyListed(name)` only |
| `CreateSurveyPage` | `createSurveyPage()` | Create Survey wizard (all four stages) |
| `SurveyDetailPage` | `surveyDetailPage()` | `isTabDisplayed(tab)`, `getOverviewCardTitles()`, `isResponsesTabAvailable()` |
| `SurveyRespondPage` | `surveyRespondPage()` | participant Respond screen — header badge, progress text, `getAnswer` / `getReadOnlyAnswer` / `enterAnswer` |
| `SurveyTemplatesPage` | `surveyTemplatesPage()` | Templates screen — System/Custom sections, template preview modal, delete availability |

Read the page class before assuming a method exists; these pages are deliberately small and reads that a generic step can resolve are kept in the step definitions.

The Survey sidebar lists **three** options: **Manage Surveys, My Surveys, Templates** (`survey-sidebar-manage-link`, `survey-sidebar-my-surveys-link`, `survey-sidebar-templates-link`). **Create Survey is a card on the Manage Surveys page, not a sidebar option** — reach it with `User click the "Create Survey" card` (`Card.Create_Survey`), never with a sidebar step.

`CreateSurveyPage` models a multi-step **wizard page-object pattern** (stages: Basic Details → Design → Invite → Preview). It follows reuse-first strictly: wizard buttons (Next / Save Draft / Cancel) use `User click "{button}" (button|icon)`; Survey Name uses `User enter {string} into {string}`; the Template and Co-Authors ng-selects use the component dropdown steps (`Dropdown.TEMPLATE` / `Dropdown.CO_AUTHORS`); the Email Notifications toggle uses the toggle step (`Toggle.SURVEY_EMAIL_NOTIFICATIONS`). Only genuinely non-reusable reads/actions are promoted onto the page object, and the page's javadoc records each deliberate non-reuse with its reason (Description / Invite-message `<textarea>`, datepicker popups, ngb-nav tabs, per-row Add buttons). Do not invent new survey wizard steps when a generic step or component enum already covers the interaction.

### Survey steps that already exist (reuse before creating anything new)
The survey glue is spread across **five** classes in `surveyManager/`. Searching only `SurveyManagerSteps` misses more than half of it. Match the wording exactly.

| Class | Concern |
|---|---|
| `SurveyManagerSteps` | sidebar, Manage Surveys table, questions, participants, Survey Detail, export |
| `SurveyWizardSteps` | wizard validation, question-type selector, element/attribute modal, table column controls, download lifecycle |
| `SurveyTemplateSteps` | Templates page — System/Custom sections, preview modal, delete |
| `SurveyRespondSteps` | participant Respond screen, My Surveys listing, answer retention |
| `SurveyNotificationSteps` | invite message, in-app bell notifications, Mailpit email assertions |

#### `SurveyManagerSteps`

Navigation / access:
- `User open {string} from the Survey sidebar`  (values: `Manage Surveys`, `My Surveys`, `Templates`)
- `Permission Denied page should be displayed`
- `Header panel Surveys dropdown should show actions {string}`

Manage Surveys page:
- `Manage Surveys table should contain columns:`  (DataTable)
- `Survey template cards should be displayed`
- `User filter surveys by status {string}`
- `Survey list should show only {string} surveys`
- `survey {string} should have the following values`  (DataTable)
- `Manager Survey page should display message {string}`
- `In Name field should have copied survey name along with Copy in suffix {string}`

Create Survey wizard — questions:
- `Survey name error should be {string}`
- `User add a Q{int} {string} question {string}`
- `User update a Q{int} question {string}`
- `User add a Q{int} {string} question {string} with options:`  (DataTable)
- `Survey should contain {int} questions`
- `User drag survey question {string} above {string}`
- `survey questions should be displayed in the following order`  (DataTable)
- `Add question control should be disabled`
- `Survey questions should be editable`

Create Survey wizard — participants / co-authors:
- `User add participant {string}`
- `User add participant group {string}`
- `Participant list should contain {string}`
- `User group {string} should not be listed in the User Groups panel`
- `User {string} should not be listed in the Individual Users panel`

Survey Detail / responses / export:
- `Survey Detail should show {string} and {string} tabs`
- `Overview should show info cards:`  (DataTable)
- `Due Date card should show a days-left sub-label`
- `User answers the survey:`  (DataTable)
- `Recommendation percentage should be calculated correctly for {string}`
- `Recommendation percentage should be calculated correctly for source {string} attribute {string}`
- `Downloaded survey file {string} should have sheet {string} with columns:`  (DataTable; backed by `FileUtil` xlsx helpers)

#### `SurveyWizardSteps`

Wizard input / validation:
- `User enter survey description {string}`  (Description is a `<textarea>` — the generic input step cannot reach it)
- `User enter a survey name of {int} characters`
- `Survey {string} date error should be {string}`
- `Create Survey wizard should still be displayed`
- `Survey wizard control {string} should be disabled`
- `Survey wizard control {string} tooltip should be {string}`

Question types / element attributes:
- `Question type selector should offer only:`  (DataTable)
- `Question type selector should not offer:`  (DataTable)
- `User open the element attribute modal`
- `Attribute modal should offer the following tagged value types:`  (DataTable)
- `Generated questions should be:`  (DataTable)
- `User select element {string}`
- `User select element {string} with type {string} and stereotype {string}`
- `User select attributes for element {string}:`  (DataTable)
- `User applies recommended value to model for source {string} attribute {string}`

Manage Surveys table / detail assertions:
- `Survey {string} should not be listed in the Manage Surveys table`
- `survey {string} status badge should use style {string}`
- `Manage Surveys column {string} should not offer sort or filter control`
- `Responses tab should not be available`
- `PB Alert message {string} should not be displayed`  (negative counterpart of the `CommonUiSteps` positive form)

Download lifecycle:
- `User clears the downloaded file {string}`  (run before an export scenario; backed by `FileUtil.deleteDownloadedFile`)
- `Downloaded survey file {string} should be available within {int} seconds`  (backed by `FileUtil.millisUntilDownloaded`)

#### `SurveyTemplateSteps`
- `Templates page should list system templates:`  (DataTable)
- `System Templates section should be displayed`
- `Custom Templates section should be displayed`
- `User open template {string} preview`
- `Template preview should be displayed for {string}`
- `Template preview should show {int} questions and primary type {string}`
- `Template preview should contain {int} questions`
- `Template preview should list questions:`  (DataTable)
- `Template {string} should be listed`
- `Template {string} should not be listed`
- `User delete template {string}`
- `Custom Templates section should list {string} exactly {int} time`
- `Delete option should be available for template {string}`
- `Delete option should not be available for template {string}`

Note: saving a survey as a template is composed **entirely from existing generic steps** in the feature file (row More menu → dropdown → name input → Save). Do not create a "save as template" step.

#### `SurveyRespondSteps`
- `My Surveys should list the following surveys:`  (DataTable)
- `Survey {string} should not be listed in My Surveys`
- `completed survey should be in read-only mode`
- `My Survey page should display message {string} when hover in survey name {string}`
- `Respond header badge should be {string}`
- `Respond progress should be {string}`
- `User enters only spaces in question {string}`
- `Survey answers should be retained:`  (DataTable)
- `Completed survey answers should be:`  (DataTable)

Note: answering itself reuses `User answers the survey:` from `SurveyManagerSteps`; Save Progress / Submit use `User click "{button}" (button|icon)`; the toast uses `PB Alert message {string} should be displayed`; participant status uses `survey {string} should have the following values` with a `My Status` row.

#### `SurveyNotificationSteps`
- `User enter invite message {string}`  (Invite message is a `<textarea>`; delegates to `CreateSurveyPage.enterInviteMessage`)
- `In-app notification {string} should be received`
- `In-app notification {string} should not be received`
- `survey invitation email should be received for {string}`
- `survey invitation email should be received for {string} with the following details:`  (DataTable)
- `survey invitation email should not be received for {string}`

Cross-module entry points reused by survey features:
- Entry point (burger menu): `And User click on the "Surveys" option under Repository Configuration`
- Header top-menu visibility: `Then the {string} menu should be displayed in the header`  (backed by `topNavigationBar().isTopMenuVisible(...)`)
- Sidebar option list (DataTable): `Then the Survey sidebar should list the following options:`
- Open a survey from the table: `User open {string} from the "Manage Surveys" table`  (`CommonUiSteps`)
- Row actions: `User click More on action column of "{name}" Survey`
- Dates: `Select a (From|To) Date "{value}"`  (`DashboardFilterPanelSteps` — do NOT create survey-specific date steps)

Pattern notes:
- Survey feature files **do use `Background`** — 9 of 11 open with `Background: Given Login as "admin@prolaborate.com"` followed by the repository → burger menu → Surveys → `User open "Manage Surveys" from the Survey sidebar` navigation. `SurveyAccess.feature` and `SurveyMenuVisibility.feature` are the exceptions (per-scenario logins because each scenario logs in as a different user). Follow the shape of the file you are extending.
- Header / top-menu interactions go through the `TopNavigationBar` page object (`openTopMenu`, `isTopMenuVisible`), not a burger-menu step. In-app bell notifications go through the same page object (`openNotificationPanel`, `getNotificationTexts`, `hasNotificationContaining`) — a step class must not own the bell locator.
- The survey suite is the house exemplar for **DataTable-driven steps** (`User answers the survey:`, `Overview should show info cards:`, `Manage Surveys table should contain columns:`). When a step needs a list or a set of rows, take a `DataTable` instead of inventing one step per value.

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
A module package may hold **several** step classes split by concern — `surveyManager/` holds five. Prefer adding a **new peer class in the same package** over growing the shipped module class when the new steps form their own concern (a distinct screen, a distinct assertion layer). Rationale, recorded in `SurveyWizardSteps`:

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
- For steps with several fixed variants, follow the house pattern of regex annotations with capture groups/alternations anchored by `^...$` (e.g. `@And("^User (Enable|Disable) Sign Up Settings$")`) instead of creating separate steps per variant.
- Prefer robust locators with stable attributes (`id`, `aria-*`, strong labels) and the app's Angular/PrimeNG structures (`p-datatable`, `ng-select`, `ng-dropdown-panel`, `ngb-modal-window`, `p-paginator`, `fa-icon`).
- Reuse centralized helpers instead of hand-rolling: `ClickUtils` (`buildLocator`, `clickIfEnabled`, `clickFirstVisible`, `isDisabled`, `scrollToCenter`), `ActionUtils` (`mouseHover`, `mouseHoverUsingJS`, `scroll`, `doubleClick`, `leftClick`, `enter`, `paste`).
- `TableUtil` for header-driven table reads: `getColumnIndex(header)`, `getColumnValues(tableName, columnNo)`, `getTableColumnValue(rowIdentifier, columnName)` — use these instead of index-hardcoded XPaths.
- `FileUtil` for download-and-verify assertions: `isFileDownloaded(fileName, timeoutSeconds)`, `deleteDownloadedFile(fileName)`, `millisUntilDownloaded(fileName, timeoutSeconds)`, `validatePdf(fileName)`, `readXlsxStrings(fileName)`, `xlsxContainsColumns(fileName, columns)`, `xlsxHasSheet(fileName, sheetName)`. Any "exported file should contain …" expectation goes through these — do not parse workbooks inline in a step. Clear a stale download with `deleteDownloadedFile` before an export scenario; use `millisUntilDownloaded` for "available within N seconds" timing assertions.
- `MailUtil` for email assertions (Mailpit REST, `http://localhost:8025/api/v1`): `getActivationLink()`, `getInviteLink()`, `deleteAllMails()`, and the recipient-scoped reads `getMailCountFor(recipient)`, `waitForMailFor(recipient, timeoutSeconds)`, `getLatestMailSubjectFor(recipient)`, `getLatestMailBodyFor(recipient)`. Any "email should be received / should not be received" expectation goes through these — never open a mail client, parse MIME, or hit the Mailpit endpoint inline in a step. Clear the inbox first with the existing `Mailpit inbox is cleared` step.
- Handle loader/page readiness before interaction (see WaitUtils Conventions).
- Assert visible outcomes with clear failure messages.
- Keep methods focused: one behavior per step.
- **Open every new step class with a "Reuse-first:" javadoc block.** This is the house convention — all four survey step classes follow it. The block names the existing steps the feature reuses, and records each deliberate non-reuse with its reason. Example from `SurveyNotificationSteps`: *"the five per-event notification toggles were added as `Toggle` constants so they reuse that same step rather than getting steps of their own"*; from `SurveyWizardSteps`: *"Description is a `<textarea>`, so the generic `User enter {string} into {string}` step cannot reach it — it resolves `following::input[1]`"*. A new step with no recorded justification is a review failure.

### Notification and email assertion layer
Survey notifications span three mechanisms — use the existing one for each, and create no new steps:
- **Settings toggles** → `Toggle.SURVEY_NOTIFY_*` constants driven by `User (enable|disable) the "{toggle}" toggle`.
- **In-app (bell)** → `TopNavigationBar` (`openNotificationPanel`, `getNotificationTexts`, `hasNotificationContaining`, `isNotificationPanelDisplayed`), reached with `User click on Header Notification icon`. Assert with `In-app notification {string} should (not )?be received`.
- **Email** → `MailUtil` (Mailpit). Assert with `survey invitation email should (not )?be received for {string}`, optionally with the DataTable variant.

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
- `sleep(int ms)` — last resort only. There is **no no-arg `sleep()` overload**; `sleep()` will not compile.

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
- `.ai/dom/*.html` holds captured DOM snapshots of the screens being automated (`survey-manager.html`, `manage-survey.html`, `create-survey.html`, `create-survey step 2|3|4.html`, `DashboardViewPage.html`). Read the relevant snapshot before designing locators — it is the source for `data-test` / `id` / `aria-label` values, and it is how the locator preference order above is actually satisfied.
- **Snapshot gaps.** Three screens have shipped page objects but **no snapshot**: the participant Respond page (`SurveyRespondPage`), the Templates page (`SurveyTemplatesPage`), and Notification Settings (the `Toggle.SURVEY_NOTIFY_*` controls). For these, derive locators from the existing page class first, and capture a snapshot into `.ai/dom/` before adding new locators rather than guessing.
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