# Prolaborate Automation — Project Index

> Inventory of the Selenium + Cucumber (TestNG) automation framework, generated from source.
> **Reuse-first rule:** before creating any new Page Object, step, helper, util, or enum, search this index for an existing one that already covers the need.
> This file records **what currently exists in the source**. It is an inventory, not a rulebook.

**Stack (from `pom.xml`)**
| Library | Version | Used for |
|---|---|---|
| `selenium-java` | 4.50.0 | WebDriver |
| `cucumber-java` / `-core` / `-testng` / `-picocontainer` | 7.18.0 | Gherkin glue + TestNG integration |
| `testng` | 7.7.1 | Runner |
| `extentreports` + `extentreports-cucumber7-adapter` | 5.1.1 / 1.14.0 | Reporting |
| `mysql-connector-j` | 9.4.0 | MySQL JDBC (DB restore) |
| `mssql-jdbc` | 12.6.1.jre11 | SQL Server JDBC (DB restore) |
| `pdfbox` | 2.0.26 | `FileUtil.validatePdf` |
| `poi-ooxml` (Apache POI) | 5.4.1 | `FileUtil` XLSX reads |
| `zxing` core + javase | 3.5.4 | `MFAQRUtil` QR decode |
| `aerogear-otp-java` | 1.0.0 | `MFASteps` TOTP generation (`org.jboss.aerogear.security.otp.Totp`) |
| `json` (org.json) | 20231013 | `MailUtil`, `MFAUtil`, `QueryReader` |
| `webdrivermanager` | 6.2.0 | Declared; current driver factory uses Selenium driver support |
| `lombok` | 1.18.24 | `@Getter` on `RadioButton` |
| `mailslurp-client-java` | 17.0.0 | declared; **also the transitive source of OkHttp** |
| `commons-validator`, `commons-email`, `ashot`, `snakeyaml`, `commons-configuration2`, `jcommander`, `slf4j-simple`, `log4j-to-slf4j` | — | declared in `pom.xml` |

> ⚠ **OkHttp** (`okhttp3.*`) is imported by `prolaborate.utils.MailUtil` but is **not declared** in `pom.xml`; it resolves transitively through `mailslurp-client-java`. Removing mailslurp breaks `MailUtil`.
> Not referenced anywhere in `src/`: `ashot`, `commons-email`, `snakeyaml`, `commons-configuration2`, `webdrivermanager`, `mailslurp` (API usage).
> `commons-validator` **is** used: `org.apache.commons.validator.GenericValidator` is imported by `LifeCycleRoadMapSteps` and `RoadMapChartSettingsSteps`.

**Source layout**
- Framework (main): `src/main/java/prolaborate/...` — pages, components, utils, base, core (driver/db/context).
- Tests (glue): `src/test/java/org/test/prolaborate/...` — stepDefinitions, helpers, hooks, base, runnerClass.
- Features: `src/test/resources/featureFiles/...` (plus one template feature at `src/test/resources/templates/FilterTemplates.feature`).

**Package conventions**
- Page Objects / components / utils / core → `prolaborate.*`
- Step defs / helpers / base / hooks → `org.test.prolaborate.*`
- All step-definition classes extend `org.test.prolaborate.base.BaseSteps` (gives them lazy `PageObjectManager` page accessors).
- All page classes extend `prolaborate.pages.BasePage`.

**Scale:** Counts below are generated inventory snapshots; refresh them from source before relying on them.

---

## 1. Base & Runner Classes

### BaseClass — `prolaborate.base.BaseClass`
`src/main/java/prolaborate/base/BaseClass.java` — Session lifecycle facade over `DriverFactory` / `DriverManager`.
- `static void initialize()`
- `static void quit()`
- `static String getTitle()`
- `static String getUrl()`

### BaseSteps — `org.test.prolaborate.base.BaseSteps`
`src/test/java/org/test/prolaborate/base/BaseSteps.java` — Base for **all** step-definition classes; holds a ThreadLocal `PageObjectManager`.
- `void initPage()`
- `void clearPages()`
- **16** protected page accessors: `loginPage()`, `accessPermissionPage()`, `topNavigationBar()`, `createDashboardPage()`, `repositoryPage()`, `myProfilePage()`, `artifactPropertiesPage()`, `surveyManagerPage()`, `mySurveysPage()`, `manageSurveysPage()`, `createSurveyPage()`, `surveyDetailPage()`, `surveyResponsesPage()`, `surveyRespondPage()`, `surveyTemplatesPage()`, `reviewPage()`

### PageObjectManager — `org.test.prolaborate.base.PageObjectManager`
`src/test/java/org/test/prolaborate/base/PageObjectManager.java` — `final`; lazy-instantiating registry of page objects, constructed with a `WebDriver`.
- `PageObjectManager(WebDriver driver)`
- Same **16** accessors as `BaseSteps`, in this declaration order: `loginPage()`, `accessPermissionPage()`, `artifactPropertiesPage()`, `topNavigationBar()`, `createDashboardPage()`, `repositoryPage()`, `myProfilePage()`, `surveyManagerPage()`, `mySurveysPage()`, `manageSurveysPage()`, `createSurveyPage()`, `surveyDetailPage()`, `surveyResponsesPage()`, `surveyRespondPage()`, `surveyTemplatesPage()`, `reviewPage()`

### Hooks — `org.test.prolaborate.hooks.Hooks`
`src/test/java/org/test/prolaborate/hooks/Hooks.java` — `extends BaseSteps`. ThreadLocal `Scenario` + DB timestamp; DB restore via `DatabaseFactory`.
- `static Scenario getScenario()`
- `@Before void OpenBrowser(Scenario scenario)`
- `@After(order = 2) void dbRestoring()`
- `@After(value = "@EA_DB_Update", order = 1) void eaDataBaseUpdate()` — issues seven `DatabaseService.updateObjectProperty(...)` calls (object `14036` → `demo`; `13775` → `demo`; `12159` → `demo`, `adHoc`, `script`, `integer`, `Date`)
- `@After(order = 0) void closeBrowser()`

### TestRunner — `org.test.prolaborate.runnerClass.TestRunner`
`src/test/java/org/test/prolaborate/runnerClass/TestRunner.java` — `extends AbstractTestNGCucumberTests`.

Current `@CucumberOptions` **as checked in** — note it is narrowed to a single feature file and a single tag:
```java
features = "src/test/resources/featureFiles/reviews/create/FillReview.feature"
glue     = {"org.test.prolaborate.stepDefinitions", "org.test.prolaborate.hooks"}
plugin   = {"pretty", "com.aventstack.extentreports.cucumber.adapter.ExtentCucumberAdapter:"}
dryRun   = false
tags     = "@TC13"
```
> To run anything else, widen `features` (e.g. to `src/test/resources/featureFiles`) and change `tags`. Newly generated feature files will **not** execute under the configuration above.

---

## 2. Core

### DriverManager — `prolaborate.core.driver.DriverManager`
`src/main/java/prolaborate/core/driver/DriverManager.java` — `final`; ThreadLocal driver session (primary / incognito / active).
- `static void setPrimaryDriver(WebDriver driver)`
- `static void setIncognitoDriver(WebDriver driver)`
- `static WebDriver getDriver()`
- `static void switchTo(String type)`
- `static void quitAllDrivers()`

### DriverFactory — `prolaborate.core.driver.DriverFactory`
`src/main/java/prolaborate/core/driver/DriverFactory.java` — Builds/configures Chrome/Firefox/Edge drivers; registers them with `DriverManager`. Uses `org.jspecify.annotations.NonNull`.
- `static void initDriver(@NonNull String browser)`
- `static void launchIncognito(@NonNull String browser, String url)`
- `static void switchTo(String type)`
- `static void quitAll()`

### ScenarioContext — `prolaborate.core.context.ScenarioContext`
`src/main/java/prolaborate/core/context/ScenarioContext.java` — Generic per-scenario key/value store (`Map<String,Object>`).
- `<T> void put(String key, T value)`
- `<T> T get(String key, Class<T> type)`
- `boolean contains(String key)`
- `void clear()`

### DatabaseService (interface) — `prolaborate.core.db.DatabaseService`
`src/main/java/prolaborate/core/db/DatabaseService.java` — Strategy interface for smart DB restore; implemented by both DB utils. All methods `throws Exception`.
- `String getCurrentDbTimestamp()`
- `List<String> getModifiedTables(String startTime)`
- `void smartRestore(List<String> modifiedTables)`
- `void updateObjectProperty(String objectId, String propertyName, String value)` — generic EA object-property writer; the reusable hook for any `@EA_DB_Update` data seeding

### DatabaseFactory — `prolaborate.core.db.DatabaseFactory`
`src/main/java/prolaborate/core/db/DatabaseFactory.java` — Factory returning a cached singleton `DatabaseService` (MSSQL vs MySQL) per `db.type` config.
- `static synchronized DatabaseService getDatabaseService()`

### MySqlDatabaseUtils — `prolaborate.core.db.MySqlDatabaseUtils`
`src/main/java/prolaborate/core/db/MySqlDatabaseUtils.java` — `implements DatabaseService`. JDBC MySQL. Restore inserts are parsed from **`src/test/resources/my_prolaborate.sql`** (field `sqlPath`). Implements all four `DatabaseService` methods; no extra public API.

### MsSqlDatabaseUtils — `prolaborate.core.db.MsSqlDatabaseUtils`
`src/main/java/prolaborate/core/db/MsSqlDatabaseUtils.java` — `implements DatabaseService`. JDBC SQL Server. Restore inserts are parsed from **`src/test/resources/ms_prolaborate.sql`** (field `sqlPath`), cached, skipping `IGNORED_TABLES`.
- Adds beyond the interface: `synchronized Map<String, List<String>> getOrLoadTableInserts() throws Exception`

> **Other SQL dumps present in `src/test/resources/`:** `my_ea_db.sql`, `ms_ea_db.sql`, `ms_prolaborateSurvey.sql`, `my_prolaborate_with serverAD.sql`.
> **DB config keys:** `db.type`, `db.host`, `db.port`, `db.username`, `db.password`, `db.database`, `db.ea_database`, `db.restore.enabled`.

---

## 3. Utilities — `prolaborate.utils.*`

