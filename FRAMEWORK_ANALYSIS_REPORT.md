# Selenium Java Automation Framework Analysis

Static scan date: `2026-07-29`
Project root: `C:\Work_Space\workspace\Prolaborate`
Primary focus file supplied by user: `src/test/resources/featureFiles/surveyManager/ManageSurveys.feature`

## Executive Summary

This is a Maven-based Selenium + Cucumber + TestNG UI automation framework organized around:

- page objects under `src/main/java/prolaborate/pages`
- step definitions under `src/test/java/org/test/prolaborate/stepDefinitions`
- thread-local driver/session management
- Cucumber hooks for browser lifecycle and database restore
- utility-heavy synchronization and UI interaction helpers
- DB-backed environment reset using MySQL or SQL Server

The framework is functional and broad, but it is also uneven: newer survey pages follow cleaner page-object practices, while older step definitions still contain a large amount of direct locator logic and duplicated UI handling.

---

## 1. Technology Stack

| Area | Findings | Evidence |
|---|---|---|
| Programming language | Java 16 | `pom.xml:204` |
| Build tool | Maven | `pom.xml:199` |
| UI automation | Selenium 4.26.0 | `pom.xml:16` |
| Driver binaries | Native browser drivers; `WebDriverManager` is declared but not visibly used in code | `pom.xml:22`, `src/main/java/prolaborate/core/driver/DriverFactory.java:19` |
| Test framework | TestNG | `pom.xml:36`, `src/test/java/org/test/prolaborate/runnerClass/TestRunner.java:16` |
| BDD framework | Cucumber 7.18.0 + TestNG adapter + PicoContainer dependency | `pom.xml:55`, `pom.xml:67`, `pom.xml:73` |
| Reporting | Extent Reports + Cucumber 7 adapter | `pom.xml:173`, `pom.xml:180`, `src/test/resources/extent.properties:3` |
| Logging | Mostly `System.out.println`; SLF4J and Log4j bridge declared, but not used as primary logging style | `pom.xml:102`, `pom.xml:109`, `src/test/java/org/test/prolaborate/hooks/Hooks.java:44` |
| Version control | Git, GitHub remote configured | `.git`, remote `origin -> github.com/Kiran-Sixthforce/Prol.git` |
| CI/CD | No active Jenkinsfile, GitHub Actions workflow, Azure pipeline, or Docker pipeline config found in repo | repo scan |
| DB integrations | MySQL + Microsoft SQL Server JDBC | `pom.xml:158`, `pom.xml:166` |
| File/data libs | Apache POI, PDFBox, JSON | `pom.xml:29`, `pom.xml:81`, `pom.xml:193` |
| MFA libs | AeroGear OTP, ZXing | `pom.xml:132`, `pom.xml:138` |
| Screenshot libs | `ashot` dependency declared, but no code usage found | `pom.xml:89` |
| Mail/test inbox | MailSlurp dependency declared; actual code uses Mailpit HTTP API via OkHttp | `pom.xml:187`, `src/main/java/prolaborate/utils/MailUtil.java:15` |

### External libraries actually visible in code

- Selenium WebDriver
- Cucumber Java/TestNG
- TestNG assertions
- Apache POI
- PDFBox
- JSON (`org.json`)
- ZXing
- AeroGear OTP
- OkHttp (used transitively through another dependency or managed elsewhere)
- Apache Commons IO / Lang

---

## 2. Project Architecture

## Folder structure

| Path | Purpose |
|---|---|
| `src/main/java/prolaborate/base` | Base lifecycle entrypoints |
| `src/main/java/prolaborate/core` | Driver, DB, scenario context |
| `src/main/java/prolaborate/pages` | Page Object classes |
| `src/main/java/prolaborate/pages/components` | Shared UI components / enums |
| `src/main/java/prolaborate/utils` | Cross-cutting utilities |
| `src/test/java/org/test/prolaborate/base` | Base step plumbing + page manager |
| `src/test/java/org/test/prolaborate/hooks` | Cucumber hooks |
| `src/test/java/org/test/prolaborate/runnerClass` | Test runner |
| `src/test/java/org/test/prolaborate/helpers` | Reusable configuration helpers |
| `src/test/java/org/test/prolaborate/stepDefinitions` | Cucumber step definitions |
| `src/test/resources/featureFiles` | Feature files by module |
| `src/test/resources` | Config, SQL baselines, report config, JSON data, downloads |
| `TestData`, `TestResults`, `target`, `test-output` | Output and supporting artifacts |

