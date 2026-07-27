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
- `pages/{BasePage, LoginPage, RepositoryPage, AccessPermissionPage, CreateDashboardPage, MyProfilePage, ArtifactPropertiesPage, MySurveysPage, ManageSurveysPage, SurveyManagerPage, CreateSurveyPage}`
- `pages/components/{TopNavigationBar, Dropdown, RadioButton, Toggle, Card}` — Dropdown/RadioButton/Toggle/Card are **enums**; `TopNavigationBar` is NOT an enum — it is a page object (`extends BasePage`) reached via the `topNavigationBar()` accessor (methods: `clickHeaderLogo`, `clickHomeButton`, `clickProfileIcon`, `clickTopNavigationBarBackButton`, `openTopMenu(ariaLabel)`, `isTopMenuVisible(menuName)`)
- `utils/{WaitUtils, ClickUtils, ActionUtils, TableUtil, ConfigReader, MailUtil, MFAUtil, MFAQRUtil, QueryReader, FeatureUtil, FileUtil}`

Test code — `src/test/java/org/test/prolaborate/`
- `base/{BaseSteps, PageObjectManager}`
- `hooks/Hooks.java` — `@Before`/`@After` lifecycle + DB restore
- `runnerClass/TestRunner.java` — glue = `org.test.prolaborate.stepDefinitions` + `org.test.prolaborate.hooks`
- `helpers/{charts/ChartConfigurationHelper, reports/ReportConfigurationHelper}` — reusable multi-step flow orchestration
- `stepDefinitions/` — nested sub-packages: `common/`, `charts/designerConfigurationBasedCharts/`, `charts/dynamicCharts/`, `typesOfWidgets/`, `dashboardFilters/`, `accessPermission/`, `multiFactorAuthentication/`, `userGroupInRepository/`, `usersInRepository/`, `userGroupManagement/`, `usersAndLicenseManagement/`, `signUpSettings/`, `surveyManager/`
    - `accessPermission/` holds two classes: `SingleAccessSteps` and `CustomizedAccessSteps` (search both when reusing access-permission steps).
    - `surveyManager/SurveyManagerSteps` is the Survey Manager module (see Survey Manager Module Standards).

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
- Never instantiate page objects directly in a step. Access them only through `BaseSteps` protected accessors (e.g. `loginPage()`, `repositoryPage()`, `accessPermissionPage()`, `createDashboardPage()`, `myProfilePage()`, `artifactPropertiesPage()`, `topNavigationBar()`, `surveyManagerPage()`, `mySurveysPage()`, `manageSurveysPage()`, `createSurveyPage()`).
- Page objects are created lazily and cached per thread by `PageObjectManager` (thread-local, set via `initPage()` in `Hooks`).
- Adding a NEW page object requires TWO registrations, or it will not be reachable:
    1. Add a private field + lazy getter in `PageObjectManager`.
    2. Add a matching `protected` accessor in `BaseSteps` delegating to `pages().<page>()`.
- Page objects extend `BasePage(WebDriver)` (initialised with `PageFactory`). Much UI logic currently lives inline in step classes using `By` + `WaitUtils`/`ClickUtils` — that is acceptable; only promote to a page object when it is genuinely reused.
- `ScenarioContext` (via `context()` where wired) is available to pass state between steps within a scenario.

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

- getPreviewBadgeText()
- isPreviewReadOnly()
- getSurveyNameError()
- getNoParticipantsMessage()
- getPreviewQuestionCount()

These validations should remain inside Step Definitions unless reused by multiple scenarios.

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

A Page Object should typically contain:

- 10–15 reusable business methods
- Only the locators required by those methods

If the generated Page Object exceeds this size, split it into multiple page classes or move one-time validations into Step Definitions.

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
- `User click (Edit|Delete|Copy|More|Remove) on action column of "{name}" (User|Group|ACP|Repository|MDG|Profile|ReportConfiguration|Dashboards)`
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

Tabs / dates / windows / user config (newer reusable common steps — reuse before creating):
- `User select {string} tab`
- `User open {string} from the {string} table`
- `User click on Header Profile icon`
- `User select start date {string}`
- `User select end date {string}`
- `Close Configure window`
- `User close Pop Up model window`
- `User close {string} window`
- `Invite user via email`
- `Get the invite link from mail`
- `Fill the porlaborate registration`
- `Get copy url link`
- `Set password to the user`  (all above in `CommonUiSteps`)
- `Assign Access Control Profile {string}`
- `Select User Group Membership {string}`
- `Select Default Dashboard {string}`
- `User click bulk select check box`  (all four in `common/UserSteps`)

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
The Survey Manager module (`stepDefinitions/surveyManager/SurveyManagerSteps`, feature folder `surveyManager/`) is backed by four page objects — `SurveyManagerPage` (sidebar; `isSidebarItemVisible(...)`), `ManageSurveysPage` (template cards + management table + "No surveys found"), `MySurveysPage` ("No surveys assigned to you"), `CreateSurveyPage` (Create Survey wizard) — reached via `surveyManagerPage()` / `manageSurveysPage()` / `mySurveysPage()` / `createSurveyPage()` accessors. The Survey sidebar lists four options: **Manage Surveys, Create Survey, My Surveys, Templates**.