| Class | File | Public API |
|---|---|---|
| `ConfigReader` | `utils/ConfigReader.java` | `static String get(String)`, `static int getInt(String)`, `static boolean getBoolean(String)` — loads `config.properties` + `testdata.properties` |
| `FeatureUtil` | `utils/FeatureUtil.java` | `static void extractFeatureData(Scenario)`; public static fields `moduleName`, `featureName`, `featureFile` |
| `GherkinFormatter` | `utils/GherkinFormatter.java` | Gherkin formatting utility; inspect source for current public API |
| `MailUtil` | `utils/MailUtil.java` | `static String getActivationLink()`, `static String getInviteLink()`, `static void deleteAllMails()`; recipient-scoped (Mailpit `/search`): `static int getMailCountFor(String)`, `static boolean waitForMailFor(String, int)`, `static String getLatestMailSubjectFor(String)`, `static String getLatestMailBodyFor(String)` — Mailpit REST at `http://localhost:8025/api/v1` via OkHttp |
| `MFAUtil` | `utils/MFAUtil.java` | `static void saveSecretToJson(String user, String secret)`, `static String readSecretFromJson(String user)` |
| `QueryReader` | `utils/QueryReader.java` | `static String getQuery(String keyName)` — from `queryFilePath` JSON (`src/test/resources/queries.json`) |
| `FileUtil` | `utils/FileUtil.java` | `static boolean isFileDownloaded(String, int)`, `static boolean deleteDownloadedFile(String)`, `static long millisUntilDownloaded(String, int)`, `static void validatePdf(String) throws IOException` (PDFBox); XLSX via **Apache POI** (`org.apache.poi.ss.usermodel.*`): `static List<String> readXlsxStrings(String) throws IOException`, `static boolean xlsxContainsColumns(String, List<String>) throws IOException`, `static boolean xlsxHasSheet(String, String) throws IOException` |
| `TableUtil` | `utils/TableUtil.java` | `static int getColumnIndex(String columnName)`, `static List<String> getColumnValues(String tableName, int columnNo)`, `static String getTableColumnValue(String rowIdentifier, String columnName)` |
| `MFAQRUtil` | `utils/MFAQRUtil.java` | `static String resolveMFASecretStrict(WebDriver) throws Exception`, `static String resolveMFASecret(WebDriver)` — ZXing QR decode |
| `ActionUtils` | `utils/ActionUtils.java` | `static void mouseHover(WebElement)`, `doubleClick(WebElement)`, `leftClick(WebElement)`, `enter()`, `paste()`, **`scroll(By)`**, **`scroll(WebElement)`**, `mouseHoverUsingJS(WebElement)` |
| `ClickUtils` | `utils/ClickUtils.java` | `static void clickIfEnabled(WebElement, String)`, `static void clickFirstVisible(By, String)`, `static boolean isDisabled(WebElement)`, `static void scrollToCenter(WebElement)`, `static By buildLocator(String buttonName, String action)` |
| `WaitUtils` | `utils/WaitUtils.java` | `static void sleep(int ms)`, **`static @Nullable String sleep()`** (delegates to `sleep(1300)`), `waitForAppReady()`, `waitForCommonLoader()`, `waitForChartFullyLoaded()`, `waitForLoaderToDisappear(By)`, `waitForInvisibility(By)`, `waitForRepositoryPage()`, **`WebElement waitForClickable(By)`**, **`WebElement waitForClickable(WebElement)`**, `WebElement waitUntilVisible(By)`, **`boolean isDisplayed(By)`**, `waitUntil(BooleanSupplier)`, `safeClick(WebElement)` |

---

## 4. Page Objects — `prolaborate.pages.*`

All extend `BasePage` and take a `WebDriver` in the constructor. Access them via `PageObjectManager` / `BaseSteps` accessors — do not `new` them in steps.
**The lists below are the complete set of public methods in each class.**

### BasePage — `prolaborate.pages.BasePage`
`src/main/java/prolaborate/pages/BasePage.java` — `abstract`. Contains **only**:
- `protected WebDriver driver`
- `public BasePage(WebDriver driver)` — stores the driver and calls `PageFactory.initElements(driver, this)`

> There are **no** shared helper methods on `BasePage` (no `isElementDisplayed`, no locator plumbing). Each page implements its own element access.

### LoginPage — `prolaborate.pages.LoginPage`
- `void login(String user, String pass)`

### RepositoryPage — `prolaborate.pages.RepositoryPage`
- `void openRepository(String repoName)`
- `List<String> getRepositoryUserEmailsFromTable()`

### MyProfilePage — `prolaborate.pages.MyProfilePage`
- `List<String> getAssociatedRepositoryNames()`
- `List<String> getAssociatedGroupsForRepository(String repositoryName)`

### AccessPermissionPage — `prolaborate.pages.AccessPermissionPage`
- `void openUserOrGroupSelectorDropdown()`
- `void openPermissionSelectorDropdown()`

### ArtifactPropertiesPage — `prolaborate.pages.ArtifactPropertiesPage`
- `void clickProperties()`
- `boolean isReadAccessGranted(String elementName)`
- `boolean isWriteAccessGranted()`
- `boolean isCollaborateAccessGranted()`

### CreateDashboardPage — `prolaborate.pages.CreateDashboardPage`
- `void clickWidgetPlusIcon(String widget)`
- `void chooseChartType(String chart)`
- `void closeChooseReportWindow()`

### SurveyManagerPage — `prolaborate.pages.SurveyManagerPage`
Survey sidebar + permission gate. **5 methods.**
- `void navigateToManageSurveys()`
- `void navigateToMySurveys()`
- `void navigateToTemplates()`
- `boolean isSidebarItemVisible(String name)`
- `boolean isPermissionDeniedDisplayed()`

### MySurveysPage — `prolaborate.pages.MySurveysPage`
Assigned-survey list: search / filter / sort / paginate / row actions. **9 methods.**
- `boolean isSurveyListed(String name)`
- `void search(String text)`
- `void filterByStatus(String status)`
- `boolean isColumnSortable(String columnName)` — performs the both-directions sort check itself
- `List<String> getColumnValues(String columnName)`
- `void goToPage(int page)`
- `int getRowCount()`
- `boolean isActionEnabled(String action, String surveyName)`
- `String getActionTooltip(String action, String surveyName)`

### ManageSurveysPage — `prolaborate.pages.ManageSurveysPage`
Manage Surveys table + template cards + pagination + bulk seeding. **18 methods.**
- `boolean areTemplateCardsDisplayed()`
- `List<String> getTableColumnHeaders()`
- `void filterByStatus(String status)`
- `void filterByStatuses(List<String> statuses)`
- `List<String> getListedSurveyStatuses()`
- `boolean isSurveyListed(String name)`
- `boolean hasSortOrFilterControl(String columnName)`
- `void search(String text)`
- `List<String> getListedSurveyNames()`
- `boolean isColumnSortable(String columnName)` — performs the both-directions sort check itself
- `List<String> getColumnValues(String columnName)`
- `void goToPage(int page)` — currently not reached by any step
- `int getPageCount()`
- `String getPaginationSummary()`
- `void setPageSize(int size)`
- `void createDraftSurvey(String name)` — used for bulk pagination seeding
- `void createPublishedSurvey(String name)` — bulk seeding of Published surveys
- `boolean isDeleteSurveyConfirmationDisplayed(String expectedMessage)`

### CreateSurveyPage — `prolaborate.pages.CreateSurveyPage`
Multi-step survey wizard (Step 1 details → Step 2 questions → Step 3 invite → Step 4 preview/summary), element-attribute modal and participant picker. **52 methods.**

*Page / description / invite*
- `boolean isPageDisplayed()`
- `void enterDescription(String description)`
- `void enterInviteMessage(String message)`
- `void searchInviteUser(String text)`
- `void clickAddForUser(String name)`

*Questions — authoring and ordering*
- `int getQuestionCount()`
- `void addQuestion(int questionNum, String type, String text)`
- `void updateQuestion(int questionNum, String text)`
- `void addChoiceQuestion(int questionNum, String type, String text, List<String> options)`
- `void dragQuestionAbove(String source, String target)`
- `List<String> getQuestionOrder()`
- `boolean isAddQuestionEnabled()`
- `boolean isQuestionEditable(int index)`
- `List<String> getQuestionTypeOptions()`

*Questions — structural edit rules and options*
- `boolean isTypeSelectorVisible(int questionNum)`
- `boolean areOptionsEditable(int questionNum)`
- `boolean isRequiredToggleEditable(int questionNum)`
- `void setQuestionRequired(int questionNum, boolean required)`
- `void addOption(int questionNum, String value)`
- `void removeOption(int questionNum, String value)`
- `List<String> getOptions(int questionNum)`
- `boolean isDesignPreviewInputInteractive(String questionText)`

*Participants*
- `void addParticipantGroup(String group)`
- `List<String> getParticipantNames()`
- `List<String> getPickerNames()`
- `List<String> getPickerSectionNames()`
- `boolean isPickerEmptyStateShown()`
- `String getParticipantType(String name)`

*Validation, locked controls, template selector, edit mode*
- `String getDateValidationError(String field)`
- `boolean isWizardControlDisabled(String control)`
- `String getWizardControlTooltip(String control)`
- `String getControlPlaceholder(String control)`
- `String getTemplateGroupFor(String templateName)`
- `boolean isEditModeFor(String surveyName)`
- `Map<String, String> getStep1Values()`

*Step 4 preview & summary*
- `boolean isPreviewReadOnly()`
- `String getPreviewBadgeText()`
- `boolean isPreviewHeaderOverflowing()`
- `Map<String, String> getSummaryValues()`

*Element selection & attribute modal (Gather Input)*
- `void openAttributeModal()`
- `boolean isAttributeTypeListed(String type)`
- `void searchElements(String nameOrAlias)`
- `void filterElements(String type, String stereotype)`
- `List<String> getElementResults()`
- `String getElementSearchText()`
- `List<String> getSelectedElementBadges()`
- `List<String> getAttributeNamesForElement(String elementName)`
- `boolean isAttributeListed(String attributeName)`
- `String getAttributeTypeBadge(String attributeName)`
- `Map<String, List<String>> getAttributeSummaryByType()`
- `boolean isAttributeModalHealthy()`
- `void selectAttributesForElement(String elementName, List<String> attributes)`

> `isEditModeFor`, `searchElements` and `getSummaryValues` are currently **not reached by any step** (their steps were removed from `SurveyWizardSteps`). Reuse them before writing new ones.
> `isWizardControlDisabled` / `getWizardControlTooltip` / `getControlPlaceholder` are keyed by a control display name (e.g. `Template selector`, `Email notifications`, `Add Question`, `Gather Input`, `Question type selector`, `Delete question`) — check the `switch` in `CreateSurveyPage` for the accepted set before adding a new one.

### SurveyDetailPage — `prolaborate.pages.SurveyDetailPage`
Survey Detail **Overview** tab: tabs, info cards, participant table. **9 methods.**
(Responses-tab reads live in `SurveyResponsesPage`.)
- `boolean isTabDisplayed(String tab)`
- `List<String> getOverviewCardTitles()`
- `Map<String, String> getOverviewCardValues()`
- `boolean isResponsesTabAvailable()`
- `List<String> getParticipantColumnHeaders()`
- `boolean isParticipantColumnSortable(String columnName)`
- `void sortParticipantsBy(String columnName)`
- `List<String> getParticipantColumnValues(String columnName)`
- `String getParticipantDisplayName(String rowIdentifier)`

### SurveyResponsesPage — `prolaborate.pages.SurveyResponsesPage`
Survey Detail → **Responses tab**. Split from `SurveyDetailPage` deliberately: Overview and Responses are two screens behind one route. **13 methods.**
- `String getCurrentValue(String sourceElement, String attribute)`
- `String getCurrentValue(String questionText)` — overload, addressed by question instead of source/attribute
- `boolean hasCurrentValueColumn(String questionText)` — currently not reached by any step
- `String verifyNoResponsesYetForAllQuestions()` — returns the offending question, or null/empty when every question shows the no-responses state
- `void verifyDeletedUserIsShownAsArchivedUser(String expectedAnswer)`
- `boolean isApplyToModelAvailable(String sourceElement, String attribute)`
- `String getApplyUnavailableMessage(String sourceElement, String attribute)`
- `void openParticipantResponses(String participant)`
- `boolean isParticipantResponseReadOnly()`
- `boolean hasResponseFor(String participant)`
- `String getExportTooltip()`
- `boolean isExportKeyboardFocusable()`
- `Map<String, String> getUserAnswers()`

