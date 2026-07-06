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
    - `User click on the "{option}" option under Portal Settings`
    - `User click "{button}" button`
    - `Sign out the user`

## Mandatory Reuse Sources (Search Order)
1. `src/test/java/org/test/prolaborate/stepDefinitions/common/`
2. `src/test/java/org/test/prolaborate/stepDefinitions/**` (all modules)
3. `src/test/resources/featureFiles/**` (existing feature wording)

Always prefer exact text reuse from existing steps/features before creating new lines.
If an existing feature already contains a full setup flow for the same area (for example dashboard creation, chart creation, filter opening, save flow), reuse that exact flow structure and wording instead of summarizing it.

## Canonical Common Step Library (Use These First)
- `Login as {string}`
- `User open repository`
- `User click on burger menu`
- `User click on the "{option}" option under (Repository Configuration|Portal Settings|License Configuration)`
- `User click "{button}" button`
- `User click "{button}" icon`
- `User open {dropdown} dropdown`
- `User select from dropdown {string}`
- `User click on {string} in model window`
- `User click on dashboard {string} name`
- `User performs browser action Refresh`
- `User send a input {string} {string}`
- `User select {string} from repository browser`
- `User click {string} in breadcrumbs`
- `User click {string} in data table`
- `User opens top menu {string}`
- `Switch to window {int}`
- `Switch to (incognito|normal) window`
- `User navigate get {string}`
- `Sign out the user`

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
    - `User select from dropdown {string}`
- Prefer `User click "{button}" button` over creating new click phrasing.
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
    - `User select from dropdown {string}`
- Keep dropdown actions split into two separate feature lines (open first, then select).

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
- Use `BaseSteps` and existing wait helpers from `WaitUtils`.
- Prefer robust locators with stable attributes (`id`, `aria-*`, strong labels).
- Handle loader/page readiness before interaction.
- Assert visible outcomes with clear failure messages.
- Keep methods focused: one behavior per step.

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