## Package structure

- Production-side automation code lives under `prolaborate.*`
- Test orchestration code lives under `org.test.prolaborate.*`
- This split is intentional: framework/page code is kept separate from BDD glue code

## Design patterns used

| Pattern | Present | Notes | Evidence |
|---|---|---|---|
| Page Object Model | Yes | Strongly used for survey pages and common pages | `src/main/java/prolaborate/pages/BasePage.java:6` |
| Page Object Manager | Yes | Lazy creates page instances per thread | `src/test/java/org/test/prolaborate/base/PageObjectManager.java:7` |
| Factory Pattern | Yes | Browser factory and DB factory | `src/main/java/prolaborate/core/driver/DriverFactory.java:19`, `src/main/java/prolaborate/core/db/DatabaseFactory.java:10` |
| Singleton-like | Partial | DB service is cached as one static instance; not a formal singleton class | `src/main/java/prolaborate/core/db/DatabaseFactory.java:7` |
| Builder | No explicit builder classes found | N/A |
| Strategy | Partial | `DatabaseService` interface with MySQL / MSSQL implementations functions as a strategy | `src/main/java/prolaborate/core/db/DatabaseService.java:5` |
| Dependency Injection | Limited | `cucumber-picocontainer` is declared but not visibly used; current pattern relies on inheritance + thread locals | `pom.xml:73` |
| Thread-local session pattern | Yes | Driver, page manager, scenario, DB timestamp are thread-local | `src/main/java/prolaborate/core/driver/DriverManager.java:10`, `src/test/java/org/test/prolaborate/hooks/Hooks.java:17` |
| Component enums | Yes | `Card`, `Dropdown`, `RadioButton`, `Toggle` model reusable UI names | `src/main/java/prolaborate/pages/components/Card.java:3` |

## Custom framework pattern

The dominant custom pattern is:

`Hook -> BaseClass -> DriverFactory/DriverManager -> BaseSteps/PageObjectManager -> Page Object -> Step Definition`

This is the actual execution chain a new engineer needs to understand first.

---

## 3. Framework Components

## Base classes

| Class | Responsibility | Evidence |
|---|---|---|
| `BaseClass` | Browser start/quit + initial navigation | `src/main/java/prolaborate/base/BaseClass.java:10` |
| `BasePage` | Common superclass for all page objects; initializes PageFactory | `src/main/java/prolaborate/pages/BasePage.java:6` |
| `BaseSteps` | Thread-local access to lazily created page objects | `src/test/java/org/test/prolaborate/base/BaseSteps.java:9` |

## Utilities

| Utility | Purpose |
|---|---|
| `WaitUtils` | Explicit/fluent waits, loader handling, app readiness, safe click |
| `ClickUtils` | Guarded clicking, locator construction, scroll-to-center |
| `ActionUtils` | Hover, double click, keyboard paste/enter, JS hover |
| `ConfigReader` | Loads `config.properties` and `testdata.properties` |
| `FileUtil` | Download polling, PDF validation, Excel sheet/column checks |
| `FeatureUtil` | Extracts module/feature metadata from Cucumber scenario URI |
| `MailUtil` | Reads activation/invite emails from local Mailpit |
| `MFAUtil` | Stores and reads MFA secrets in JSON |
| `MFAQRUtil` | Decodes MFA QR using ZXing/canvas/data-uri fallbacks |
| `QueryReader` | Reads named SQL queries from `queries.json` |
| `TableUtil` | Table column index/value helpers |

## Helpers

| Helper | Purpose |
|---|---|
| `ChartConfigurationHelper` | Encapsulates chart configuration steps from maps |
| `ReportConfigurationHelper` | Encapsulates report configuration steps from maps |

## Driver management

- Primary driver and incognito driver are both supported.
- Active driver is tracked via `ThreadLocal<DriverSession>`.
- Browser choice is config driven (`chrome`, `firefox`, `edge`).
- Chrome startup is heavily customized for downloads, password-manager suppression, and profile isolation.

Key files:

- `src/main/java/prolaborate/core/driver/DriverFactory.java:19`
- `src/main/java/prolaborate/core/driver/DriverManager.java:10`