> `isApplyToModelAvailable`, `getApplyUnavailableMessage`, `openParticipantResponses`, `isParticipantResponseReadOnly` and `hasResponseFor` are currently **not reached by any step** — their steps were removed from `SurveyResponsesSteps`. Reuse them before writing new ones.

> Addressing uses `.response-card` / `.response-card-header` (`"Source: <element>"`), confirmed against the Apply-to-Model code in `SurveyWizardSteps`. Current Value / Apply-button / participant-response selectors remain **PROVISIONAL** — there is still no `.ai/dom` snapshot of the Responses tab.

### SurveyRespondPage — `prolaborate.pages.SurveyRespondPage`
Participant Respond screen. **5 methods.**
- `String getHeaderBadgeText()`
- `String getProgressText()`
- `String getAnswer(String question)`
- `String getReadOnlyAnswer(String questionText)`
- `void enterAnswer(String questionText, String value)`

> Normal answering stays on the `User answers the survey:` step in `SurveyManagerSteps`; `enterAnswer` exists because Cucumber trims DataTable cells (whitespace-only case).

### SurveyTemplatesPage — `prolaborate.pages.SurveyTemplatesPage`
Templates screen (System + Custom sections, preview modal). **14 methods.**
- `boolean isSystemSectionDisplayed()`
- `boolean isCustomSectionDisplayed()`
- `List<String> getSystemTemplateNames()`
- `List<String> getCustomTemplateNames()`
- `boolean isTemplateListed(String name)`
- `void openTemplatePreview(String name)`
- `boolean isDeleteAvailableForTemplate(String name)`
- `void deleteTemplate(String name)`
- `int countCustomTemplate(String name)`
- `boolean isPreviewDisplayed()`
- `String getPreviewHeaderText()`
- `String getPreviewMetadataAriaLabel()`
- `int getPreviewQuestionCount()`
- `List<String> getPreviewQuestionRows()`

### ReviewPage — `prolaborate.pages.ReviewPage`
`src/main/java/prolaborate/pages/ReviewPage.java` — Reviews: review list actions, review details, contributors (picker, roles, Moderator), review items. **23 methods.** Backs `ReviewsSteps`.

*Review list / details*
- `void openReviewActions(String reviewName)`
- `void clickReview(String reviewName)`
- `String getReviewState(String reviewName)`
- `void enterDescription(String description)`

*Contributors — picker*
- `void searchContributor(String text)`
- `void clickAddForContributor(String contributorName)`
- `void addContributorGroup(String group)` — switches to the User Groups tab and adds a group as a Contributor
- `List<String> getPickerNames()` — names currently available in the contributor picker

*Contributors — selected list, role, Moderator*
- `void selectContributor(String contributorName)`
- `void removeContributor(String contributorName)`
- `boolean isContributorRemovable(String contributorName)`
- `void selectContributorRole(String contributorName, String role)`
- `String getContributorRole(String contributorName)`
- `void markContributorAsModerator(String contributorName)`
- `boolean isContributorModeratorChecked(String contributorName)`
- `boolean isContributorModeratorEditable(String contributorName)`
- `boolean isModeratorTooltipDisplayed(String contributorName)`
- `boolean isRemoveIconTooltipDisplayed(String contributorName)`
- `List<String> getContributorNames()` — names from the selected-contributor list

*Review items / creation summary*
- `void removeItem(String itemName)`
- `List<String> getReviewItemNames()`
- `List<String> getReviewContributorNames()`
- `void verifyReviewCreatedSuccessfully(String expectedItems, String expectedContributors)`

---

## 5. Components (enums & widgets) — `prolaborate.pages.components.*`

### TopNavigationBar — `prolaborate.pages.components.TopNavigationBar` (extends `BasePage`)
- `void clickHeaderLogo()`, `void clickHomeButton()`, `void clickProfileIcon()`, `void clickTopNavigationBarBackButton()`
- `void openTopMenu(String ariaLabel)`, `void clickTopMenuItem(String ariaLabel)`, `boolean isTopMenuVisible(String menuName)`
- In-app notifications (header bell): `void openNotificationPanel()`, `List<String> getNotificationTexts()`, `boolean hasNotificationContaining(String text)`, `boolean isNotificationPanelDisplayed()`

### Dropdown (enum) — `prolaborate.pages.components.Dropdown`
`String getUiValue()`. Backs the `{dropdown}` `@ParameterType` in `CommonUiSteps`. **26 constants** (constant → UI value):
`SYMBOL`, `PREFIX_SUFFIX`, `DEFAULT_DASHBOARD`, `USER_GROUPS` (`"User Groups *"`), `SELECT_PROFILE`, `LEGEND_POSITION`, `FONT_FAMILY`, `DISPLAY_DATE_FORMAT`, `POSITION`, `SHARE_LINK_TYPE`, `DASHBOARD_FILTER`, `WIDGET_FILTER`, `CHART_SETTINGS`, `SHARE`, `CHANGE_STATUS`, `MFA`, `STEREOTYPE` (`"Stereotype*"`), `PROPERTY`, `CONDITION`, `VALUE`, `TEMPLATE` (`"Template (recommended)"`), `EA_DATE_FORMAT`, `SELECT_USER_GROUPS`, `USER_GROUP_MEMBERSHIP`, **`NUMBER_OF_ROWS_TO_SHOW_BY_DEFAULT`** (`"Number of rows to show by default"`), `CO_AUTHORS`.

### Toggle (enum) — `prolaborate.pages.components.Toggle`
`String getId()`, `static Toggle fromDisplayName(String)`. Backs `User (enable|disable) the "<name>" toggle`.
Chart: `CHART_LEGEND`, `CHART_INFO_ON_HOVER`, `CHART_LEGEND_ELLIPSIS`, `CHART_CLICK_THROUGH_CAPABILITY`, `CHART_TIMELINE`, `CHART_SEPARATORS`, `CHART_EDIT_AUTO_GENERATED_QUERY`, `CHART_LEGEND_FILTER`, `EXPAND_PARENT`.
Users/MFA: `MANDATE_MFA_FOR_ALL_USERS`, `MFA_ENFORCED`, `MAKE_SUPER_ADMIN`, `USER_STATUS`, `GROUP_STATUS`.
Naming/designer: `FULLY_QUALIFIED_NAME`, `FULLY_QUALIFIED_NAME_LEVEL_1`, `CONNECTOR_STEREOTYPE_FULLY_QUALIFIED_NAME`, `USE_DEFAULT_COLOR_FROM_COLOR_PALETTE_CONFIGURATION`, `MDG_BUTTON`, `CHART_DESIGNER_SUBREPORT`, `ADD_MDG_ACTIVE`, `REQUIRE_STATUS`, `DASHBOARD_STATUS`, `EDIT_DESIGNER_FROM_REFERENCE`, `TECHNOLOGY_PROPERTIES_GROUP`, `CHOOSE_CUSTOM_COLORS`, `OCA`, `APPLY_RECURSIVELY`.
Survey: `SURVEY_EMAIL_NOTIFICATIONS` (`"Email Notifications"`), and the five Notification-Settings event switches `SURVEY_NOTIFY_INVITED` (`"Invited"`), `SURVEY_NOTIFY_SCOPE_MODIFIED` (`"Scope Modified"`), `SURVEY_NOTIFY_COMPLETED` (`"Completed"`), `SURVEY_NOTIFY_EXPIRY_REMINDER` (`"Expiry Reminder"`), `SURVEY_NOTIFY_CO_AUTHOR_ADDED` (`"Co-Author Added"`).
Invite / notifications / reviews: `INVITE` (`"Invite"`), `NOTIFICATIONS` (`"Notifications"`), `REVIEW_WORKFLOW_TOGGLE` (`"Review and Approval process start on different dates"`).

### RadioButton (enum) — `prolaborate.pages.components.RadioButton`
Lombok `@Getter` on `displayName` / `id`; `static RadioButton fromDisplayName(String)`. Backs the `{radioButton}` `@ParameterType`.
Constants: `CUSTOMIZED_ACCESS`, `SINGLE_ACCESS`, `SUM`, `COUNT`.

### Card (enum) — `prolaborate.pages.components.Card`
`String getDataTest()`, `static Card fromDisplayName(String)`. Backs `User click the "<card>" card`.
Constants: `Create_Survey`, `Cloud_Readiness_Assessment`, `Lifecycle_Assessment`, `Application_Rationalization`, `Stakeholder_Assessment`.

---

## 6. Helpers — `org.test.prolaborate.helpers.*`

### ChartConfigurationHelper — `org.test.prolaborate.helpers.charts.ChartConfigurationHelper` (extends `BaseSteps`)
- `ChartConfigurationHelper()`
- `void configureSingleLevelChart(@NonNull Map<String,String> inputMap, String Chart_Type, int level)`
- `void configureLevel1(@NonNull Map<String,String> inputMap, int level)`
- `void configureLevel2(@NonNull Map<String,String> inputMap, int level)`

### ReportConfigurationHelper — `org.test.prolaborate.helpers.reports.ReportConfigurationHelper` (extends `BaseSteps`)
- `ReportConfigurationHelper()`
- `void configure(Map<String,String> inputMap, int level)`

> Both helpers delegate back into `CommonUiSteps` / `WidgetConfigurationSteps` reusable steps and are invoked from `ChartSteps` and `WidgetConfigurationSteps`.

---

## 7. Step Definitions — Reusable Steps

54 classes, 1,159 step annotations. All extend `BaseSteps`. Steps are the primary reuse surface — **prefer an existing step over writing a new one.**
Some steps are declared as regex (`"([^"]*)"`, `^…$`) rather than Cucumber expressions; the regex form is reproduced verbatim below where it is used.

### 7.1 Common steps — `org.test.prolaborate.stepDefinitions.common.*` (20 classes)

