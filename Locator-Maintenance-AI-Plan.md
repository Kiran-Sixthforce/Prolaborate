# Locator Maintenance Improvement Plan (AI + Automation)

## Current Problem Found in This Project

- Locator definitions are highly concentrated in step files, not page objects.
- Raw locator usage is very high in test code (`By.*`) and this causes frequent breakage when UI changes.
- Finding impacted tests is time-consuming because locators are duplicated across files.

## Immediate Fix: Generate Locator Inventory

Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\locator-audit.ps1
```

Generated reports:

- `TestResults/locator-inventory.csv`: every found locator with file + line.
- `TestResults/locator-duplicates.csv`: repeated locator values across files.
- `TestResults/locator-summary.json`: totals + hotspot files.

## How To Find All Usages Quickly

If a locator changed in UI, search exact value:

```powershell
Get-ChildItem -Recurse -File -Path .\src -Include *.java | Select-String -Pattern "//button/span[text()='Create User Group']"
```

If a page area changed, search by keyword:

```powershell
Get-ChildItem -Recurse -File -Path .\src -Include *.java | Select-String -Pattern "User Group Management"
```

## AI-Assisted Workflow (Recommended)

1. Generate report with `locator-audit.ps1`.
2. Pick top 1 hotspot file from `locator-summary.json`.
3. Ask AI to refactor raw `By.xpath(...)` calls into page methods in `src/main/java/prolaborate/pages/...`.
4. Keep step definitions behavior-only: call page methods, avoid direct locators.
5. Re-run audit and confirm hotspot count drops.
6. Repeat per module.

## Target Architecture

- `src/main/java/prolaborate/pages/*`: all locators and page-level actions.
- `src/test/java/.../stepDefinitions/*`: no raw locators.
- Shared dynamic locators should be methods returning `By` in page/component classes.

## Rules For Stable Locators

- Prefer `id`, `data-testid`, or stable `aria-*` attributes.
- Avoid fragile full XPaths with deep DOM hierarchy.
- Use semantic locator names (`createUserGroupButton`, `breadcrumbsPortalSettings`).
- Centralize repeated locators into one page/component class.

## Practical AI Prompts You Can Reuse

Prompt 1:
`Refactor this step definition so it contains no By.xpath or driver.findElement calls. Move locators and actions into the right page object class and keep step text unchanged.`

Prompt 2:
`Given this failed locator and this HTML snippet, propose 3 more stable selectors ranked by robustness.`

Prompt 3:
`Compare old and new DOM snippets and suggest updated locators only where necessary. Return changed locators with file and line impact.`