## Wait utilities

Main synchronization methods:

- `waitForAppReady`
- `waitForCommonLoader`
- `waitForChartFullyLoaded`
- `waitForLoaderToDisappear`
- `waitForInvisibility`
- `waitForClickable`
- `waitUntilVisible`
- `waitUntil`
- `safeClick`

Key file: `src/main/java/prolaborate/utils/WaitUtils.java:16`

## Click utilities

- `clickIfEnabled`
- `clickFirstVisible`
- `isDisabled`
- `scrollToCenter`
- `buildLocator`

Key file: `src/main/java/prolaborate/utils/ClickUtils.java:10`

## JavaScript utilities

Mostly embedded in `WaitUtils`, `ClickUtils`, `ActionUtils`, and `MFAQRUtil`.

- readiness checks: `document.readyState`
- DOM stability checks
- `scrollIntoView`
- synthetic hover
- canvas extraction for QR images

## Screenshot utilities

- No framework screenshot helper class found.
- `ashot` is declared but unused in the current code scan.
- Screenshot-on-failure flags exist in config, but no visible implementation consumes them.

## Reporting utilities

- Extent reporting is configured through `extent.properties` and `extent-config.xml`.
- No custom report manager class found.
- Reporting appears adapter-driven rather than framework-driven.

---

## 4. Selenium Usage

| Selenium capability | Status | Notes |
|---|---|---|
| Explicit waits | Yes | `WebDriverWait` used broadly |
| Implicit waits | Partial | `WaitUtils` reads/restores implicit timeout, but no global setup from `config.properties` found |
| Fluent waits | Yes | Central to app readiness and loader handling |
| Window handling | Yes | Used in common, signup, and user group steps |
| Frames | No usage found |
| Alerts | No usage found |
| `JavascriptExecutor` | Yes | Readiness, scrolling, canvas, hover |
| `Actions` class | Yes | hover, double click, click, key chords |
| `Select` class | Yes | Date-picker year/month dropdowns in step definitions |
| Shadow DOM | No real usage found |
| Relative locators | Yes, limited | Used in access permissions and repository-user flows |
| Dynamic XPath | Heavy | Core locator strategy throughout project |

## Examples

- explicit/fluent wait: `src/main/java/prolaborate/utils/WaitUtils.java:42`
- JS readiness: `src/main/java/prolaborate/utils/WaitUtils.java:48`
- `Actions`: `src/main/java/prolaborate/utils/ActionUtils.java:13`
- `Select`: `src/test/java/org/test/prolaborate/stepDefinitions/common/CommonUiSteps.java:550`
- window handling: `src/test/java/org/test/prolaborate/stepDefinitions/common/CommonUiSteps.java:739`
- relative locators: `src/test/java/org/test/prolaborate/stepDefinitions/common/AccessPermissionsSteps.java:25`

---

## 5. Java Concepts Used

| Concept | Status | Evidence |
|---|---|---|
| OOP | Yes | Page objects, utilities, helper classes |
| Interfaces | Yes | `DatabaseService` |
| Abstract classes | Yes | `BasePage` |
| Inheritance | Yes | all page objects extend `BasePage`; all step defs extend `BaseSteps` |
| Polymorphism | Yes | DB implementations via `DatabaseService` |
| Encapsulation | Yes | page locators and helper methods kept inside classes |
| Collections | Heavy | `List`, `Set`, `Map`, `ArrayList`, `HashMap`, `HashSet`, `LinkedHashSet`, `EnumMap` |
| Streams | Yes | heavily used in newer page objects |
| Lambda expressions | Yes | widespread |
| Optional | Yes | `DriverManager`, `MFAQRUtil` |
| Enums | Yes | component enums |
| Generics | Yes | widespread |
| Exception handling | Heavy | try/catch is common |
| File handling | Yes | properties, JSON, PDFs, XLSX, downloads |
| Reflection | No usage found |
| Annotations | Heavy | Cucumber, Selenium `@FindBy`, overrides, suppressions |

---

## 6. Conditions & Programming Logic

This section is based on static regex scanning of Java sources. For control-flow counts, comments/strings can slightly inflate totals, so the file-level examples matter more than the raw count.

## Summary counts