#### CommonUiSteps — `common/CommonUiSteps.java` (57 steps)
Defines `@ParameterType(".+")` converters: `dropdown` and `radioButton`.
Public static members reused by other step classes: `static LocalDate resolveDate(String date)` (accepts `Today` / `Tomorrow` / `Yesterday` / `<n> days from now` / `dd/MMM/yyyy` / `dd/MM/yyyy`), and fields `selectedFromDate`, `selectedToDate` (set by the date-picker step).
- `@And("User open {dropdown} dropdown")`
- `@And("User select {radioButton} radio button")`
- `@And("User click the {string} card")`
- `@And("User (select|unselect) from dropdown \"([^\"]*)\"$")`
- `@And("User click {string} link")`
- `@And("^User click \"([^\"]*)\" (button|icon)$")`
- `@And("User do keyboard action {string}")`
- `@And("User click {string} in model window")`
- `@And("User click on dashboard {string} name")`
- `@And("User click {string} in breadcrumbs")`
- `@And("^User performs browser action (Refresh|Back|Forward)$")`
- `@When("User enter {string} into {string}")`
- `@And("Close Configure window")`
- `@And("User select {string} from repository browser")`
- `@When("^User click on Header (Profile|Notification) icon$")`
- `@And("Invite user via email")`
- `@And("Get the invite link from mail")`
- `@And("Fill the porlaborate registration")`
- `@And("User navigate get {string}")`
- `@And("Copy current URL")` · `@And("User navigate to copied URL")` · `@And("Get copy url link")`
- `@And("^User select checkbox of \"([^\"]*)\" in table$")`
- `@And("User close Pop Up model window")`
- `@And("User click filter icon of (Status|Group Name|Associated Repositories) column$")`
- `@And("^User click (AssociatedRepositories|RepositoryMembership) (edit|view) icon of \"([^\"]*)\" (Group|User)$")`
- `@And("^User (enable|disable) the \"([^\"]*)\" toggle$")` — driven by the `Toggle` enum
- `@And("User select start date {string}")` · `@And("User select end date {string}")`
- `@And("User open top menu {string}")` · `@And("User click top menu {string}")`
- `@And("^User click (Edit|Delete|Copy|More|Remove) on action column of \"([^\"]*)\" (User|Group|ACP|Repository|MDG|Profile|ReportConfiguration|Dashboards|Survey)$")`
- `@And("User click {string} in data table")`
- `@And("Sign out the user")`
- `@And("User navigate to incognito browser and get {string}")`
- `@And("User click application back button")`
- `@And("^Switch to (incognito|normal) window$")` · `@And("Switch to window {int}")`
- `@When("User click prolaborate header")` · `@When("User click Home Button")`
- `@And("Login as {string}")`
- `@And("User close {string} window")`
- `@And("Set password to the user")`
- `@And("User selects checkbox for {string} in the table")`
- `@Then("PB Alert message {string} should be displayed")`
- `@When("User open {string} from the {string} table")`
- `@When("User select {string} tab")`
- `@Then("{string} should not exist in table {string} column {int}")`
- `@Then("{string} button should be visible")` · `@Then("{string} button should not be visible")`
- `@Then("{string} button should be disable")` · `@Then("{string} button should be enable")`
- `@Then("More option should not be visible")`
- `@And("^Select a (From|To|ApprovalStart|ApprovalEnd) Date \"([^\"]*)\"$")` — date values resolved by `resolveDate`
- `@And("Mailpit inbox is cleared")` — clears the Mailpit inbox before an email assertion
- `@Then("Email notification should be received for {string} with the following details:")` — DataTable field/value; `subject` checks the subject, `body` / `message` / `content` (and any other field) check the body
- `@Then("Email notification should not be received for {string}")`

#### ChartSteps — `common/ChartSteps.java` (8 steps)
Chart-type selection and query/level configuration. Delegates into `ChartConfigurationHelper` / `ReportConfigurationHelper`.
- `@And("User choose {string} chart type")`
- `@And("User configures Level {int} filter with:")`
- `@And("User config single level {string} chart")`
- `@And("^(Enter|Update) the query level \"([^\"]*)\"")`
- `@And("^(Enter|Update) the Report widget (Query|Subreport)")`
- `@And("enter the link condition for level {string}")`
- `@And("Click level {string} element {string}")`
- `@And("User click inner Dashboard of dashboard")`

#### WidgetConfigurationSteps — `common/WidgetConfigurationSteps.java` (31 steps)
- `@And("User set color for specific data {string}")`
- `@And("User click on {string} widget plus icon")` · `@And("User click on {string} widget")`
- `@And("Enter the widget title {string}")`
- `@And("User close the choose report window")`
- `@When("User expand the {string}")`
- `@When("User select {string} from source selection")`
- `@And("User {string} fully qualified name")` · `@And("User {string} fully qualified name level {int}")`
- `@And("User open {string} dropdown {int} in designer configuration level {int}")`
- `@And("User enter filter value for filter by property level {int} {string}")`
- `@And("Delete widget {string}")`
- `@And("User close the retain and reset popup window")`
- `@And("User remove artifact from selected source {string}")`
- `@And("^User (ON|OFF) edit auto-generated query$")`
- `@And("User (Checked|Unchecked) select all levels$")`
- `@And("User click on configure of Widget {string}")`
- `@And("User click on {string} in chart settings")`
- `@And("User select the text color {string}")` · `@And("User choose separator color")`
- `@And("User click on chart configure icon")`
- `@And("User add milestone {string} with name {string} and date {string}")` · `@And("User change the color of milestone {string} as {string}")` · `@And("User delete milestone {string}")`
- `@And("User enter placeholder value of {string} is {string}")`
- `@And("User select color range {string}")`
- `@And("User enter dependency mapping query {string}")`
- `@And("User find artifact from selected source {string}")`
- `@And("User config level {int} Report with:")`
- `@And("User enter {string} in Text widget")`
- `@When("User uploads image {string} in Image Widget")`

#### DashboardOverviewSteps — `common/DashboardOverviewSteps.java` (7 steps)
- `@And("User click chart")`
- `@And("User click {string} on the {string} widget toolbar")`
- `@When("User clicks {string} in {string} chart")`
- `@And("User redirects to detailed reports page by click element {string} in nested pie chart")`
- `@And("User redirects to detailed reports page by click element {string} in {string} chart")`
- `@And("User click burger icon in chart")` · `@And("User click {string} from burger menu in chart window")`

#### DashboardFilterPanelSteps — `common/DashboardFilterPanelSteps.java` (9 steps)
- `@And("Select a Property Name in add filter model window {string}")`
- `@And("^(Enter|Select|Remove) the Filter Value in add filter model window \"([^\"]*)\"$")`
- `@And("User click the applied filter chip edit icon")`
- `@And("Remove filter value {string} in Filter by Conditions window")`
- `@And("Select a Condition {string}")`
- `@And("User expand filter row {int}")` · `@And("User Remove filter {int}")`
- `@And("^Enter (Min|Max) value (\\d+) in filter block$")`
- `@And("User click remove icon of filter block {int}")`

#### DashboardSteps — `common/DashboardSteps.java` (1 step)
- `@And("^Note the (all|active) Dashboards name in Dashboards page of \"([^\"]*)\"$")`

#### UserSteps — `common/UserSteps.java` (9 steps)
- `@And("User enter the user credentials")` · `@And("User enter the user credentials userNo {int}")`
- `@And("^Select AD (user|group) with (AccessProfile|UserGroupMembership) \"([^\"]*)\"$")`
- `@And("^Note the (active|all|ProlaborateAdmin) users from user list$")`
- `@And("Assign Access Control Profile {string}")`
- `@And("Note User Name, License Type, Status, Type for validating user list in Create user group page")`
- `@And("User click bulk select check box")`
- `@And("Select User Group Membership {string}")` · `@And("Select Default Dashboard {string}")`

#### UserGroupSteps — `common/UserGroupSteps.java` (8 steps)
- `@And("^(Add|Remove) user in group \"([^\"]*)\"$")`
- `@And("^(Give|Revoke) Admin access to group$")`
- `@And("^(Give|Remove) Repository \"([^\"]*)\" access to group$")`
- `@And("^(Unselect|Select) the \"([^\"]*)\" in Administrative Access$")`
- `@And("Note (All|Active|Inactive) the groups$")`
- `@And("Note all associated Repositories")`
- `@And("^(Select|Remove) (dashboard|group) \"([^\"]*)\" for \"([^\"]*)\" in (Edit User Group page|Repository Membership window)$")`
- `@And("Adding multiple number of user group in user group management for checking pagination option \\(i = {int})")`

#### RepositorySteps — `common/RepositorySteps.java` (4 steps)
- `@When("User open repository")`
- `@And("User open {string} Repository in Repositories page")`
- `@And("^Note (all|active) the repositories names$")`
- `@And("Create Repository with:")`

#### AccessPermissionsSteps — `common/AccessPermissionsSteps.java` (3 steps)
- `@And("User open permission selector dropdown in Access Permissions page")`
- `@And("^Select (User|User Group) in Access Permissions page \"([^\"]*)\"$")`
- `@And("User removes {string} from artifact access permissions")`

#### BurgerMenuSteps — `common/BurgerMenuSteps.java` (2 steps)
- `@When("User click on burger menu")`
- `@And("^User click on the \"([^\"]*)\" option under (Repository Configuration|Portal Settings|License Configuration)$")`

#### SignUpUserSteps — `common/SignUpUserSteps.java` (3 steps)
- `@And("^User (Enable|Disable) (Sign Up Settings|Mailer Configuration)$")`
- `@And("Create User with details and click Create Account:")` — DataTable
- `@And("Activate the invite user account")`

#### MFASteps — `common/MFASteps.java` (6 steps)
- `@And("Get the manual entry key {string}")`
- `@And("User enter the OTP verification code {string}")`
- `@And("User scan the QR Code {string}")`
- `@And("User enter the OTP {string}")`
- `@And("Get the backup verification code")`
- `@And("Enter MFA Authentication Recovery Code {int}")`

#### SecuritySteps — `common/SecuritySteps.java` (1 step)
- `@And("^User click (ConfigureMFA|RemoveMFA) in Security Page$")`

#### ResourcesManagerSteps — `common/ResourcesManagerSteps.java` (1 step)
- `@And("^User click (Reports Configuration|Widgets Library|Pages|Reports Download Center) in Resources Manager sidebar$")`

#### DownloadReportsSteps — `common/DownloadReportsSteps.java` (2 steps)
- `@And("User initiates report download with file name {string}")`
- `@And("User downloads the completed report {string}")`

#### ModelingLanguageSteps — `common/ModelingLanguageSteps.java` (9 steps)
- `@And("User hide {string} Form Designer group")`
- `@And("User hides specific property {string} in form designer")` · `@And("User unhides specific property {string} in form designer")`
- `@And("User gives write access to specific property {string} in form designer")` · `@And("User removes write access from specific property {string} in form designer")`
- `@And("User remove {string} from Form designer")`
- `@And("Note the property value color {string}")` · `@And("Note the tagged value color {string}")`
- `@And("User create custom color palette")`

#### PropertiesWindowSteps — `common/PropertiesWindowSteps.java` (3 steps)
- `@And("Update the element name {string} in Properties window")`
- `@And("Update the element tagged value demo {string} in Properties window")`
- `@Then("In element overview page attribute value of {string} should be {string}")` — generic element-attribute assertion (used to verify Apply-to-Model results)

#### LifecycleConfigurationSteps — `common/LifecycleConfigurationSteps.java` (1 step)
- `@And("Note the tagged values color in edit lifeCycle configuration")`

#### SectionSteps — `common/SectionSteps.java` (1 step)
- `@And("Note the packages under the sections")`

---

### 7.2 Survey Manager — `stepDefinitions/surveyManager/*` (8 classes, 155 steps)

#### SurveyManagerSteps — `surveyManager/SurveyManagerSteps.java` (35 steps)
- `@Then("the {string} menu should be displayed in the header")`
- `@Then("the Survey sidebar should list the following options:")`
- `@When("User open {string} from the Survey sidebar")` — Manage Surveys / My Surveys / Templates
- `@Then("Permission Denied page should be displayed")`
- `@Then("Manage Surveys table should contain columns:")`
- `@Then("Survey template cards should be displayed")`
- `@When("User filter surveys by status {string}")`
- `@Then("Survey list should show only {string} surveys")`
- `@Then("Manager Survey page should display message {string}")`
- `@Then("survey {string} should have the following values")` — DataTable; supports `Status`, `Description`, `My Status`
- `@Then("In Name field should have copied survey name along with Copy in suffix {string}")`
- `@Then("Header panel Surveys dropdown should show actions {string}")`
- `@Then("Survey name error should be {string}")`
- `@When("User add a Q{int} {string} question {string}")`
- `@When("User update a Q{int} question {string}")`
- `@When("User add a Q{int} {string} question {string} with options:")`
- `@Then("Survey should contain {int} questions")`
- `@When("User drag survey question {string} above {string}")`
- `@Then("survey questions should be displayed in the following order")`
- `@Then("Add question control should be disabled")`
- `@Then("Survey questions should be editable")`
- `@When("User add participant {string}")` · `@When("User add participant group {string}")`
- `@Then("Participant list should contain {string}")`
- `@Then("User group {string} should not be listed in the User Groups panel")`
- `@Then("User {string} should not be listed in the Individual Users panel")`
- `@Then("Survey Detail should show {string} and {string} tabs")`
- `@Then("Overview should show info cards:")`
- `@Then("Due Date card should show a days-left sub-label {string}")`
- `@And("User answers the survey:")` — DataTable `Question | Answer`; drives all answer controls
- `@Then("{string} responses should be:")`
- `@Then("Recommendation percentage should be calculated correctly for {string}")`
- `@Then("Recommendation percentage should be calculated correctly for source {string} attribute {string}")`
- `@Then("Delete Survey confirmation window should be displayed with message {string}")`
- `@Then("Downloaded survey file {string} should have sheet {string} with columns:")`