`CreateSurveyPage` models a multi-step **wizard page-object pattern** (stages: Basic Details → Design → Invite → Preview). It follows reuse-first strictly: wizard buttons (Next / Save Draft / Cancel) use `User click "{button}" (button|icon)`; Survey Name uses `User enter {string} into {string}`; the Template and Co-Authors ng-selects use the component dropdown steps (`Dropdown.TEMPLATE` / `Dropdown.CO_AUTHORS`); the Email Notifications toggle uses the toggle step (`Toggle.SURVEY_EMAIL_NOTIFICATIONS`). Only genuinely non-reusable reads/actions are promoted onto the page object, and the page's javadoc records each deliberate non-reuse with its reason (Description / Invite-message `<textarea>`, datepicker popups, ngb-nav tabs, per-row Add buttons). Do not invent new survey wizard steps when a generic step or component enum already covers the interaction.

Reuse these existing steps before creating new ones:
- Entry point (burger menu): `And User click on the "Surveys" option under Repository Configuration`
- Header top-menu visibility: `Then the {string} menu should be displayed in the header`  (backed by `topNavigationBar().isTopMenuVisible(...)`)
- Sidebar option list (DataTable): `Then the Survey sidebar should list the following options:`

Pattern notes:
- Survey feature files currently use **no `Background`** — each scenario starts with its own `Given Login as "..."`. Follow the existing file's shape when extending it; do not force a `Background` in.
- Header / top-menu interactions go through the `TopNavigationBar` page object (`openTopMenu`, `isTopMenuVisible`), not a burger-menu step.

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
    - `User config single level "{string}" chart`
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
- Run `mvn -q -DskipTests test-compile`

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
- `And  User choose "{string}" chart type`

Single-level chart configuration:
- `And  User config single level "{string}" chart`
- followed by the existing data table structure already used in current chart features

Save flow:
- `And  User click "Next" button`
- `And  User click "Next" button`
- `And  User click on "Save" in model window`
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
- Reuse centralized helpers instead of hand-rolling: `ClickUtils` (`buildLocator`, `clickIfEnabled`, `clickFirstVisible`, `isDisabled`, `scrollToCenter`), `ActionUtils` (`mouseHover`, `mouseHoverUsingJS`, `scroll`, `doubleClick`, `leftClick`, `enter`, `paste`), `TableUtil.getColumnIndex(header)` for header-driven table cells.
- Handle loader/page readiness before interaction (see WaitUtils Conventions).
- Assert visible outcomes with clear failure messages.
- Keep methods focused: one behavior per step.

## WaitUtils Usage (Current API)
Static-import `prolaborate.utils.WaitUtils.*`. Available methods:
- `waitForAppReady()` — document.readyState + loaders gone + DOM stability
- `waitForCommonLoader()` — waits out block-ui / spinners / "Loading Data" / "Generating Chart"
- `waitForChartFullyLoaded()` — loader + highcharts container + series rendered + stabilized
- `waitForLoaderToDisappear(By)` / `waitForInvisibility(By)`
- `waitForRepositoryPage()` — repository list readiness
- `waitForClickable(By)` / `waitUntilVisible(By)` — return the `WebElement`
- `waitUntil(BooleanSupplier)` — wait for a custom condition
- `safeClick(WebElement)` — app-ready + scroll + retry click
- `sleep(int ms)` (and a no-arg `sleep()` overload) — last resort only

Conventions:
- Before interacting after a navigation/action, call `waitForAppReady()` and, when a loader can appear, `waitForCommonLoader()`.
- For any chart assertion/interaction, use `waitForChartFullyLoaded()` before reading the chart.
- Prefer explicit `waitForClickable` / `waitUntilVisible` over `sleep()`.

## Component Enum Standards (Dropdown / RadioButton / Toggle / Card)
UI controls are modeled as enums in `prolaborate.pages.components` and resolved by display name via `@ParameterType` in `CommonUiSteps`:
- `Dropdown` — `uiValue` (visible label); used by `User open {dropdown} dropdown`. Includes the Survey wizard ng-selects `TEMPLATE` (`"Template (recommended)"`) and `CO_AUTHORS` (`"Co-Authors"`).
- `RadioButton` — `displayName` + `id`; used by `User select {radioButton} radio button`.
- `Toggle` — `displayName` + `id`; used by `User (enable|disable) the "{toggle}" toggle`. Includes the Survey wizard toggle `SURVEY_EMAIL_NOTIFICATIONS` (`"Email Notifications"` / id `surveyEmailNotif`).
- `Card` — `displayName` + `dataTest`; used by `User click the {string} card`. Now includes the Survey Manager cards: `Create Survey` → `survey-manage-create-card`, `Cloud Readiness Assessment` → `survey-manage-cloud-card`, `Lifecycle Assessment` → `survey-manage-lifecycle-card`, `Application Rationalization` → `survey-manage-rationalization-card`, `Stakeholder Assessment` → `survey-manage-stakeholder-card`.

Rule: to support a NEW dropdown / radio / toggle / card, **add a constant to the enum** (display name + id/uiValue/dataTest). Do NOT create a new locator-based step for it — reuse the existing generic component step. Only add a new step when the interaction pattern itself is new. Worked example: the Survey cards above were added as `Card` constants and reuse the existing `User click the {string} card` step — no new step was created.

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
- The DB provider is selected via `DatabaseFactory` (`DatabaseService` backed by `MySqlDatabaseUtils` or `MsSqlDatabaseUtils`); MSSQL restore assets exist (`src/test/resources/ms_ea_db.sql`, `ms_prolaborate.sql`). Do not hardcode a specific DB engine in steps.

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
- Compile result (`test-compile` pass/fail).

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