| Construct | Approx. occurrences |
|---|---:|
| `if` | 330 |
| `else if` | 17 |
| `else` | 90 |
| `switch` | 27 |
| ternary `?:` | 19 |
| `for` / enhanced `for` | 381 total, with ~308 enhanced `for` matches |
| `while` | 10 |
| `break` | 47 |
| `continue` | 19 |
| `return` | 304 |
| recursion | No confirmed recursive implementation found |
| `do while` | No real `do {}` loops found |

## Representative usage examples

| Construct | Example |
|---|---|
| `if` | `src/main/java/prolaborate/utils/ClickUtils.java:18` |
| `else if` | `src/main/java/prolaborate/core/db/MsSqlDatabaseUtils.java:170` |
| `switch` | `src/main/java/prolaborate/core/driver/DriverFactory.java:25`, `src/test/java/org/test/prolaborate/stepDefinitions/surveyManager/SurveyManagerSteps.java:41` |
| ternary | `src/test/java/org/test/prolaborate/stepDefinitions/common/UserSteps.java:68` |
| enhanced `for` | `src/test/java/org/test/prolaborate/stepDefinitions/surveyManager/SurveyManagerSteps.java:31` |
| `while` | `src/main/java/prolaborate/utils/FileUtil.java:22` |
| `break` | `src/test/java/org/test/prolaborate/stepDefinitions/surveyManager/SurveyManagerSteps.java:48` |
| `continue` | `src/main/java/prolaborate/core/db/MySqlDatabaseUtils.java:112` |
| `return` | widespread in page and utility methods |

## What a new engineer should learn

- the codebase mixes imperative loops and stream-style collection processing
- much of the business logic is still inside step definitions rather than page objects
- defensive `try/catch -> return false` is a recurring pattern in page methods

---

## 7. Collections Usage

| Collection type | Status | Notes |
|---|---|---|
| `List` | Heavy | most common collection |
| `ArrayList` | Heavy | dominant concrete list |
| `LinkedList` | Not found |
| `Set` | Yes | used for uniqueness checks |
| `HashSet` | Yes | chart settings, user-group logic, MFA uniqueness |
| `TreeSet` | Not found |
| `Map` | Yes | config-like structures, DB restore maps |
| `HashMap` | Yes | common map implementation |
| `LinkedHashMap` | Not found |
| `TreeMap` | Not found |
| `Queue` | Not found |
| `Stack` | Not found |
| `LinkedHashSet` | Yes | used in DB restore flow |
| `EnumMap` | Yes | used in QR decode hints |

Examples:

- `src/main/java/prolaborate/core/context/ScenarioContext.java:7`
- `src/main/java/prolaborate/core/db/MsSqlDatabaseUtils.java:58`
- `src/main/java/prolaborate/utils/MFAQRUtil.java:108`

---

## 8. Advanced Java Features

| Feature | Status | Notes |
|---|---|---|
| Stream API | Yes | common in newer page objects |
| Collectors | Yes | `toList`, `toSet`, `toMap` |
| `Predicate` | No explicit typed predicate found |
| `Function` | No explicit typed function found |
| `Consumer` | No explicit typed consumer found |
| `Comparator` | Minimal/limited direct usage |
| Method references | Yes | `WebElement::isDisplayed`, `System.out::println` |
| Lambda expressions | Heavy | especially in waits and collection transforms |

Examples:

- stream/collectors: `src/main/java/prolaborate/pages/ManageSurveysPage.java:86`
- method reference: `src/main/java/prolaborate/utils/ClickUtils.java:33`
- lambda in wait: `src/main/java/prolaborate/utils/WaitUtils.java:47`

---

## 9. Test Framework Usage

| Area | Findings |
|---|---|
| TestNG annotations | Very limited direct use; runner extends `AbstractTestNGCucumberTests` but no visible `@Test`, `@DataProvider`, `@Parameters` customizations |
| Cucumber annotations | Heavy usage of `@When`, `@Then`, `@And`, plus `@Before` / `@After` hooks |
| Hooks | Browser lifecycle + DB timestamp + DB restore + special DB update tag |
| Tags | Widely used to group modules/features/scenarios |
| Data Providers | Not implemented |
| Parameterization | Done via Cucumber step parameters and `DataTable`, not TestNG |
| Scenario Context | Class exists, but no runtime usage found |
| Dependency Injection | PicoContainer dependency declared, but not visibly used |
| Parallel execution | ThreadLocal foundations exist, but runner does not enable parallel scenarios |