#### SurveyWizardSteps — `surveyManager/SurveyWizardSteps.java` (42 steps)
Backed by `CreateSurveyPage`, `ManageSurveysPage`, `SurveyDetailPage`, `FileUtil`.

*Step 1 — details, dates, discard, edit mode*
- `@When("User enter survey description {string}")`
- `@When("User enter a survey name of {int} characters")`
- `@Then("Survey {string} date error should be {string}")`
- `@Then("Create Survey wizard should still be displayed")`
- `@Then("Discard window should not be appeared")`
- `@Then("Step 1 fields should be restored:")`
- `@Then("Template selector should group {string} under {string}")`

*Locked controls / validation*
- `@Then("Survey wizard control {string} should be disabled")`
- `@Then("Survey wizard control {string} tooltip should be {string}")`
- `@Then("Survey wizard control {string} placeholder should be {string}")`
- `@Then("PB Alert message {string} should not be displayed")`

*Step 2 — question types and the attribute modal*
- `@Then("Question type selector should offer only:")`
- `@When("User open the element attribute modal")`
- `@Then("Attribute modal should offer the following tagged value types:")`
- `@Then("Generated questions should be:")`

*Element selection & attribute picking (Gather Input)*
- `@When("User select element {string}")`
- `@When("User select element {string} with type {string} and stereotype {string}")`
- `@When("User select attributes for element {string}:")`
- `@When("User filter elements by type {string} and stereotype {string}")`
- `@Then("Element results should contain:")`
- `@Then("Element search filters should be cleared")`
- `@Then("Selected elements should be shown as badges:")`
- `@Then("Attribute list should be identical for elements:")`
- `@Then("Attribute {string} should be listed")` · `@Then("Attribute {string} should not be listed")`
- `@Then("Attribute {string} should show type badge {string}")`
- `@Then("Attribute summary should group attributes by element type:")`

*Step 3 — participant picker*
- `@When("User search participants for {string}")`
- `@Then("Participant picker should list only:")`
- `@Then("Participant picker should show sections:")`
- `@Then("Participant picker should show the no-match empty state")`
- `@Then("Participant {string} should have type {string}")`

*Step 4 — preview & summary*
- `@Then("Step 4 preview should be read-only")`
- `@Then("Step 4 preview badge should be {string}")`
- `@Then("Step 4 preview header should not overflow")`

*Post-publish — list, detail, export, apply-to-model*
- `@Then("Survey {string} should not be listed in the Manage Surveys table")`
- `@Then("survey {string} status badge should use style {string}")`
- `@Then("Manage Surveys column {string} should not offer sort or filter control")`
- `@Then("Responses tab should not be available")`
- `@And("User applies recommended value to model for source {string} attribute {string}")`
- `@When("User clears the downloaded file {string}")`
- `@Then("Downloaded survey file {string} should be available within {int} seconds")`

#### SurveyRespondSteps — `surveyManager/SurveyRespondSteps.java` (10 steps)
- `@Then("My Surveys should list the following surveys:")` — DataTable `Survey Name | My Status`
- `@Then("Survey {string} should not be listed in My Surveys")`
- `@Then("completed survey should be in read-only mode")`
- `@Then("My Survey page should display message {string} when hover in survey name {string}")`
- `@Then("Respond header badge should be {string}")` · `@Then("Respond progress should be {string}")`
- `@When("User enters only spaces in question {string}")`
- `@Then("Survey answers should be retained:")`
- `@Then("Completed survey answers should be:")`
- `@And("View the answers of user {string}")`

#### SurveyTemplateSteps — `surveyManager/SurveyTemplateSteps.java` (13 steps)
- `@Then("Templates page should list system templates:")`
- `@Then("System Templates section should be displayed")` · `@Then("Custom Templates section should be displayed")`
- `@When("User open template {string} preview")`
- `@Then("Template preview should be displayed for {string}")`
- `@Then("Template preview should show {int} questions and primary type {string}")`
- `@Then("Template preview should contain {int} questions")`
- `@When("User delete template {string}")`
- `@Then("Template {string} should be listed")` · `@Then("Template {string} should not be listed")`
- `@Then("Custom Templates section should list {string} exactly {int} time")`
- `@Then("Delete option should be available for template {string}")` · `@Then("Delete option should not be available for template {string}")`

#### SurveyNotificationSteps — `surveyManager/SurveyNotificationSteps.java` (11 steps)
- `@When("User enter invite message {string}")`
- `@When("User removes {string} from Co-Authors")`
- `@Then("In-app notification {string} should be received")` · `@Then("In-app notification {string} should not be received")`
- `@Then("survey invitation email should be received for {string}")` · `@Then("survey invitation email should not be received for {string}")`
- `@Then("survey email notification should be received for {string} with the following details:")` (DataTable: Subject / Survey / Repository / Due Date / CustomMessage)
- `@Then("survey {string} email should be received for {string}")` · `@Then("survey {string} email should not be received for {string}")` — typed variant; values `invitation | reminder | scope-modified | co-author | completed`, matched on the subject keyword
- `@Then("Notification Settings Surveys section should list toggles:")` (DataTable)
- `@Then("Notification toggle {string} should be {string}")` (`on` / `off`)
> The five per-event switches reuse the generic `User (enable|disable) the "<toggle>" toggle` step via the `SURVEY_NOTIFY_*` `Toggle` constants — no per-event step exists.
> In-app reads go through `TopNavigationBar`; email reads go through `MailUtil` (Mailpit). Clear the inbox with the `CommonUiSteps` step `Mailpit inbox is cleared`.

#### SurveyListSteps — `surveyManager/SurveyListSteps.java` (22 steps)
Manage Surveys / My Surveys list behaviour. Backed by `ManageSurveysPage` and `MySurveysPage`.
- `@When("Adding multiple number of surveys \\(i = {int})")` — bulk Draft seeding for pagination
- `@When("Adding multiple number of published surveys \\(i = {int})")` — bulk Published seeding for pagination
- `@When("User search surveys for {string}")` · `@Then("Manage Surveys table should list only:")` (DataTable)
- `@When("User filter surveys by statuses:")` (DataTable — multi-select; the single-value form lives in `SurveyManagerSteps`)
- `@Then("Manage Surveys column {string} should be sortable both directions")`
- `@Then("Manage Surveys should show {int} rows")`
- `@Then("Survey pagination should offer more than one page")` · `@Then("Survey pagination should offer a single page")`
- `@Then("Survey page {int} and page {int} should list different surveys")`
- `@Then("Survey pagination summary should contain {string}")` · `@When("User set survey page size to {int}")`
- `@When("User search My Surveys for {string}")` · `@When("User filter My Surveys by status {string}")` · `@Then("My Surveys should list only:")` (DataTable)
- `@Then("My Surveys column {string} should be sortable both directions")` · `@Then("My Surveys column {string} should not offer sort control")`
- `@Then("My Surveys should show {int} rows")` · `@When("User go to My Surveys page {int}")`
- `@Then("My Surveys action {string} should be enabled for survey {string}")` · `@Then("My Surveys action {string} should be disabled for survey {string}")`
- `@Then("My Surveys action {string} tooltip for survey {string} should contain {string}")`
> ⚠ The search-box, sortable-header and paginator locators behind these steps are PROVISIONAL — there is no DOM snapshot of a populated Manage Surveys table (`.ai/dom/` is empty).

#### SurveyQuestionEditSteps — `surveyManager/SurveyQuestionEditSteps.java` (10 steps)
Step-2 structural edit rules and option editing. Backed by `CreateSurveyPage`.
- `@Then("Question type selector should be available for Q{int}")` · `@Then("Question type selector should not be available for Q{int}")`
- `@Then("Question options should be editable for Q{int}")` · `@Then("Question options should not be editable for Q{int}")`
- `@Then("Required toggle should be editable for Q{int}")`
- `@When("User marks Q{int} as not required")`
- `@When("User add option {string} to Q{int}")` · `@When("User remove option {string} from Q{int}")` · `@Then("Q{int} options should be:")` (DataTable)
- `@Then("Design step preview input for question {string} should be non-interactive")`

#### SurveyResponsesSteps — `surveyManager/SurveyResponsesSteps.java` (12 steps)
Overview participant table + Responses tab. Backed by `SurveyDetailPage` and `SurveyResponsesPage`.
- `@Then("Overview participant table should contain columns:")` (DataTable)
- `@Then("Overview participant column {string} should be sortable both directions")` · `@Then("Overview participant column {string} should not offer sort control")`
- `@Then("Overview participant {string} should have status {string}")`
- `@Then("Overview cards should show zero counts")`
- `@Then("Current Value for source {string} attribute {string} should be {string}")`
- `@Then("Responses tab should not show a Current Value {string} for question {string}")`
- `@Then("All survey questions should show no responses yet")`
- `@Then("deleted user response should be shown as archived user with answer {string}")`
- `@Then("Attribute modal should render without error")`
- `@Then("Export button tooltip should contain {string}")` · `@Then("Export button should be keyboard focusable")`
> Apply-to-Model assertions no longer have dedicated steps here — the flow is `User applies recommended value to model for source {string} attribute {string}` (`SurveyWizardSteps`) followed by `In element overview page attribute value of {string} should be {string}` (`PropertiesWindowSteps`).

---

### 7.3 Feature-specific steps — other packages

#### SignUpSettingsSteps — `signUpSettings/SignUpSettingsSteps.java` (9 steps)
- `@Then("It shown header font size is similar but font style of all the settings page is different")`
- `@Then("It shown related setting notes {string}")`
- `@Then("Validate Access Control Profile select section should be Displayed {string}")`
- `@Then("^Validate Sign Up Settings Button should be (Enable|Disable) \"([^\"]*)\"$")`
- `@Then("Validate proper page should be redirected when click Sign up Settings page Learn More {string}")`
- `@Then("Validate assigned profile should displayed in select profile dropdown field of sign up settings {string} {string}")`
- `@Then("Validate if ACP name exceed maximum length it should warped {string}")`
- `@Then("Validate select profile dropdown in sign up settings should be listed properly {string}")`
- `@And("Note All the ACP")`

#### Reviews

**ReviewsSteps — `reviews/ReviewsSteps.java` (41 steps — complete list)**
Backed by `ReviewPage`. Review date fields use the `CommonUiSteps` step `Select a (From|To|ApprovalStart|ApprovalEnd) Date "<date>"`; the review-workflow switch is the `REVIEW_WORKFLOW_TOGGLE` `Toggle` constant.

