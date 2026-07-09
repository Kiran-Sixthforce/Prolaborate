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
- `pages/{BasePage, LoginPage, RepositoryPage, AccessPermissionPage, CreateDashboardPage, MyProfilePage}`
- `pages/components/{TopNavigationBar, Dropdown, RadioButton, Toggle, Card}` — Dropdown/RadioButton/Toggle/Card are **enums**
- `utils/{WaitUtils, ClickUtils, ActionUtils, TableUtil, ConfigReader, MailUtil, MFAUtil, MFAQRUtil, QueryReader, FeatureUtil, FileUtil}`

Test code — `src/test/java/org/test/prolaborate/`
- `base/{BaseSteps, PageObjectManager}`
- `hooks/Hooks.java` — `@Before`/`@After` lifecycle + DB restore
- `runnerClass/TestRunner.java` — glue = `org.test.prolaborate.stepDefinitions` + `org.test.prolaborate.hooks`
- `helpers/{charts/ChartConfigurationHelper, reports/ReportConfigurationHelper}` — reusable multi-step flow orchestration
- `stepDefinitions/` — nested sub-packages: `common/`, `charts/designerConfigurationBasedCharts/`, `charts/dynamicCharts/`, `typesOfWidgets/`, `dashboardFilters/`, `accessPermission/`, `multiFactorAuthentication/`, `userGroupInRepository/`, `usersInRepository/`, `userGroupManagement/`, `usersAndLicenseManagement/`, `signUpSettings/`

### Feature folder name != step-definition package name
Do not assume a 1:1 mapping. Confirmed divergences:
- feature `accessPermissions/` ↔ step pkg `accessPermission/` (singular)
- feature `userAndLicenseManagement/` ↔ step pkg `usersAndLicenseManagement/`
- feature `charts/dynamicChats/` (existing typo "Chats") ↔ step pkg `charts/dynamicCharts/`
- feature `multiDashboardFilter/`, `multiDashboardFilterQuery/`, `dashboardFilter/` have no direct 1:1 package
Also note `src/test/resources/templates/FilterTemplates.feature` exists.

## BaseSteps / PageObjectManager Rules (Mandatory)
- Every step-definition class (and every helper class) MUST `extends BaseSteps`.
- Never instantiate page objects directly in a step. Access them only through `BaseSteps` protected accessors (e.g. `loginPage()`, `repositoryPage()`, `accessPermissionPage()`, `createDashboardPage()`, `myProfilePage()`, `topNavigationBar()`).
- Page objects are created lazily and cached per thread by `PageObjectManager` (thread-local, set via `initPage()` in `Hooks`).
- Adding a NEW page object requires TWO registrations, or it will not be reachable:
    1. Add a private field + lazy getter in `PageObjectManager`.
    2. Add a matching `protected` accessor in `BaseSteps` delegating to `pages().<page>()`.
- Page objects extend `BasePage(WebDriver)` (initialised with `PageFactory`). Much UI logic currently lives inline in step classes using `By` + `WaitUtils`/`ClickUtils` — that is acceptable; only promote to a page object when it is genuinely reused.
- `ScenarioContext` (via `context()` where wired) is available to pass state between steps within a scenario.

## Mandatory Reuse Sources (Search Order)
1. `src/test/java/org/test/prolaborate/stepDefinitions/common/`
2. `src/test/java/org/test/prolaborate/stepDefinitions/**` (all modules)
3. `src/test/resources/featureFiles/**` (existing feature wording)

Always prefer exact text reuse from existing steps/features before creating new lines.
If an existing feature already contains a full setup flow for the same area (for example dashboard creation, chart creation, filter opening, save flow), reuse that exact flow structure and wording instead of summarizing it.

## Canonical Common Step Library (Use These First)
Exact annotations as they exist today (mostly in `stepDefinitions/common/CommonUiSteps.java` and `BurgerMenuSteps.java`). Match this wording exactly.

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
- `User click "{button}" (button|icon)`  (single combined step — button and icon are NOT separate steps)
- `User click on {string}`  (generic; e.g. `User click on "Create New"`)
- `User click {string} link`
- `User click on {string} in model window`
- `User click on dashboard {string} name`
- `User click {string} in breadcrumbs`
- `User click {string} in data table`
- `User enter {string} into {string}`
- `User do keyboard action {string}`  (SPACE|ENTER|F5|TAB|ESC|BACKSPACE|DELETE|ARROW_DOWN|ARROW_UP)

Components (see Component Enum Standards):
- `User open {dropdown} dropdown`
- `User (select|unselect) from dropdown "{value}"`  (was `User select from dropdown` — now supports unselect + ng-select/bootstrap)
- `User (enable|disable) the "{toggle}" toggle`
- `User select {string} radio button`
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
    - `And  User click on "Create New"`
    - `And  User click "Add Widget" icon`
    - `And  User click "Add New" button`
      instead of generic phrases such as:
    - `User creates a dashboard`
    - `User creates a widget`
- Use existing chart configuration steps such as:
    - `User config single level "{string}" chart`
    - `User configures Level 1 filter with:`
    - `User configures Level 2 filter with:`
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

## Dashboard And Chart Setup Templates
When testcase intent maps to dashboard/chart creation, prefer these existing setup chains before inventing new wording.

Dashboard navigation:
- `When User open repository`
- `And  User click on burger menu`
- `And  User click on the "Dashboards" option under Repository Configuration`

Create dashboard:
- `And  User click "Create Dashboard" button`
- `And  User click on "Create New"`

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
- `And  Enter the dashboard name "{string}"`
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
- Prefer robust locators with stable attributes (`id`, `aria-*`, strong labels) and the app's Angular/PrimeNG structures (`p-datatable`, `ng-select`, `ng-dropdown-panel`, `ngb-modal-window`, `p-paginator`, `fa-icon`).
- Reuse centralized helpers instead of hand-rolling: `ClickUtils` (`buildLocator`, `clickIfEnabled`, `clickFirstVisible`, `isDisabled`, `scrollToCenter`), `ActionUtils` (`mouseHover`, `scroll`), `TableUtil.getColumnIndex(header)` for header-driven table cells.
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
- `safeClick(WebElement)` — app-ready + scroll + retry click
- `sleep(int ms)` / `sleep()` — last resort only

Conventions:
- Before interacting after a navigation/action, call `waitForAppReady()` and, when a loader can appear, `waitForCommonLoader()`.
- For any chart assertion/interaction, use `waitForChartFullyLoaded()` before reading the chart.
- Prefer explicit `waitForClickable` / `waitUntilVisible` over `sleep()`.

## Component Enum Standards (Dropdown / RadioButton / Toggle / Card)
UI controls are modeled as enums in `prolaborate.pages.components` and resolved by display name via `@ParameterType` in `CommonUiSteps`:
- `Dropdown` — `uiValue` (visible label); used by `User open {dropdown} dropdown`.
- `RadioButton` — `displayName` + `id`; used by `User select {string} radio button`.
- `Toggle` — `displayName` + `id`; used by `User (enable|disable) the "{toggle}" toggle`.
- `Card` — `displayName` + `dataTest`; used by `User click the {string} card`.

Rule: to support a NEW dropdown / radio / toggle / card, **add a constant to the enum** (display name + id/uiValue/dataTest). Do NOT create a new locator-based step for it — reuse the existing generic component step. Only add a new step when the interaction pattern itself is new.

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