Key files:

- `src/test/java/org/test/prolaborate/hooks/Hooks.java:29`
- `src/test/java/org/test/prolaborate/runnerClass/TestRunner.java:6`

## Important runner observation

The current runner is hardcoded to:

- one feature file: `src/test/resources/featureFiles/surveyManager/ManageSurveys.feature`
- one tag: `@TC-SURV-N010`

Evidence: `src/test/java/org/test/prolaborate/runnerClass/TestRunner.java:7`

That is a local/debug runner, not a scalable suite runner.

---

## 10. Assertions

| Assertion type | Status | Notes |
|---|---|---|
| Hard assertions | Heavy | `assertTrue`, `assertFalse`, `assertEquals` dominate |
| Soft assertions | Present | Used in selected modules such as lifecycle roadmap, signup settings, card widgets, user group management |
| Custom assertions | No dedicated assertion utility layer found |

Examples:

- hard assert: `src/test/java/org/test/prolaborate/stepDefinitions/surveyManager/SurveyManagerSteps.java:25`
- soft assert: `src/test/java/org/test/prolaborate/stepDefinitions/signUpSettings/SignUpSettingsSteps.java:60`

---

## 11. Locators

## Locator strategy ranking

1. XPath - dominant by a large margin
2. CSS selectors - used, especially in newer survey pages
3. ID - limited
4. Name - rare
5. `data-test` - present but not consistently leveraged

## Best practices actually used

Good patterns:

- newer survey pages use `data-test`, semantic CSS, and component-root selectors
- methods such as `isElementDisplayed` encapsulate visibility checks
- page objects centralize locators for newer flows

Weak patterns:

- many step definitions still use direct inline XPath instead of page-object methods
- XPath locators are often very long and text-dependent
- dynamic XPath string concatenation is pervasive

Examples:

- CSS/data-test: `src/main/java/prolaborate/pages/ManageSurveysPage.java:16`
- XPath-heavy row targeting: `src/main/java/prolaborate/pages/ManageSurveysPage.java:145`
- `@FindBy`: `src/main/java/prolaborate/pages/components/TopNavigationBar.java:23`

---

## 12. Synchronization Strategy

## What the framework explicitly waits for

| Concern | Strategy | Evidence |
|---|---|---|
| Generic page load | `document.readyState == complete` | `src/main/java/prolaborate/utils/WaitUtils.java:50` |
| Body loader class | checks `body.class` does not contain `loader` | `src/main/java/prolaborate/utils/WaitUtils.java:55` |
| Overlay/spinner loaders | multi-XPath loader scan | `src/main/java/prolaborate/utils/WaitUtils.java:59` |
| DOM stabilization | compares DOM node counts across a short delay | `src/main/java/prolaborate/utils/WaitUtils.java:66` |
| Chart rendering | waits for Highcharts container and series path count stabilization | `src/main/java/prolaborate/utils/WaitUtils.java:136` |
| Repository page readiness | waits for header + repo link/table | `src/main/java/prolaborate/utils/WaitUtils.java:189` |

## What is not explicitly implemented

| Concern | Finding |
|---|---|
| Angular rendering | No Angular-specific wait hooks such as `getAllAngularTestabilities` |
| Ajax completion | No jQuery/fetch/XMLHttpRequest completion wait found |
| API completion | No API/network interception or explicit backend completion wait found |
| Frame/alert waits | Not needed in current codebase because frames/alerts are not used |

Conclusion:

The framework relies on DOM/loaders/readiness heuristics, not on framework-aware Angular or network-aware synchronization.

---

## 13. Reusable Components and Methods

This section focuses on reusable framework methods, not every step-definition step.

## Lifecycle and driver

| Method | Purpose | Class | Example usage |
|---|---|---|---|
| `initialize()` | create driver and open app URL | `BaseClass` | `Hooks.OpenBrowser` |
| `quit()` | close all drivers | `BaseClass` | `Hooks.closeBrowser` |
| `initDriver(browser)` | create browser-specific driver | `DriverFactory` | `BaseClass.initialize` |
| `launchIncognito(browser, url)` | launch separate incognito session | `DriverFactory` | reusable, not broadly referenced |
| `switchTo(type)` | switch active thread-local driver | `DriverFactory` / `DriverManager` | reusable |
| `getDriver()` | get active driver | `DriverManager` | used framework-wide |