*Review list / open / actions*
- `@When("User open actions for review {string}")`
- `@And("Open review {string}")`
- `@And("User selects the following review {string}")`
- `@When("User clicks on review action dropdown")`
- `@Then("Review {string} should be listed")`
- `@Then("Review {string} status should be {string}")`
- `@Then("Change Status option should be displayed")` · `@Then("Change Status option should not be displayed")`
- `@Then("Invite Approver dialog should be displayed")`

*Review details, dates and validation*
- `@And("User enter review description {string}")`
- `@Then("Review Name mandatory validation message should be displayed")`
- `@Then("Review start date field should be disabled")` · `@Then("Approval start date field should be disabled")`
- `@Then("Validation message {string} should be shown for Review Start Date")` · `@Then("Validation message {string} should be shown for Review End Date")`
- `@Then("Validation message {string} should be shown for Approval Start Date")` · `@Then("Validation message {string} should be shown for Approval End Date")`
- `@Then("Validation message should be shown when Approval End Date is earlier than Approval Start Date")`
- `@Then("{string} date of Review should be {string} shown in Field")`
- `@Then("Review created successfully message should be displayed with {string} total items and {string} contributors")`

*Contributors*
- `@When("User add contributor {string}")` · `@When("User add contributor group {string}")`
- `@When("User select contributor {string}")`
- `@When("User select role {string} for contributor {string}")` · `@Then("Contributor {string} should have role {string}")`
- `@When("User mark contributor {string} as Moderator")`
- `@Then("Moderator checkbox for {string} should be checked")` · `@Then("Moderator checkbox for {string} should not be editable")`
- `@Then("Moderator checkbox tooltip should be displayed for {string}")` · `@Then("Remove icon tooltip should be displayed for {string}")`
- `@Then("{string} should not be removable from review")`
- `@And("User remove contributor from review {string}")`
- `@Then("Cannot Remove Role popup should be displayed")`
- `@Then("Contributors picker should list only:")` · `@Then("Contributors picker should list only following groups:")`
- `@Then("Contributor should list only:")`
- `@Then("User {string} should be added to review")` · `@Then("User {string} should be removed from review")`
- `@Then("Validation message should be shown for filed in Invite Contributor PopUp {string}")`

*Review items*
- `@Then("Following review items should be list:")`
- `@And("User remove item from review {string}")`

#### Access permission

**SingleAccessSteps — `accessPermission/SingleAccessSteps.java` (5 steps)**
- `@Then("Validate single access help icon mouseover text {string}")`
- `@Then("Validate select field shown all access by default {string}")`
- `@Then("Validate apply button show properly")`
- `@Then("Read check box should be selected and Disable by default")`
- `@And("Note the artifacts under the sections")`

**CustomizedAccessSteps — `accessPermission/CustomizedAccessSteps.java` (19 steps)**
- `@Then("Validate user access with permissions {string}")`
- `@Then("^(Customized|Single) Access should be selected$")`
- `@Then("Validate customized access help icon mouseover text")`
- `@Then("Validate the user or group tap is disabled state until user choose repository browser")`
- `@Then("Validate the read and collaborate access is selected by default in customized access permission")`
- `@Then("Validate the apply recursively toggle button is on by default")`
- `@Then("Validate add button is shown properly")`
- `@Then("{string} should be listed as having access to the selected artifact")` · `@Then("{string} should not listed as having access to the selected artifact")`
- `@Then("Repository browser section should shown {string}")`
- `@Then("Validate my Diagrams shown properly")`
- `@Then("Validate the child artifacts of the selected package is shown properly")`
- `@Then("Validate the child artifacts of the selected package is not shown")`
- `@Then("Validate the child artifacts of the selected package is shown properly based on parent package access")`
- `@Then("User should not accessible inactive usergroup access {string}")`
- `@Then("Add element option should not visible to the user")` · `@Then("Add element option should be visible to the user")`
- `@And("Select artifact in repository browser {string}")`
- `@And("Note the artifacts under the selected package {string}")`

#### Users & groups

**UsersAndLicenseManagementSteps — `usersAndLicenseManagement/UsersAndLicenseManagementSteps.java` (8 steps)**
- `@Then("User should not get all admin access in menu")`
- `@Then("^Status should be displayed (Active|Inactive) in table for user \"([^\"]*)\"$")`
- `@Then("Error message should be displayed for trying login inactive user")`
- `@Then("Confirmation PopUp window should be displayed for Delete user from Portal")`
- `@Then("Edit User Group page should not list user {string}")`
- `@Then("Validate the repository membership window is disappeared when click close button")`
- `@Then("Validate the user can able to login by temporary password {string}")`
- `@Then("The toggle status of {string} in edit user page for {string} should be {string}")`

**UserGroupInRepositorySteps — `userGroupInRepository/UserGroupInRepositorySteps.java` (17 steps — complete list)**
- `@Then("Access should be denied for unauthorized user")`
- `@And("User assigned all features to the user group")`
- `@Then("Edit User Group should be non editable except Default dashboard field")`
- `@Then("Add User Group dropdown should list all expected options")`
- `@Then("In Administrative Access Featured should be selected {string}")`
- `@Then("Administrative Access section should be disabled")`
- `@Then("All check box in administrative access should be checked")`
- `@Then("Verify User Groups empty state page is displayed")`
- `@Then("Remove Confirmation window should be shown for User Group")`
- `@Then("Remove option should be disabled")`
- `@Then("Tooltip should appears when hover the Remove option")`
- `@Then("Tooltip should be appears when hover the check box of the {string} User")`
- `@Then("User should navigate to Add Existing User Group Page")`
- `@Then("Add button should be disabled in Add Existing User Group Page")` · `@Then("Add button should be in enabled in Add Existing User Group Page")`
- `@Then("Verify Add Existing User Groups empty state page is displayed")`
- `@Then("Unassociated User Groups should listed for repository {string}")`

**UsersInRepositorySteps — `usersInRepository/UsersInRepositorySteps.java` (72 steps — representative below; see file for the full set)**
Add / list / search / sort / paginate repository users, invites, reviews, AD selection.
- `@Then("Added User should be available in Table")` · `@Then("Added user should listed in Users table {string}")`
- `@Then("Warning PopUp window should displayed for user is already exist in Prolaborate")`
- `@Then("Validation error message should be displayed under the email field {string} {string}")`
- `@Then("User should not able to save {string}")`
- `@Then("^User and UserGroup dropdown in access permissions page should list \"([^\"]*)\" (User Group|User)$")`
- `@Then("^User and UserGroup dropdown in access permissions page should not list \"([^\"]*)\" (User Group|User)$")`
- `@When("User enter the email without specified domain")` · `@Then("Email field error message should displayed for without domain")`
- `@When("User navigate to create Review -Add Contributors tab")` · `@Then("User should be see added user in Add Contributors tab")`
- `@When("User create one review with added user")`
- `@Then("Confirmation PopUp window should be displayed for Remove user from Repository")`
- `@Then("User should be not listed in users table {string}")`
- `@Then("User should redirected to default dashboard page {string}")` · `@Then("User should redirected to Welcome to Prolaborate Page")`
- `@Then("Add Existing Users page should be shown {string}")`
- `@When("User click column header {string}")`
- `@Then("^Validate list should be ascending order in (User Name|Email|Type) column in Add Existing Users page$")` — ascending and descending are **separate** steps and take no `{string}`
- `@Then("Adding multiple number of users in portal \\(i = {int})")` · `@When("Adding multiple number of users in portal for checking sort option \\(i = {int})")`
- `@Then("User Group Membership dropdown should list the groups which is associated with repository {string}")`
- `@When("Select the active directory domain")`

**UserGroupManagementSteps — `userGroupManagement/UserGroupManagementSteps.java` (120 steps, ~2,100 lines — representative below; see file for the full set)**
Portal user-group CRUD, admin access, repository membership, filters, pagination, ACP association.
- `@Then("Portal settings tab should be contain user group management option")` · `@Then("Portal settings tab should not contain user group management option")`
- `@Then("Breadcrumbs should shown {string}")` · `@Then("Portal settings overview page should be appeared")`
- `@Then("User group management page should contain Create User Group button")` · `@Then("User should navigate to create user group page")`
- `@Then("^User Group should be listed in (User Group|User Group Management|Add Existing User Group) table \"([^\"]*)\"$")`
- `@Then("^User Group should not be listed in (User Group|User Group Management|Add Existing User Group) table \"([^\"]*)\"$")`
- `@Then("User Group name input field should displayed error message {string}")`
- `@Then("Validate added users should be selected {string}")` · `@Then("Validate users listed in Edit User Group page should be {string} {string}")`
- `@Then("Validate the Select All option is displayed {string}")` · `@Then("Validate all the users check box should be selected {string}")` · `@Then("Validate all the users check box should be Unselected {string}")`
- `@Then("validate all repositories should be shown in under repository access section {string}")`
- `@Then("Discard window should be appeared")` · `@Then("Validate user should redirect to User Group Management page {string}")`
- `@Then("User should have all repository menu access")` · `@Then("User should not have all repository menu access")`

#### Charts — designer configuration (`charts/designerConfigurationBasedCharts/*`)

**AddNewChartWidgetSteps** (5)
- `Create chart widget window should be appeared {string}`
- `Validate add widget button should be disable state until select the widget {string}`
- `Validate user should not able to select multiple charts in widget {string}`
- `Designer configuration window should be shown {string}`
- `Validate skip to query button should be appeared after select chart type {string}`

**DesignerConfigurationSteps** (26)
- `dropdown should display following values:` · `{string} field should display following values:`
- `Query entry field should be empty` · `Query entry field should not be empty` · `Query entry field should be disabled state {string}` · `Query entry field should be editable {string}`
- `{string} toggle should be {string}` · `Designer configuration page should be displayed`
- `All packages should be shown based on section in source selection {string}`
- `Select all levels check-box should be checked all type of charts {string}`
- `Elements should be shown in under expanded package {string}` · `Diagram should not be shown in under expanded package {string}`
- `Designer configuration section should be disable state for all chart types {string}`
- `Type drop-down should be shown based on selected two package with recursively`
- `@And("User remove from {string} dropdown field {string}")` · `Removed type should not be shown in type field  {string}`
- `Validate all basic properties in designer configuration loads all the attributes of the selected artifact {string}`
- `Validate all Tagged Values in designer configuration loads based on selected type {string}` · `Validate all Tagged Values in designer configuration loads based on selected Stereotype {string}`
- `Query Configuration page should be appeared {string}` · `Designer configuration modal dialog should be appeared {string}`
- `Designer configuration selected data should be retain {string}` · `Designer configuration selected data should be rested {string}`
- `Configuration note should be shown in bottom of the query configuration window {string}`
- `Edit auto generated query confirmation dialog window should be displayed {string}`
- `Source selection selected data should be unchecked {string}`

**FilterByPropertySteps** (5)
- `Condition drop-down field should be shown IN default {string}`
- `Validate The condition field enabled only after chose filter property value {string}`
- `Bar chart should be displayed based on Filter by property multiple IN condition {string}`
- `Bar chart should be displayed based on Filter by property multiple NOT IN condition {string}`
- `Bar chart should be displayed based on Filter by property filter value with special character {string}`

**BarChartSteps** (3) — `bar chart should display following values:`, `bar chart should display following Y axis values:`, `Y-Axis field validation message should be shown when click next without specify {string}`
**ColumnChartSteps** (3) — `column chart should display following values:`, `column chart should display following X axis values:`, `Detailed report should display data for {string}`
**PieChartSteps** (3) — `Pie chart should be displayed based on edited query of designer configuration \\(row {int}) {string}`, `Chart legends should be displayed based on chosen in Build Chart based on {string} {string}`, `Chart Build Chart Based On field validation message should be shown when click next without specify {string}`
**BubbleChartSteps** (5) — `bubble chart should display following values:`, `bubble chart should display labels:`, `X-Axis and Y-Axis field validation message should be shown when click next without specify`, `bubble chart should display following count values:`, `Proper message should be shown for the maximum limit reached {string}`
**NestedPieChartSteps** (27) — source selection panel / select-all-levels / MDG toggle / type & stereotype dropdowns / filter-by-property / display label / level-two connectors. E.g. `Source selection panel should be appeared in window {string}`, `Validate MDG based report toggle button should be ON state {string}`, `Validate connector direction in level two by default Both {string}`.
**RoadMapChartSteps** (7)
- `Designer configuration page should be shown when choose road map chart type {string}`
- `RoadMap chart should be displayed error message for invalid date format {string}`
- `RoadMap chart should be displayed based on Basic Properties chosen {string}` · `RoadMap chart should be displayed based on Tagged value chosen {string}`
- `RoadMap chart date field validation message should be shown when click next without specify {string}`
- `RoadMap chart should be displayed error message for end date is prior to start date {string}`
- `RoadMap chart should be displayed based on with dependency query {string}`

**RoadMapChartSettingsSteps** (39) — info-on-hover, colour range/series, font family/size/colour, road height, click-through, timeline (year/week/date/month + format + position), separators, milestones. E.g. `Information on Hover toggle should be show state {string}`, `Timeline of chart should be shown in road map chart as year wise {string}`, `Multiple Milestone should be shown in road map chart with milestone name {string} {string} {string}`.

**LifeCycleRoadMapSteps** (**148 steps — the largest step class in the framework**) — full lifecycle road-map flow: chart-type selection, designer configuration, repository browser and level selection, stereotype/filter-by-property dropdowns, validation messages, lifecycle-colour rendering, end-life bar, chart-settings toggles and legends. Representative:
- `User should see lifecycle roadmap in under the chart type {string}` · `Lifecycle road map should be in selected state {string}`
- `Designer configuration page should be shown {string}` · `Repository browser should be shown under source selection {string}`
- `Level one artifacts only should be selected for {string}` · `All level artifacts should be selected for {string}`
- `Selected item should be shown in selected source field {string} {string}`
- `Designer Configuration field should be in disabled state {string}` · `Designer Configuration fields should be in enable state {string}`
- `{string} dropdown should list` · `Dropdown should contain {string}` · `Dropdown should not contain {string}`
- `^The Condition field and values field should be (enabled|disable) state \"([^\"]*)\"$`
- `Validation message should be shown in modal window footer {string}` · `Validation message should be shown in stereotype dropdown field {string}`
- `Selected stereotype based lifecycle road map chart should displayed {string}`
- `Color of lifeCycle road map should shown based on lifeCycle configuration {string}` · `End life bar should shown in last tag value in Lifecycle road map {string}`
- `Legend toggle option should be shown in chart settings page {string}` · `Legend should shown in rendering chart {string}` / `should not shown`

**selectAllLevels** (17) — recursive select-all package/element checkbox behaviour. All take `{string} {string}` (row + context). E.g. `Validate the child package should not be selected {string} {string}`, `Validate all the hierarchical parent artifacts should be disabled {string} {string}`, `Validate find button clicked artifact should be highlighted in browser {string} {string}`.

#### Charts — dynamic (`charts/dynamicCharts/DynamicChartSteps.java`, 25 steps)
Dashboard common dropdown & widget filter dropdown (basic property / tagged values / hidden properties / search / per-chart rendering).
- `Dashboard should contain common dropdown` · `Dashboard should not contain common dropdown`
- `Dashboard common dropdown should be clickable {string}`
- `Dashboard common dropdown should contain basic property and tagged values`
- `Dashboard common dropdown should contain reset to default option`
- `Dashboard common dropdown should display following tagged values:` · `Dashboard common dropdown should display following basic properties:`
- `Dashboard common dropdown search should properly working for multi language`
- `Validate all charts are rendered based on the choose property in common dropdown {string}`
- `Widget should contain filter dropdown` · `Widget should not contain filter dropdown` · `Widget filter dropdown should be clickable`
- `Widget filter dropdown should contain basic property and tagged values`
- `Widget filter dropdown should display following tagged values:` · `Widget filter dropdown should display following basic properties:`
- `Widget {int} filter dropdown should contain created basic properties only {string}`
- `Validate widget dropdown search properly working {string}`
- `Dashboard common dropdown should not contains following property {string}`
- `Validate dashboard common dropdown should shown hidden properties {string} {string}`
- `Validate widget dropdown should shown hidden basic properties {string} {string}`
- `Validate widget dropdown should shown not hidden properties {string} {string}`
- `Widget dropdown should not contain created other attribute {string} {string}` · `Widget dropdown should not contain tagged values`
- `Detailed reports table should be shown based on chosen property in widget dropdown {string} {string}`
- `Chart and legend color should be shown based on property chosen`

#### Dashboard filters

**DashboardFilterSteps — `dashboardFilters/DashboardFilterSteps.java` (34 steps)**
- `Chart should render based on following {string}` · `{string} Chart in {string} widget should render based on following {string}`
- `Filter panel should be visible` · `Filter panel should have all the appropriate fields` · `Filter panel should be Closed`
- `Validate tooltip should be displayed on {string} info icon`
- `Basic properties should contain following values {string}` · `Tagged values should list based on {string} stereotype`
- `Dropdown search should be properly work` · `Selected property should be displayed in dropdown field {string}`
- `Condition dropdown should contain following {string}` · `Selected condition should be displayed in dropdown field {string}`
- `Filter Value field should be as a text input field` · `Filter Value field should be as a dropdown field` · `Filter Value field should be removed after click remove icon`
- `selected filter values {string} should be displayed as tags` · `Value dropdown should contain following {string}`
- `Filter block should be contains cancel icon` · `Filter block should be closed` · `Filter block should not contain any selected values`
- `apply button should be enable in filters panel`
- `Selected filter should shown in filter block property {string} and value {string}`
- `Multiple Date picker field should be shown` · `Single Date picker field should be shown` · `Dates before selected date should be disabled in To date picker`
- `Applied filter chips should show label name` · `Applied filter chips should show stereotype {string}` · `Applied filter chips should show filters {string}` · `Applied filter chips should be empty`
- `Report table should contain following artifacts {string}`
- `Widget should display no data message {string}` · `Chart {string} should display no data message {string}`
- `Message should be shown in Filters panel` · `Nested chart render based on following`

**MultiDashboardFilter — `dashboardFilters/MultiDashboardFilter.java` (29 steps)**
- `@And("User click on filter panel close button")` · `@When("User expands the Repository side panel")`
- `Filter button tooltip should be {string}` · `Filter button should be Disable`
- `Empty state should be shown when no stereotype is selected` · `Stereotype {string} should be selected by default in the Filter Panel` · `Stereotype chip only should shown`
- `Confirmation modal should be displayed for changing stereotype` · `Confirmation modal should be displayed for Clear All`
- `Filter block should have all the appropriate fields` · `Only one filter row should remain expanded` · `Filter row should be removed immediately`
- `Collapsed filter row summary displays Property, Condition, and Value` · `Collapsed filter row {int} should display summary {string}`
- `The long collapsed-row value is truncated with ellipsis and displays tooltip on hover`
- `^Add Filter button should be (disabled|enabled)$` · `Add Filter button should be contains {string}`
- `Value MinMax input field should numeric type` · `^Apply button should (disabled|enabled) in Filter panel$`
- `Applied filter chip {int} should display {string}` · `Filters badge count should be {int}` · `Dashboard filter should be read only mode`
- `Check if the +X more chip expands filter chips inline` · `Check if the filter chips are collapsed when clicking Show less`
- `User stores the current filter chip counts` · `The number of visible filter chips should decrease` · `The +X more count should increase accordingly`
- `In dropdown list {string} option should disabled` · `In dropdown list {string} option should enable`

#### MFA

**MultiFactorAuthenticationSteps — `multiFactorAuthentication/MultiFactorAuthenticationSteps.java` (78 steps — representative below)**
Setup wizard, enforced/configured columns, recovery codes, security page, change password.
- `Security field should be available` · `MFA toggle button label name should be available` · `MFA toggle help tooltip text should be displayed properly`
- `Toggle switch should be available for {string}` · `MFA toggle button should be OFF by default`
- `^MFA Enforced toggle button should be (On|Off)` · `^MFA Enforced toggle state label should be (Yes|No)` · `^MFA Configured toggle state label should be (Yes|No)`
- `^(MFA Enforced|MFA Configured) column should be shown \"([^\"]*)\" for users`
- `^(MFA Configured|MFA Enforced) column should be shown Not Applicable for Active Directory and Identity Provider`
- `^(MFA Configured|MFA Enforced) should be (Yes|No) for all system users in User List table`
- `MFA enforced column should be available in users table` · `MFA dropdown button should be appeared` / `should be clickable`
- `MFA configuration reset button should be visible` / `should be appeared in enable state` · `MFA Reset option should be shown in more only MFA configured users`
- `All system users MFA Enforced options should be Yes state in userManagement edit user page` · `All system users MFA Enforced options should be editable in userManagement` · `@And("User change all system user MFA Enforced status")`
- `Set Password window should be shown` · `OTP Authenticator set up now window should be shown` · `SetUp now button should be shown in OTP Authenticator window`
- `Validate OTP field should not allow more than six digits` · `Validate OTP field should not allow alphabetic characters` · `Validate OTP field should shown properly entered OTP {string}`
- `Authenticate MFA window must have user name {string}` · `Authenticate MFA window must have external TOTP field` · `Authenticate MFA window must have continue button`
- `User should navigate to repositories or home page without MFA setup page` · `User should be navigate to the {string} page`

#### Widgets

**CardWidgetSteps — `typesOfWidgets/CardWidgetSteps.java` (75 steps — representative below)**
Card widget wizard: choose-a-widget catalog validation, Designer/Query/Customize Card steps, placeholders & Execute Query, Card Definition field, Symbol/PrefixSuffix dropdowns, Title/Data/Definition format (font family/size/colour), preview rendering, widget full/minimize/delete.
- `@And("^User expand the (Query|Identified Placeholders) in Execute Query model window$")`
- `@And("User drag and drop the {string}")`
- `@And("^User select a color for (Title Format|Data Format|Definition Format) \"([^\"]*)\"$")`
- `@And("^User open font family dropdown in Card Settings (Title Format|Data Format|Definition Format)$")`
- `@And("^Enter card setting (Title Format|Data Format|Definition Format) Size \"([^\"]*)\"$")`
- `@And("User enters {int} characters in the Card Definition input field")`
- `@Then("^(Validate|Check) choose a widget page should contain \"([^\"]*)\" in (General|EA|Prolaborate|Integration) widget \"([^\"]*)\"$")`
- `@Then("Validate setup pages of Create Card Widget should displayed in appropriate sequence {string}")`
- `@Then("^Validate (count|sum) option should be displayed under Displayed Result Based On \"([^\"]*)\"$")`
- `@Then("Validate card widget should render Properly {string} {string}")`