## Synchronization and interaction

| Method | Purpose | Class | Example usage |
|---|---|---|---|
| `waitForAppReady()` | composite readiness wait | `WaitUtils` | `ManageSurveysPage.openSurvey` |
| `waitForCommonLoader()` | wait for standard overlays/spinners | `WaitUtils` | common step logic |
| `waitForChartFullyLoaded()` | wait for Highcharts render completion | `WaitUtils` | chart flows |
| `waitForClickable(locator)` | clickable wait | `WaitUtils` | `TopNavigationBar.clickHeaderLogo` |
| `waitUntilVisible(locator)` | visible wait | `WaitUtils` | most page read methods |
| `safeClick(element)` | retrying click with scroll | `WaitUtils` | reusable |
| `clickIfEnabled(el, name)` | click guard for disabled controls | `ClickUtils` | generic UI actions |
| `clickFirstVisible(locator, name)` | click first displayed match | `ClickUtils` | generic UI actions |
| `buildLocator(buttonName, action)` | constructs broad button/icon XPath | `ClickUtils` | common UI action steps |
| `mouseHover(element)` | move pointer | `ActionUtils` | hover-based validations |
| `doubleClick(element)` | double click | `ActionUtils` | advanced UI actions |
| `paste()` | Ctrl+V | `ActionUtils` | keyboard-driven flows |

## Data/config/file utilities

| Method | Purpose | Class | Example usage |
|---|---|---|---|
| `get(key)` | read merged properties | `ConfigReader` | driver/config everywhere |
| `isFileDownloaded(fileName, timeout)` | poll downloads folder | `FileUtil` | survey export validation |
| `xlsxHasSheet(file, sheet)` | verify Excel sheet exists | `FileUtil` | survey export validation |
| `xlsxContainsColumns(file, columns)` | verify Excel headers | `FileUtil` | survey export validation |
| `extractFeatureData(scenario)` | derive module/feature file names | `FeatureUtil` | hooks |
| `getActivationLink()` | fetch activation URL from Mailpit | `MailUtil` | signup flows |
| `readSecretFromJson(user)` | retrieve MFA secret | `MFAUtil` | MFA flows |
| `resolveMFASecret(driver)` | decode QR/manual MFA secret | `MFAQRUtil` | MFA setup flows |
| `getQuery(keyName)` | named SQL query lookup | `QueryReader` | DB utilities |
| `getColumnIndex(columnName)` | table header lookup | `TableUtil` | tabular validations |

## Page accessors

`PageObjectManager` and `BaseSteps` expose reusable entry points to:

- `loginPage`
- `accessPermissionPage`
- `artifactPropertiesPage`
- `topNavigationBar`
- `createDashboardPage`
- `repositoryPage`
- `myProfilePage`
- `surveyManagerPage`
- `mySurveysPage`
- `manageSurveysPage`
- `createSurveyPage`
- `surveyDetailPage`

Evidence:

- `src/test/java/org/test/prolaborate/base/PageObjectManager.java:28`
- `src/test/java/org/test/prolaborate/base/BaseSteps.java:30`

---

## 14. Coding Standards and Conventions

## Naming conventions

Observed conventions:

- classes: PascalCase
- methods: camelCase
- constants: mixed; some are `UPPER_CASE`, some are not
- packages: lowercase folder names

Inconsistencies:

- `selectAllLevels.java` class name starts lowercase
- `runnerClass` package naming is not ideal Java style
- method names like `OpenBrowser` break Java naming conventions

## Package conventions

- framework code under `prolaborate.*`
- test glue under `org.test.prolaborate.*`
- feature files grouped by functional module

## Page object conventions

Newer page objects:

- keep locators private
- expose readable action/query methods
- use `BasePage`

Older areas:

- logic leaks back into step definitions
- page-object abstraction is incomplete

## Feature file conventions

- module subfolders under `src/test/resources/featureFiles`
- tags appear at file top
- filenames map closely to business capability

## Step definition conventions

- one class per area/module
- extends `BaseSteps`
- assertions directly inside step definitions

## Utility conventions