**ReportWidgetSteps — `typesOfWidgets/ReportWidgetSteps.java` (18 steps)**
- `@And("^User selects \"([^\"]*)\" from the (Report|Dashboard) selection popup")`
- `@And("^User (enter|update) query in respective field \"([^\"]*)\"$")`
- `@Then("User should see element icon on report based on query {string} {string}")`
- `@Then("Validate pagination should work properly in report widget {string}")`
- `@And("^User (open|close) edit columns dropdown in report widget$")` · `@And("User enter column name in search field {string}")` · `@Then("Searched column only shown in dropdown {string} {string}")`
- `@And("User enter chart name {string}")`
- `@Then("Detailed Reports of report widget should be shown report name {string} {string}")`
- `@Then("Validate user should not able to hide all column {string}")` · `@Then("Validate user should can view maximum entries {string}")`
- `@And("User enter subreport query in respective field {string}")` · `@And("User click on view in subreport column")` · `@Then("Detailed reports page should shown main and subreport in same page {string}")`
- `@And("^(Enable|Disable) MDG Based Report$")`
- `@Then("Validate table should be contain {string} columns {string}")`
- `@And("User click Edit of dashboard in dashboard overview page")`
- `@And("User click in display columns dropdown in report table {string}")`

---

## 8. Feature Files

`src/test/resources/featureFiles/` — **83 files, 15 functional areas, 2,688 scenarios.**
Several folders reuse the same `Feature:` title across files.
Plus one file outside that tree: `src/test/resources/templates/FilterTemplates.feature`.

### accessPermissions — 2 files, 76 scenarios
- `SingleAccess.feature` — *This is for Access Permission* (31)
- `CustomizedAccess.feature` — *This is for Access Permission* (45)

### charts/designerConfigurationBasedCharts — 13 files, 363 scenarios
- `addNewChartWidget.feature` — *Add New Chart Widget feature TestCases* (6)
- `barChart.feature` — *Bar chart widget TestCases* (16)
- `bubbleChart.feature` — *Bubble chart widget TestCases* (17)
- `columnChart.feature` — *Column chart widget TestCases* (16)
- `designerConfiguration.feature` — *Designer Configuration Of Chart Widget TestCases* (37)
- `donutChart.feature` — *Donut chart widget TestCases* (14)
- `filterByProperty.feature` — *Designer Configuration Filter By Property Field Of Chart Widget TestCases* (6)
- `lifeCycleRoadMap.feature` — *Add Life Cycle Road Map chart TestCase* (127)
- `nestedPieChart.feature` — *Nested Pie chart widget TestCases* (33)
- `pieChart.feature` — *Pie chart widget TestCases* (14)
- `roadMapChart.feature` — *RoadMap chart widget TestCases* (18)
- `roadMapChartSettings.feature` — *RoadMap chart Settings TestCases* (42)
- `selectAllLevels.feature` — *Select all level feature TestCases* (17)

### charts/dynamicChats — 7 files, 296 scenarios
`dynamicBarChart` (45) · `dynamicColumnChart` (45) · `dynamicDonutChart` (49) · `dynamicLandscapeChart` (21) · `dynamicPieChart` (51) · `dynamicStackedBarChart` (43) · `dynamicStackedColumnChart` (42) — Feature titles *Dynamic charts - Bar/Column/Donut/Landscape/Pie/Stacked Bar/Stacked Column*.

### dashboardFilter — 11 files, 267 scenarios (all *Dashboard Filter Scenarios*)
`DashboardFilterReportWidget` (14) · `DashboardFiltersBar` (28) · `DashboardFiltersBubble` (28) · `DashboardFiltersColumn` (28) · `DashboardFiltersDonut` (28) · `DashboardFiltersLifecycleRoadMap` (25) · `DashboardFiltersNestedPie` (7) · `DashboardFiltersPie` (28) · `DashboardFiltersRoadMap` (25) · `DashboardFiltersStackedBar` (28) · `DashboardFiltersStackedColumn` (28)

### multiDashboardFilter — 12 files, 404 scenarios (all *Multi Dashboard Filters*)
`MultiDashboardFilterCommon` (30) · `Bar` (41) · `Bubble` (39) · `Column` (41) · `Donut` (41) · `LifecycleRoadMap` (29) · `NestedPie` (16) · `Pie` (41) · `Reports` (9) · `RoadMap` (35) · `StackedBar` (41) · `StackedColumn` (41)

### multiDashboardFilterQuery — 12 files, 394 scenarios (all *Multi Dashboard Filters*)
`MultiDashboardFilterCommon` (28) · `Bar` (38) · `Bubble` (39) · `Column` (38) · `Donut` (39) · `NestedPie` (16) · `Pie` (39) · `Reports` (9) · `RoadMap` (35) · **`RoadMap_MySQL` (35)** · `StackedBar` (39) · `StackedColumn` (39)

### multiFactorAuthentication — 1 file, 282 scenarios
- `MultiFactorAuthentication.feature` — *Multi-Factor Authentication Scenarios* (282)

### reviews/create — 5 files, 78 scenarios
- `AddingContributorsToTheReview.feature` — *Adding Contributors To Review* (20)
- `CreateCapability.feature` — *Review Create access Check* (4)
- `EditReview.feature` — *Edit and Update Review* (30)
- `FillReview.feature` — *Review Details Step 1 Filling* (15)
- `InviteContributors.feature` — *Invite Contributors check* (9)

### signUpSettings — 1 file, 12 scenarios
- `signUpSettings.feature` — *Validating SignUp Setting Scenarios* (12)

### surveyManager — 13 files, 175 scenarios
Testcase coverage is the `@TC-SURV-N…` tag set actually present in each file.

| File | Feature title | Scenarios | `@TC-SURV-` tags present |
|---|---|---|---|
| `SurveyMenuVisibility.feature` | Survey Manager menu visibility | 2 | N001, N002 |
| `SurveyAccess.feature` | Survey Manager access and permissions | 5 | N003, N004, N006, N105, N126 |
| `ManageSurveys.feature` | Manage Surveys | 13 | N007–N011, N079, N085, N100, N102, N134, N202, N320, N337 |
| `CreateSurvey.feature` | Create Survey validation | 17 | N013, N015, N077, N082, N093, N095, N096, N103, N128, N137, N141, N192, N193, N197, N204, N207, N210, N330, N339 |
| `SurveyListSearch.feature` | Survey list search, filtering, sorting and pagination | 15 | N131–N133, N136, N158–N161, N163–N165, N184–N187, N190, N191 |
| `SurveyQuestions.feature` | Survey question authoring and publishing rules | 20 | N016, N018–N022, N078, N083, N084, N088, N119, N120, N138, N139, N255–N258, N261, N264, N280, N298 |
| `SurveyQuestionEditRules.feature` | Survey question structural edit rules and option editing | 10 | N116, N282–N286, N322–N324, N331 |
| `SurveyParticipants.feature` | Survey templates, participants and co-authors | 18 | N023–N027, N069, N070, N109, N110, N127, N215–N217, N289–N292, N306, N308, N310 |
| `SurveyLifecycle.feature` | Survey publish, status and close lifecycle | 12 | N028–N030, N034–N036, N125, N203, N230, N287, N314, N315 |
| `SurveyDetail.feature` | Survey Detail page - overview, responses and export | 23 | N038–N044, N071, N090, N091, N123, N144, N146, N169–N172, N176, N198, N199, N265, N267, N268, N273, N274, N276, N277, N299, N302, N338, N342 |
| `SurveyRespond.feature` | Survey respond - My Surveys, answering, save progress and submit | 13 | N046, N048–N053, N080, N081, N097, N106, N107, N115, N147, N178–N182 |
| `SurveyTemplates.feature` | Survey Templates - system and custom templates | 6 | N055–N058, N117, N118, N335 |
| `SurveyNotifications.feature` | Survey invitation, completion and reminder notifications | 21 | N047, N059–N062, N065, N066, N112, N114, N129, N130, N148–N154, N157, N200, N293–N295, N297, N311–N313, N316 |

Tags used across the survey suite: `@surveyManager`, `@prolaborate`, `@TC-SURV-N…`, `@mail`, `@EA_DB_Update`.
Source workbook: `.ai/testcases/Surveys_TestCase.xlsx`. Analysis of skipped / non-automatable testcases lives in `.ai/reports/automation-script-validation.md`.

### typesOfWidgets — 2 files, 107 scenarios
- `ReportWidget.feature` — *Add EA Report widget TestCase* (12)
- `CardWidget.feature` — *Prolaborate --- Card_Widget Testing* (95)

### userAndLicenseManagement — 1 file, 32 scenarios
- `UserInPortal.feature` — *Users in UserManagement TestCases* (32) — a **single** feature file covering list / get / add / update / delete portal users and repository membership.

### userGroupInRepository — 1 file, 51 scenarios
- `RepositoryLevelUserGroup.feature` — *UserGroup - Repository level TestCase* (51)

### userGroupManagement — 1 file, 94 scenarios
- `UserGroupManagement.feature` — *User Group Management Scenarios* (94)

### usersInRepository — 1 file, 57 scenarios
- `UserInRepository.feature` — *Users in Repository TestCase* (57) — a **single** feature file covering add / add-existing / AD / list / search / sort / paginate / update / delete repository users.

---

## 9. DOM snapshots & supporting `.ai` assets

- `.ai/dom/` — directory exists but is currently **empty** (no DOM snapshots present)
- `.ai/testcases/Surveys_TestCase.xlsx` — source testcase workbook
- `.ai/reports/automation-script-validation.md` — automation coverage / exclusion analysis
- `.ai/skills/automation-script.md`, `.ai/skills/page-object-planning.md`
- `.ai/mcp/mcp.json`

> No DOM snapshots exist in `.ai/dom/`; `SurveyResponsesPage` and the `SurveyListSteps` search/sort/paginator locators remain provisional.

---

## 10. Reuse Cheat-Sheet

- **New page interaction?** Check the `PageObjectManager` accessors (16) first; extend the matching Page Object rather than adding a new one.
- **New UI action step?** Check `CommonUiSteps` (57 steps) and `WidgetConfigurationSteps` (31) — most generic click/select/toggle/table/dropdown/button-visibility actions already exist.
- **Chart type / query / level configuration?** `ChartSteps` owns chart-type selection and `(Enter|Update) the query level` / Report widget query steps — not `WidgetConfigurationSteps`.
- **Dropdown / Toggle / RadioButton / Card by display name?** Add a constant to the matching enum in `pages/components/` instead of a new locator.
- **Chart/report configuration?** Reuse `ChartConfigurationHelper` / `ReportConfigurationHelper` (driven by a data-table `Map`).
- **Waits / clicks / actions?** Use `WaitUtils`, `ClickUtils`, `ActionUtils` — never raw `Thread.sleep` or unguarded clicks.
- **DB restore / mail / MFA / config / query / files / tables?** Use `DatabaseFactory`, `MailUtil`, `MFAUtil`/`MFAQRUtil`, `ConfigReader`, `QueryReader`, `FileUtil`, `TableUtil`.
- **Seeding an EA object property for a scenario?** Tag the scenario `@EA_DB_Update` and add a `DatabaseService.updateObjectProperty(objectId, propertyName, value)` call in `Hooks.eaDataBaseUpdate()` — there are no per-testcase DB methods any more.
- **`BasePage` has no helpers** — it only wires `PageFactory`. Element access is per-page.
- **Before running anything**, check `TestRunner` — `features` and `tags` are currently pinned to a single review scenario (`reviews/create/FillReview.feature` / `@TC13`).