- mostly static utility classes
- no logging abstraction
- exceptions often wrapped in `RuntimeException` or printed

---

## 15. External Integrations

| Integration | Status | Notes |
|---|---|---|
| REST APIs | Indirect/local | `MailUtil` calls Mailpit HTTP API |
| Database | Yes | MySQL and SQL Server restore/update logic |
| MailSlurp | Dependency only | no actual code usage found |
| Mailpit | Yes | actual mailbox integration |
| Jenkins | Not found |
| Git | Yes | repo is Git-backed |
| Docker | Not found |
| AWS | Only commented RDS host in config; no actual framework integration |
| Azure | No framework integration found; “Azure” strings appear in test data/SQL payloads |
| BrowserStack | Not found |
| Third-party chart libs | App under test uses Highcharts; automation waits target its DOM |

Important note:

The declared dependency and the real implementation diverge for email handling:

- declared: MailSlurp
- used in code: Mailpit + OkHttp

That is a maintenance risk.

---

## 16. Common Automation Patterns

1. **Lazy Page Object access**
   - Step defs call `loginPage()`, `manageSurveysPage()`, etc.
   - Pages are instantiated only when needed.

2. **Thread-local test state**
   - Driver, page manager, scenario, DB timestamp are isolated per thread.

3. **Hook-driven lifecycle**
   - `@Before` opens browser and captures DB timestamp.
   - `@After` restores DB and closes browser.

4. **DB baseline restoration**
   - Framework snapshots a DB timestamp, detects modified tables, and restores only touched tables.

5. **UI readiness heuristics**
   - loader invisibility + readyState + DOM stability.

6. **Hybrid page-object maturity**
   - newer modules encapsulate behavior in page objects
   - older modules still perform direct driver work inside steps

7. **Map-driven configuration helpers**
   - chart/report helpers accept `Map<String,String>` inputs for reusable configuration sequences

8. **Text-driven BDD validation**
   - many assertions validate visible strings, labels, table content, and status badges

---

## 17. Frequently Used Methods

Static call-frequency scan shows the following are the most operationally important methods in the framework:

| Method | Why it matters |
|---|---|
| `getDriver()` | foundation of all Selenium interactions |
| `findElement` / `findElements` | direct UI access remains very common |
| `waitForCommonLoader()` | central synchronization primitive across older flows |
| `waitForAppReady()` | central synchronization primitive in newer flows |
| `waitUntilVisible()` | common read/visibility gate |
| `waitForClickable()` | common click gate |
| `click()` | UI action backbone |
| `assertTrue` / `assertEquals` | assertion backbone |
| `sleep()` | used heavily; also a code smell |
| `getText()` / `getAttribute()` | validation backbone |

Interpretation:

- the framework is still driver-centric rather than strongly domain-centric
- waiting is critical to framework stability
- `sleep()` is overused and should be reduced

---

## 18. Knowledge Checklist for a New Automation QA Engineer

Before writing a first script, the engineer should understand:

- Maven build layout and how to run a specific Cucumber/TestNG runner
- `config.properties` and `testdata.properties`
- the `Hooks -> BaseClass -> DriverFactory -> DriverManager` lifecycle
- thread-local behavior and why `getDriver()` must be used consistently
- page object usage through `BaseSteps` and `PageObjectManager`
- `WaitUtils` and when to prefer `waitForAppReady`, `waitForCommonLoader`, `waitForClickable`
- the difference between newer clean page objects and older step-definition-heavy modules
- how feature tags are organized and filtered
- how Extent reports are produced
- how DB restore works and why test data mutations are expected to be reversible
- how `MailUtil`, `MFAUtil`, and `MFAQRUtil` support signup/MFA scenarios
- how download validation works through `FileUtil`
- how survey module pages are structured:
  - `SurveyManagerPage`
  - `ManageSurveysPage`
  - `CreateSurveyPage`
  - `SurveyDetailPage`
- the project’s locator style, especially dynamic XPath usage
- when to extract a step into a page method versus leaving assertion logic in a step

### First-script readiness checklist

- [ ] Can explain how browser startup happens
- [ ] Can explain why ThreadLocal is used
- [ ] Can add a locator to a page object instead of a step definition
- [ ] Can use `WaitUtils` instead of `Thread.sleep`
- [ ] Can add/update a feature tag and runner target
- [ ] Can trace a scenario from feature file -> step definition -> page method
- [ ] Can validate a downloaded file using `FileUtil`
- [ ] Can avoid breaking DB restore assumptions
- [ ] Can distinguish config data from runtime test data
- [ ] Can follow the survey module as the cleanest current example

---

## 19. Improvement Opportunities

## High-value refactors

1. **Move direct driver logic out of step definitions**
   - many older step classes still contain raw locators and UI logic
   - this is the largest maintainability issue

2. **Replace `System.out.println` with real logging**
   - SLF4J is already declared
   - current console logging is inconsistent and not structured

3. **Reduce `sleep()` usage**
   - static frequency scan shows it is heavily used
   - convert fixed delays into condition-based waits

4. **Implement a real screenshot service**
   - config flags exist
   - screenshot dependency exists
   - implementation is missing

5. **Use `WebDriverManager` or document driver provisioning**
   - dependency is declared, but creation relies on local driver availability

6. **Use config values consistently**
   - `implicitWait`, `explicitWait`, `pageLoadTimeout`, screenshot flags, report metadata are not centrally enforced in code

7. **Create a suite-grade runner strategy**
   - current `TestRunner` is hardcoded to one feature and one tag

8. **Resolve email integration drift**
   - either remove MailSlurp dependency or adopt it properly

9. **Retire unused `ScenarioContext`**
   - class exists but is unused
   - either wire it into scenarios or remove it

10. **Introduce page-component abstractions for common widgets**
   - dropdowns, calendars, tables, paginators are repeatedly reimplemented in steps

## Code smells

- mixed abstraction levels across modules
- inline XPath in step definitions
- duplicated date-picker handling using `Select`
- repetitive `isElementDisplayed` private helpers across page classes
- broad `catch (Exception)` and `return false`
- inconsistent naming (`OpenBrowser`, `selectAllLevels`, `runnerClass`)
- transitive dependency usage (`OkHttp`) without explicit declaration in `pom.xml`

## Best onboarding area

For a new engineer, the survey module is the best place to learn the intended direction of the framework because it is cleaner than many legacy step-definition-heavy areas.

Relevant files:

- `src/test/resources/featureFiles/surveyManager/ManageSurveys.feature`
- `src/test/java/org/test/prolaborate/stepDefinitions/surveyManager/SurveyManagerSteps.java`
- `src/main/java/prolaborate/pages/ManageSurveysPage.java`
- `src/main/java/prolaborate/pages/SurveyManagerPage.java`
- `src/main/java/prolaborate/pages/CreateSurveyPage.java`
- `src/main/java/prolaborate/pages/SurveyDetailPage.java`

---

## Appendix A - Survey Module Walkthrough

The supplied feature file is implemented using a relatively clean chain:

1. feature file defines business behavior and tags
2. `SurveyManagerSteps` maps steps to assertions/actions
3. page objects perform UI work
4. shared waits stabilize Angular-like UI transitions

Examples:

- feature target: `src/test/resources/featureFiles/surveyManager/ManageSurveys.feature`
- step definitions: `src/test/java/org/test/prolaborate/stepDefinitions/surveyManager/SurveyManagerSteps.java:21`
- manage surveys page object: `src/main/java/prolaborate/pages/ManageSurveysPage.java:14`

This is the clearest module for onboarding.

---

## Appendix B - Files a New Engineer Should Read First

1. `pom.xml`
2. `src/test/resources/config.properties`
3. `src/test/java/org/test/prolaborate/hooks/Hooks.java`
4. `src/main/java/prolaborate/base/BaseClass.java`
5. `src/main/java/prolaborate/core/driver/DriverFactory.java`
6. `src/main/java/prolaborate/core/driver/DriverManager.java`
7. `src/test/java/org/test/prolaborate/base/BaseSteps.java`
8. `src/test/java/org/test/prolaborate/base/PageObjectManager.java`
9. `src/main/java/prolaborate/utils/WaitUtils.java`
10. `src/main/java/prolaborate/utils/ClickUtils.java`
11. `src/test/resources/featureFiles/surveyManager/ManageSurveys.feature`
12. `src/test/java/org/test/prolaborate/stepDefinitions/surveyManager/SurveyManagerSteps.java`
13. `src/main/java/prolaborate/pages/ManageSurveysPage.java`

