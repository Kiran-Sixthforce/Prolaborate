# Prolaborate Automation — Project Index

> Reusable reference for the Selenium + Cucumber (TestNG) automation framework.
> **Reuse-first rule:** before creating any new Page Object, step, helper, util, or enum, search this index for an
> existing one that already covers the need.

**Stack:** Java · Selenium WebDriver · Cucumber (Gherkin) · TestNG · ExtentReports · JDBC (MySQL / MS SQL) · PDFBox ·
ZXing (MFA QR) · OkHttp (Mailpit API).

**Source layout**

- Framework (main): `src/main/java/prolaborate/...` — pages, components, utils, base, core (driver/db/context).
- Tests (glue): `src/test/java/org/test/prolaborate/...` — stepDefinitions, helpers, hooks, base, runnerClass.
- Features: `src/test/resources/featureFiles/...`

**Package conventions**

- Page Objects / components / utils / core → `prolaborate.*`
- Step defs / helpers / base / hooks → `org.test.prolaborate.*`
- All step-definition classes extend `org.test.prolaborate.base.BaseSteps` (gives them lazy `PageObjectManager` page
  accessors).
- All page classes extend `prolaborate.pages.BasePage`.

---

## 1. Base & Runner Classes

### BaseClass — `prolaborate.base.BaseClass`

`src/main/java/prolaborate/base/BaseClass.java` — Session lifecycle facade over `DriverFactory` / `DriverManager`.

- `static void initialize()`
- `static void quit()`
- `static String getTitle()`
- `static String getUrl()`

### BaseSteps — `org.test.prolaborate.base.BaseSteps`

`src/test/java/org/test/prolaborate/base/BaseSteps.java` — Base for **all** step-definition classes; holds a ThreadLocal
`PageObjectManager`.

- `void initPage()`
- `void clearPages()`
- Protected page accessors for subclasses: `loginPage()`, `accessPermissionPage()`, `topNavigationBar()`,
  `createDashboardPage()`, `repositoryPage()`, `myProfilePage()`, `artifactPropertiesPage()`, `surveyManagerPage()`,
  `mySurveysPage()`, `manageSurveysPage()`, `createSurveyPage()`, `surveyDetailPage()`, `surveyRespondPage()`,
  `surveyTemplatesPage()`.

### PageObjectManager — `org.test.prolaborate.base.PageObjectManager`

`src/test/java/org/test/prolaborate/base/PageObjectManager.java` — `final`; lazy-instantiating registry of page objects,
constructed with a `WebDriver`.

- `PageObjectManager(WebDriver driver)`
- `loginPage()`, `accessPermissionPage()`, `artifactPropertiesPage()`, `topNavigationBar()`, `createDashboardPage()`,
  `repositoryPage()`, `myProfilePage()`, `surveyManagerPage()`, `mySurveysPage()`, `manageSurveysPage()`,
  `createSurveyPage()`, `surveyDetailPage()`, `surveyRespondPage()`, `surveyTemplatesPage()`

### Hooks — `org.test.prolaborate.hooks.Hooks`

`src/test/java/org/test/prolaborate/hooks/Hooks.java` — `extends BaseSteps`. Cucumber lifecycle; ThreadLocal
`Scenario` + DB timestamp; DB restore via `DatabaseFactory`.

- `static Scenario getScenario()`
- `@Before void OpenBrowser(Scenario scenario)`
- `@After(order = 2) void dbRestoring()`
- `@After(value = "@EA_DB_Update", order = 1) void eaDataBaseUpdate()`
- `@After(order = 0) void closeBrowser()`

### TestRunner — `org.test.prolaborate.runnerClass.TestRunner`

`src/test/java/org/test/prolaborate/runnerClass/TestRunner.java` — `extends AbstractTestNGCucumberTests`.
`@CucumberOptions`: glue `stepDefinitions` + `hooks`, ExtentReports plugin, tag-driven (`tags = "@TCxx"`).

---

## 2. Core

### DriverManager — `prolaborate.core.driver.DriverManager`

`src/main/java/prolaborate/core/driver/DriverManager.java` — `final`; ThreadLocal driver session (primary / incognito /
active).

- `static void setPrimaryDriver(WebDriver driver)`
- `static void setIncognitoDriver(WebDriver driver)`
- `static WebDriver getDriver()`
- `static void switchTo(String type)`
- `static void quitAllDrivers()`

### DriverFactory — `prolaborate.core.driver.DriverFactory`

`src/main/java/prolaborate/core/driver/DriverFactory.java` — Builds/configures Chrome/Firefox/Edge drivers; registers
them with `DriverManager`.

- `static void initDriver(String browser)`
- `static void launchIncognito(String browser, String url)`
- `static void switchTo(String type)`
- `static void quitAll()`

### ScenarioContext — `prolaborate.core.context.ScenarioContext`

`src/main/java/prolaborate/core/context/ScenarioContext.java` — Generic per-scenario key/value store
(`Map<String,Object>`).

- `<T> void put(String key, T value)`
- `<T> T get(String key, Class<T> type)`
- `boolean contains(String key)`
- `void clear()`

### DatabaseService (interface) — `prolaborate.core.db.DatabaseService`

`src/main/java/prolaborate/core/db/DatabaseService.java` — Strategy interface for smart DB restore, implemented by
MySQL/MSSQL utils.

- `String getCurrentDbTimestamp()`
- `List<String> getModifiedTables(String startTime)`
- `void smartRestore(List<String> modifiedTables)`
- `void updateDemoValueFor14036()`
- `void updateDemoValueFor13775()`

### DatabaseFactory — `prolaborate.core.db.DatabaseFactory`

`src/main/java/prolaborate/core/db/DatabaseFactory.java` — Factory returning a cached singleton `DatabaseService` (MSSQL
vs MySQL) per `db.type` config.

- `static synchronized DatabaseService getDatabaseService()`

### MySqlDatabaseUtils — `prolaborate.core.db.MySqlDatabaseUtils`

`src/main/java/prolaborate/core/db/MySqlDatabaseUtils.java` — `implements DatabaseService`. JDBC MySQL; parses
`src/test/resources/Common.sql` for restore inserts. Implements all `DatabaseService` methods.

### MsSqlDatabaseUtils — `prolaborate.core.db.MsSqlDatabaseUtils`

`src/main/java/prolaborate/core/db/MsSqlDatabaseUtils.java` — `implements DatabaseService`. JDBC SQL Server; parses
`src/test/resources/ms_prolaborate.sql`, caches inserts, skips `IGNORED_TABLES`. Adds
`synchronized Map<String,List<String>> getOrLoadTableInserts()` beyond the interface.

> **DB config keys:** `db.type`, `db.host`, `db.port`, `db.username`, `db.password`, `db.database`, `db.ea_database`,
> `db.restore.enabled`.

---

## 3. Utilities — `prolaborate.utils.*`

| Class          | File                      | Public API                                                                                                                                                                                                                                                                                                                                                                            |
|----------------|---------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `ConfigReader` | `utils/ConfigReader.java` | `static String get(String)`, `static int getInt(String)`, `static boolean getBoolean(String)` — loads `config.properties` + `testdata.properties`                                                                                                                                                                                                                                     |
| `FeatureUtil`  | `utils/FeatureUtil.java`  | `static void extractFeatureData(Scenario)`; public static fields `moduleName`, `featureName`, `featureFile`                                                                                                                                                                                                                                                                           |
| `MailUtil`     | `utils/MailUtil.java`     | `static String getActivationLink()`, `static String getInviteLink()`, `static void deleteAllMails()`; recipient-scoped (Mailpit `/search`): `static int getMailCountFor(String)`, `static boolean waitForMailFor(String, int)`, `static String getLatestMailSubjectFor(String)`, `static String getLatestMailBodyFor(String)` — Mailpit REST (`localhost:8025`)                       |
| `MFAUtil`      | `utils/MFAUtil.java`      | `static void saveSecretToJson(String user, String secret)`, `static String readSecretFromJson(String user)`                                                                                                                                                                                                                                                                           |
| `QueryReader`  | `utils/QueryReader.java`  | `static String getQuery(String keyName)` — from `queryFilePath` JSON                                                                                                                                                                                                                                                                                                                  |
| `FileUtil`     | `utils/FileUtil.java`     | `static boolean isFileDownloaded(String, int)`, `static boolean deleteDownloadedFile(String)`, `static long millisUntilDownloaded(String, int)`, `static void validatePdf(String)` (PDFBox); XLSX (dependency-free zip/XML): `static List<String> readXlsxStrings(String)`, `static boolean xlsxContainsColumns(String, List<String>)`, `static boolean xlsxHasSheet(String, String)` |
| `TableUtil`    | `utils/TableUtil.java`    | `static int getColumnIndex(String columnName)`                                                                                                                                                                                                                                                                                                                                        |
| `MFAQRUtil`    | `utils/MFAQRUtil.java`    | `static String resolveMFASecretStrict(WebDriver)`, `static String resolveMFASecret(WebDriver)` — ZXing QR decode                                                                                                                                                                                                                                                                      |
| `ActionUtils`  | `utils/ActionUtils.java`  | `mouseHover`, `doubleClick`, `leftClick`, `enter`, `paste`, `scroll`, `mouseHoverUsingJS` (all `static void`, take `WebElement`)                                                                                                                                                                                                                                                      |
| `ClickUtils`   | `utils/ClickUtils.java`   | `static void clickIfEnabled(WebElement, String)`, `static void clickFirstVisible(By, String)`, `static boolean isDisabled(WebElement)`, `static void scrollToCenter(WebElement)`, `static By buildLocator(String button, String action)`                                                                                                                                              |
| `WaitUtils`    | `utils/WaitUtils.java`    | `sleep(int)`, `sleep()`, `waitForAppReady()`, `waitForCommonLoader()`, `waitForChartFullyLoaded()`, `waitForLoaderToDisappear(By)`, `waitForInvisibility(By)`, `waitForRepositoryPage()`, `waitForClickable(By)`, `waitUntilVisible(By)`, `waitUntil(BooleanSupplier)`, `safeClick(WebElement)`                                                                                       |

---

## 4. Page Objects — `prolaborate.pages.*`

All extend `BasePage` and take a `WebDriver` in the constructor. Access them via `PageObjectManager` / `BaseSteps`
accessors — do not `new` them in steps.

### BasePage — `prolaborate.pages.BasePage`

`src/main/java/prolaborate/pages/BasePage.java` — abstract base; `BasePage(WebDriver)`. Holds shared
`isElementDisplayed(By)` and locator plumbing (protected/private).

### LoginPage — `prolaborate.pages.LoginPage`

`src/main/java/prolaborate/pages/LoginPage.java`

- `void login(String user, String pass)`

### RepositoryPage — `prolaborate.pages.RepositoryPage`

`src/main/java/prolaborate/pages/RepositoryPage.java`

- `void openRepository(String repoName)`
- `List<String> getRepositoryUserEmailsFromTable()`

### MyProfilePage — `prolaborate.pages.MyProfilePage`

`src/main/java/prolaborate/pages/MyProfilePage.java`

- `List<String> getAssociatedRepositoryNames()`
- `List<String> getAssociatedGroupsForRepository(String repositoryName)`

### AccessPermissionPage — `prolaborate.pages.AccessPermissionPage`

`src/main/java/prolaborate/pages/AccessPermissionPage.java`

- `void openUserOrGroupSelectorDropdown()`
- `void openPermissionSelectorDropdown()`

### ArtifactPropertiesPage — `prolaborate.pages.ArtifactPropertiesPage`

`src/main/java/prolaborate/pages/ArtifactPropertiesPage.java`

- `void clickProperties()`
- `boolean isReadAccessGranted(String elementName)`
- `boolean isWriteAccessGranted()`
- `boolean isCollaborateAccessGranted()`

### CreateDashboardPage — `prolaborate.pages.CreateDashboardPage`

`src/main/java/prolaborate/pages/CreateDashboardPage.java`

- `void clickWidgetPlusIcon(String widget)`
- `void chooseChartType(String chart)`
- `void closeChooseReportWindow()`

### SurveyManagerPage — `prolaborate.pages.SurveyManagerPage`

`src/main/java/prolaborate/pages/SurveyManagerPage.java`

- `void navigateToManageSurveys()`, `void navigateToMySurveys()`, `void navigateToTemplates()`
- `void toggleSideBar()`, `boolean isSideBarDisplayed()`, `String getSideBarHeader()`,
  `boolean isSidebarItemVisible(String name)`
- `List<String> getSidebarItemNames()`, `boolean isPermissionDeniedDisplayed()`, `String getPermissionDeniedMessage()`

### MySurveysPage — `prolaborate.pages.MySurveysPage`

`src/main/java/prolaborate/pages/MySurveysPage.java`

- `boolean isPageDisplayed()`, `boolean isTitleDisplayed()`, `boolean isNoDataDisplayed()`, `String getNoDataMessage()`
- Assigned-survey row reads: `boolean isSurveyListed(String)`, `String getMyStatus(String)`, `void openSurvey(String)`

### ManageSurveysPage — `prolaborate.pages.ManageSurveysPage`

`src/main/java/prolaborate/pages/ManageSurveysPage.java`

- `void clickTemplateCard(String name)`
- `boolean isPageDisplayed()`, `boolean isTitleDisplayed()`, `boolean areTemplateCardsDisplayed()`,
  `boolean isCreateSurveyCardDisplayed()`, `boolean isManagementTableDisplayed()`,
  `boolean isNoSurveysMessageDisplayed()`, `String getNoSurveysHint()`
- `List<String> getTableColumnHeaders()`, `void filterByStatus(String status)`,
  `List<String> getListedSurveyStatuses()`, `boolean isSurveyListed(String name)`,
  `String getSurveyStatus(String name)`, `boolean isDeleteOptionVisibleForSurvey(String name)`,
  `void openSurvey(String name)`, `void copySurvey(String name)`
- `String getStatusBadgeClass(String name)`, `boolean hasSortOrFilterControl(String columnName)`

### CreateSurveyPage — `prolaborate.pages.CreateSurveyPage`

`src/main/java/prolaborate/pages/CreateSurveyPage.java` — multi-step survey wizard (Design / Invite / Preview).

- Page/stage: `isPageDisplayed()`, `getActiveStageName()`, `isStageDisplayed(String)`, `getStageNames()`,
  `getSurveyHeaderName()`, `getDueDateText()`
- Design: `enterDescription(String)`, `isStartDateFieldDisplayed()`, `isEndDateFieldDisplayed()`,
  `openStartDatePicker()`, `openEndDatePicker()`, `isDesignStepDisplayed()`, `isNoQuestionsMessageDisplayed()`,
  `getNoQuestionsMessage()`, `isAddQuestionLinkDisplayed()`, `isGatherElementLinkDisplayed()`
- Invite: `isInviteStepDisplayed()`, `enterInviteMessage(String)`, `searchInviteUser(String)`,
  `isUserAvailableToInvite(String)`, `clickAddForUser(String)`, `getSelectedParticipantsHeader()`,
  `getSelectedParticipantsCount()`, `isNoParticipantsMessageDisplayed()`, `getNoParticipantsMessage()`
- Preview: `isPreviewStepDisplayed()`, `isPreviewModeBadgeDisplayed()`, `getPreviewBadgeText()`, `isPreviewReadOnly()`,
  `getPreviewSurveyName()`, `getPreviewDueDate()`, `getPreviewQuestionCount()`, `getPreviewQuestionTexts()`,
  `getPreviewQuestionText(int)`, `isPreviewQuestionRequired(int)`, `getRenderedAnswerType(int)`,
  `isAnswerControlDisabled(int)`
- Question authoring / validation: `String getSurveyNameError()`, `int getQuestionCount()`,
  `void addQuestion(String type, String text)`,
  `void addChoiceQuestion(String type, String text, List<String> options)`, `boolean isPublishSuccessful()`,
  `String getChoiceValidationMessage()`, `void dragQuestionAbove(String source, String target)`,
  `List<String> getQuestionOrder()`, `boolean isAddQuestionEnabled()`
- Template / participants / dates: `boolean isQuestionEditable(int index)`, `void selectStartDate(String date)`,
  `void addParticipantGroup(String group)`, `List<String> getParticipantNames()`,
  `boolean isAdGroupDirectlySelectable(String group)`, `String getCoAuthorParticipantConflictError()`
- Validation / locked controls / attribute modal: `String getDateValidationError(String field)`,
  `boolean isDiscardDialogDisplayed()`, `boolean isWizardControlDisabled(String control)`,
  `String getWizardControlTooltip(String control)`, `List<String> getQuestionTypeOptions()`,
  `void openAttributeModal()`, `boolean isAttributeTypeSelectable(String type)`,
  `boolean isAttributeTypeListed(String type)`, `String getGeneratedQuestionType(int index)`,
  `String getQuestionSourceBadge(int index)`
    - `isWizardControlDisabled` / `getWizardControlTooltip` accept: `Template selector`, `Email notifications`,
      `Add Question`, `Gather Input`, `Question type selector`, `Delete question`

### SurveyDetailPage — `prolaborate.pages.SurveyDetailPage`

`src/main/java/prolaborate/pages/SurveyDetailPage.java` — Overview / Responses tabs, export, close/reopen/revert reads.
Reached via `surveyDetailPage()` accessor (registered in `PageObjectManager` + `BaseSteps`).

- `boolean isPageDisplayed()`, `boolean isTabDisplayed(String tab)`
- `List<String> getOverviewCardTitles()`, `boolean hasDueDateDaysLeftSubLabel()`
- `String getRecommendation(String questionTitle)`
- `boolean isResponsesTabAvailable()`, `boolean isExportAvailable()`, `boolean isCloseOptionAvailable()`,
  `boolean isRevertToDraftAvailable()`
- `List<String> getParticipantStatuses()`, `String getCurrentEaValue(String questionTitle)`

### SurveyRespondPage — `prolaborate.pages.SurveyRespondPage`

`src/main/java/prolaborate/pages/SurveyRespondPage.java` — participant Respond screen (answer / save progress / submit).
Reached via `surveyRespondPage()`.

- `boolean isPageDisplayed()`, `boolean isReadOnly()`, `int getQuestionCount()`, `boolean isQuestionDisplayed(String)`
- `String getHeaderBadgeText()`, `String getProgressText()`, `String getBannerMessage()`
- `String getAnswer(String questionText)`, `void enterAnswer(String questionText, String value)`

> Answering itself stays on the shipped `User answers the survey:` step in `SurveyManagerSteps`; `enterAnswer` exists
> only because Cucumber trims DataTable cells (whitespace-only case).

### SurveyTemplatesPage — `prolaborate.pages.SurveyTemplatesPage`

`src/main/java/prolaborate/pages/SurveyTemplatesPage.java` — Templates screen (System + Custom sections, preview modal).
Reached via `surveyTemplatesPage()`.

- `boolean isPageDisplayed()`, `boolean isTitleDisplayed()`, `boolean isSystemSectionDisplayed()`,
  `boolean isCustomSectionDisplayed()`
- `List<String> getSystemTemplateNames()`, `List<String> getCustomTemplateNames()`, `boolean isTemplateListed(String)`,
  `int countCustomTemplate(String)`
- `void openTemplatePreview(String)`, `void deleteTemplate(String)`, `boolean isDeleteAvailableForTemplate(String)`
- Preview modal: `boolean isPreviewDisplayed()`, `String getPreviewHeaderText()`, `int getPreviewQuestionCount()`,
  `List<String> getPreviewQuestionRows()`

---

## 5. Components (enums & widgets) — `prolaborate.pages.components.*`

### TopNavigationBar — `prolaborate.pages.components.TopNavigationBar` (extends `BasePage`)

`src/main/java/prolaborate/pages/components/TopNavigationBar.java`

- `clickHeaderLogo()`, `clickHomeButton()`, `clickProfileIcon()`, `clickTopNavigationBarBackButton()`,
  `openTopMenu(String ariaLabel)`, `isTopMenuVisible(String menuName)`
- In-app notifications (header bell): `openNotificationPanel()`, `List<String> getNotificationTexts()`,
  `boolean hasNotificationContaining(String)`, `boolean isNotificationPanelDisplayed()`

### Dropdown (enum) — `prolaborate.pages.components.Dropdown`

`src/main/java/prolaborate/pages/components/Dropdown.java` — `String getUiValue()`. Used by `CommonUiSteps` `{dropdown}`
param type.
Constants: `SYMBOL`, `PREFIX_SUFFIX`, `DEFAULT_DASHBOARD`, `USER_GROUPS`, `SELECT_PROFILE`, `LEGEND_POSITION`,
`FONT_FAMILY`, `DISPLAY_DATE_FORMAT`, `POSITION`, `SHARE_LINK_TYPE`, `DASHBOARD_FILTER`, `WIDGET_FILTER`,
`CHART_SETTINGS`, `SHARE`, `CHANGE_STATUS`, `MFA`, `STEREOTYPE`, `PROPERTY`, `CONDITION`, `VALUE`, `TEMPLATE`,
`EA_DATE_FORMAT`, `SELECT_USER_GROUPS`, `USER_GROUP_MEMBERSHIP`, `CO_AUTHORS`.

### Toggle (enum) — `prolaborate.pages.components.Toggle`

`src/main/java/prolaborate/pages/components/Toggle.java` — `String getId()`, `static Toggle fromDisplayName(String)`.
Constants incl.: `CHART_LEGEND`, `CHART_INFO_ON_HOVER`, `CHART_LEGEND_ELLIPSIS`, `CHART_CLICK_THROUGH_CAPABILITY`,
`CHART_TIMELINE`, `CHART_SEPARATORS`, `CHART_EDIT_AUTO_GENERATED_QUERY`, `CHART_LEGEND_FILTER`, `EXPAND_PARENT`,
`MANDATE_MFA_FOR_ALL_USERS`, `MFA_ENFORCED`, `MAKE_SUPER_ADMIN`, `USER_STATUS`, `GROUP_STATUS`, `FULLY_QUALIFIED_NAME`,
`FULLY_QUALIFIED_NAME_LEVEL_1`, `CONNECTOR_STEREOTYPE_FULLY_QUALIFIED_NAME`,
`USE_DEFAULT_COLOR_FROM_COLOR_PALETTE_CONFIGURATION`, `MDG_BUTTON`, `CHART_DESIGNER_SUBREPORT`, `ADD_MDG_ACTIVE`,
`REQUIRE_STATUS`, `DASHBOARD_STATUS`, `EDIT_DESIGNER_FROM_REFERENCE`, `TECHNOLOGY_PROPERTIES_GROUP`,
`CHOOSE_CUSTOM_COLORS`, `OCA`, `APPLY_RECURSIVELY`, `SURVEY_EMAIL_NOTIFICATIONS`, and the survey notification-event
switches `SURVEY_NOTIFY_INVITED` (`"Invited"`), `SURVEY_NOTIFY_SCOPE_MODIFIED` (`"Scope Modified"`),
`SURVEY_NOTIFY_COMPLETED` (`"Completed"`), `SURVEY_NOTIFY_EXPIRY_REMINDER` (`"Expiry Reminder"`),
`SURVEY_NOTIFY_CO_AUTHOR_ADDED` (`"Co-Author Added"`).

### RadioButton (enum) — `prolaborate.pages.components.RadioButton`

`src/main/java/prolaborate/pages/components/RadioButton.java` — `String getId()`,
`static RadioButton fromDisplayName(String)`. Constants: `CUSTOMIZED_ACCESS`, `SINGLE_ACCESS`, `SUM`, `COUNT`. Used by
`CommonUiSteps` `{radioButton}` param type.

### Card (enum) — `prolaborate.pages.components.Card`

`src/main/java/prolaborate/pages/components/Card.java` — `String getDataTest()`, `static Card fromDisplayName(String)`.
Constants: `Create_Survey`, `Cloud_Readiness_Assessment`, `Lifecycle_Assessment`, `Application_Rationalization`,
`Stakeholder_Assessment`.

---

## 6. Helpers — `org.test.prolaborate.helpers.*`

### ChartConfigurationHelper — `org.test.prolaborate.helpers.charts.ChartConfigurationHelper` (extends `BaseSteps`)

`src/test/java/org/test/prolaborate/helpers/charts/ChartConfigurationHelper.java`

- `void configureSingleLevelChart(Map<String,String> inputMap, String chartType, int level)`
- `void configureLevel1(Map<String,String> inputMap, int level)`
- `void configureLevel2(Map<String,String> inputMap, int level)`

### ReportConfigurationHelper — `org.test.prolaborate.helpers.reports.ReportConfigurationHelper` (extends `BaseSteps`)

`src/test/java/org/test/prolaborate/helpers/reports/ReportConfigurationHelper.java`

- `void configure(Map<String,String> inputMap, int level)`

> Both helpers delegate back into `CommonUiSteps` / `WidgetConfigurationSteps` reusable steps and are invoked from
> `ChartSteps` and `WidgetConfigurationSteps`.

---

## 7. Step Definitions — Reusable Steps

Grouped by package. All classes extend `BaseSteps`. Steps are the primary reuse surface — **prefer an existing step over
writing a new one.**

### 7.1 Common steps — `org.test.prolaborate.stepDefinitions.common.*`

#### CommonUiSteps — `common/CommonUiSteps.java`

Defines `@ParameterType` converters: `dropdown` (`.+`) and `radioButton` (`.+`).

- `@And("User open {dropdown} dropdown")`
- `@And("User select {radioButton} radio button")`
- `@And("User click the {string} card")`
- `@And("User (select|unselect) from dropdown {string}")`
- `@And("User click {string} link")`
- `@And("User click {string} (button|icon)")`
- `@And("User do keyboard action {string}")`
- `@And("User click on {string} in model window")`
- `@And("User click on dashboard {string} name")`
- `@And("User click {string} in breadcrumbs")`
- `@And("User performs browser action (Refresh|Back|Forward)")`
- `@When("User enter {string} into {string}")`
- `@And("Close Configure window")`
- `@And("User select {string} from repository browser")`
- `@When("User click on Header Profile icon")`
- `@And("Invite user via email")`
- `@And("Get the invite link from mail")`
- `@And("Fill the porlaborate registration")`
- `@And("User navigate get {string}")`
- `@And("Copy current URL")` · `@And("User navigate to copied URL")` · `@And("Get copy url link")`
- `@And("User select checkbox of {string} in table")`
- `@And("User close Pop Up model window")`
- `@And("User click filter icon of (Status|Group Name|Associated Repositories) column")`
- `@And("User click (AssociatedRepositories|RepositoryMembership) (edit|view) icon of {string} (Group|User)")`
- `@And("User (enable|disable) the {string} toggle")`
- `@And("User select start date {string}")` · `@And("User select end date {string}")`
- `@And("User open top menu {string}")` · `@And("User click in top menu {string}")`
-
`@And("User click (Edit|Delete|Copy|More|Remove) on action column of {string} (User|Group|ACP|Repository|MDG|Profile|ReportConfiguration|Dashboards)")`
- `@And("User click {string} in data table")`
- `@And("Sign out the user")`
- `@And("User navigate to incognito browser and get {string}")`
- `@And("User click application back button")`
- `@And("Switch to (incognito|normal) window")` · `@And("Switch to window {int}")`
- `@When("User click prolaborate header")` · `@When("User click Home Button")`
- `@And("Login as {string}")`
- `@And("User close {string} window")`
- `@And("Set password to the user")`
- `@And("User selects checkbox for {string} in the table")`
- `@Then("PB Alert message {string} should be displayed")`
- `@When("User open {string} from the {string} table")`
- `@When("User select {string} tab")`

#### WidgetConfigurationSteps — `common/WidgetConfigurationSteps.java`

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
- `@And("User (ON|OFF) edit auto-generated query")`
- `@And("User (Checked|Unchecked) select all levels")`
- `@And("User click on configure of Widget {string}")`
- `@And("User click on {string} in chart settings")`
- `@And("User select the text color {string}")` · `@And("User choose separator color")`
- `@And("User click on chart configure icon")`
- `@And("User add milestone {string} with name {string} and date {string}")` ·
  `@And("User change the color of milestone {string} as {string}")` · `@And("User delete milestone {string}")`
- `@And("User enter placeholder value of {string} is {string}")`
- `@And("User select color range {string}")`
- `@And("User enter dependency mapping query {string}")`
- `@And("User find artifact from selected source {string}")`
- `@And("User config level {int} Report with:")`
- `@And("User enter {string} in Text widget")`
- `@When("User uploads image {string} in Image Widget")`

#### ChartSteps — `common/ChartSteps.java`

- `@And("User choose {string} chart type")`
- `@And("User configures Level {int} filter with:")`
- `@And("User config single level {string} chart")`
- `@And("(Enter|Update) the query level {string}")`
- `@And("(Enter|Update) the Report widget (Query|Subreport)")`
- `@And("enter the link condition for level {string}")`
- `@And("Click level {string} element {string}")`
- `@And("User click inner Dashboard of dashboard")`

#### DashboardOverviewSteps — `common/DashboardOverviewSteps.java`

- `@And("User click chart")`
- `@And("User click {string} on the {string} widget toolbar")`
- `@When("User clicks {string} in {string} chart")`
- `@And("User redirects to detailed reports page by click element {string} in nested pie chart")`
- `@And("User redirects to detailed reports page by click element {string} in {string} chart")`
- `@And("User click burger icon in chart")` · `@And("User click {string} from burger menu in chart window")`

#### DashboardFilterPanelSteps — `common/DashboardFilterPanelSteps.java`

- `@And("Select a Property Name in add filter model window {string}")`
- `@And("(Enter|Select|Remove) the Filter Value in add filter model window {string}")`
- `@And("User click the applied filter chip edit icon")`
- `@And("Remove filter value {string} in Filter by Conditions window")`
- `@And("Select a Condition {string}")`
- `@And("Select a (From|To) Date {string}")`
- `@And("User expand filter row {int}")` · `@And("User Remove filter {int}")`
- `@And("(Enter) (Min|Max) value {int} in filter block")`
- `@And("User click remove icon of filter block {int}")`

#### DashboardSteps — `common/DashboardSteps.java`

- `@And("Note the (all|active) Dashboards name in Dashboards page of {string}")`

#### UserSteps — `common/UserSteps.java`

- `@And("User enter the user credentials")` · `@And("User enter the user credentials userNo {int}")`
- `@And("Select AD (user|group) with (AccessProfile|UserGroupMembership) {string}")`
- `@And("Note the (active|all|ProlaborateAdmin) users from user list")`
- `@And("Assign Access Control Profile {string}")`
- `@And("Note User Name, License Type, Status, Type for validating user list in Create user group page")`
- `@And("User click bulk select check box")`
- `@And("Select User Group Membership {string}")` · `@And("Select Default Dashboard {string}")`

#### UserGroupSteps — `common/UserGroupSteps.java`

- `@And("(Add|Remove) user in group {string}")`
- `@And("(Give|Revoke) Admin access to group")`
- `@And("(Give|Remove) Repository {string} access to group")`
- `@And("(Unselect|Select) the {string} in Administrative Access")`
- `@And("Note (All|Active|Inactive) the groups")`
- `@And("Note all associated Repositories")`
-
`@And("(Select|Remove) (dashboard|group) {string} for {string} in (Edit User Group page|Repository Membership window)")`
- `@And("Adding multiple number of user group in user group management for checking pagination option (i = {int})")`

#### RepositorySteps — `common/RepositorySteps.java`

- `@When("User open repository")`
- `@And("User open {string} Repository in Repositories page")`
- `@And("Note (all|active) the repositories names")`
- `@And("Create Repository with:")`

#### AccessPermissionsSteps — `common/AccessPermissionsSteps.java`

- `@And("User open permission selector dropdown in Access Permissions page")`
- `@And("Select (User|User Group) in Access Permissions page {string}")`
- `@And("User removes {string} from artifact access permissions")`

#### BurgerMenuSteps — `common/BurgerMenuSteps.java`

- `@When("User click on burger menu")`
- `@And("User click on the {string} option under (Repository Configuration|Portal Settings|License Configuration)")`

#### SignUpUserSteps — `common/SignUpUserSteps.java`

- `@And("User (Enable|Disable) Sign Up Settings")`
- `@And("Create User with details and click Create Account")`
- `@And("Activate the invite user account")`

#### MFASteps — `common/MFASteps.java`

- `@And("Get the manual entry key {string}")`
- `@And("User enter the OTP verification code {string}")`
- `@And("User scan the QR Code {string}")`
- `@And("User enter the OTP {string}")`
- `@And("Get the backup verification code")`
- `@And("Enter MFA Authentication Recovery Code {int}")`

#### SecuritySteps — `common/SecuritySteps.java`

- `@And("User click (ConfigureMFA|RemoveMFA) in Security Page")`

#### ResourcesManagerSteps — `common/ResourcesManagerSteps.java`

-
`@And("User click (Reports Configuration|Widgets Library|Pages|Reports Download Center) in Resources Manager sidebar")`

#### DownloadReportsSteps — `common/DownloadReportsSteps.java`

- `@And("User initiates report download with file name {string}")`
- `@And("User downloads the completed report {string}")`

#### ModelingLanguageSteps — `common/ModelingLanguageSteps.java`

- `@And("User hide {string} Form Designer group")`
- `@And("User hides specific property {string} in form designer")`
- `@And("User remove {string} from Form designer")`
- `@And("Note the property value color {string}")` · `@And("Note the tagged value color {string}")`
- `@And("User create custom color palette")`

#### PropertiesWindowSteps — `common/PropertiesWindowSteps.java`

- `@And("Update the element name {string} in Properties window")`
- `@And("Update the element tagged value demo {string} in Properties window")`

#### LifecycleConfigurationSteps — `common/LifecycleConfigurationSteps.java`

- `@And("Note the tagged values color in edit lifeCycle configuration")`

#### SectionSteps — `common/SectionSteps.java`

- `@And("Note the packages under the sections")`

### 7.2 Feature-specific steps

#### SurveyManagerSteps — `surveyManager/SurveyManagerSteps.java`

> Verified against source. (An earlier revision of this index listed steps that do not exist —
> `User copy survey`, `Survey {string} should not be listed in the Manage Surveys table`,
> `Responses tab should not be available`, `Export option should not be available`,
> `Survey question order should be {string}`, `Revert to Draft option should not be available`
> and others. They are gone; the list below is the real one.)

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
- `@Then("Due Date card should show a days-left sub-label")`
- `@And("User answers the survey:")` — DataTable `Question | Answer`; drives all 7 answer controls
- `@Then("Recommendation percentage should be calculated correctly for {string}")`
- `@Then("Downloaded survey file {string} should have sheet {string} with columns:")`

#### SurveyWizardSteps —
`surveyManager/SurveyWizardSteps.java` (N044, N069-N071, N077-N079, N082-N085, N088, N090, N096, N100)

- `@When("User enter survey description {string}")` · `@When("User enter a survey name of {int} characters")`
- `@Then("Survey date error should be {string}")` · `@Then("Survey {string} date error should be {string}")`
- `@Then("Discard changes confirmation dialog should be displayed")` ·
  `@Then("Create Survey wizard should still be displayed")`
- `@Then("Survey wizard control {string} should be disabled")` ·
  `@Then("Survey wizard control {string} tooltip should be {string}")`
- `@Then("Question type selector should offer only:")` · `@Then("Question type selector should not offer:")`
- `@When("User open the element attribute modal")` ·
  `@Then("Attribute modal should offer the following tagged value types:")` · `@Then("Generated questions should be:")`
- `@Then("Survey {string} should not be listed in the Manage Surveys table")`
- `@Then("survey {string} status badge should use style {string}")`
- `@Then("Manage Surveys column {string} should not offer sort or filter control")`
- `@Then("Responses tab should not be available")` · `@Then("Current EA Value for {string} should be {string}")`
- `@When("User clears the downloaded file {string}")` ·
  `@Then("Downloaded survey file {string} should be available within {int} seconds")`
- `@Then("PB Alert message {string} should not be displayed")` ·
  `@Then("No validation error should be displayed on the survey wizard")`

#### SurveyRespondSteps — `surveyManager/SurveyRespondSteps.java` (N046, N048-N053, N070, N080, N081, N097)

- `@Then("My Surveys should list the following surveys:")` — DataTable `Survey Name | My Status`
- `@Then("Survey {string} should not be listed in My Surveys")`
- `@Then("Survey response should be read-only")` · `@Then("Survey respond page should display message {string}")`
- `@Then("Respond header badge should be {string}")` · `@Then("Respond progress should be {string}")`
- `@When("User enters only spaces in question {string}")`
- `@Then("Survey answers should be retained:")` · `@Then("Survey answers should be empty for:")`

#### SurveyTemplateSteps — `surveyManager/SurveyTemplateSteps.java` (N055-N058)

- `@Then("Templates page should list system templates:")` · `@Then("System Templates section should be displayed")` ·
  `@Then("Custom Templates section should be displayed")`
- `@When("User open template {string} preview")` · `@Then("Template preview should be displayed for {string}")` ·
  `@Then("Template preview should contain {int} questions")` · `@Then("Template preview should list questions:")`
- `@When("User delete template {string}")` · `@Then("Template {string} should be listed")` ·
  `@Then("Template {string} should not be listed")`
- `@Then("Custom Templates section should list {string} exactly {int} time")`
- `@Then("Delete option should (not )?be available for template {string}")` (two separate steps)

#### SurveyNotificationSteps — `surveyManager/SurveyNotificationSteps.java` (N047, N059-N062, N065, N066)

- `@When("User enter invite message {string}")` · `@When("User clears the mail inbox")`
- `@When("User open the notification panel")` · `@Then("In-app notification {string} should (not )?be received")` (two
  steps) · `@Then("In-app notifications should be received by:")`
- `@Then("Participant {string} should receive an invitation email")` ·
  `@Then("No invitation email should be sent to {string}")`
- `@Then("Invitation email to {string} should contain {string}")` ·
  `@Then("Invitation email to {string} subject should be {string}")`
- `@When("User open Notification Settings")` · `@When("User open the {string} notification category")`

> The five per-event switches reuse the generic `User (enable|disable) the "{toggle}" toggle` step via the
> `SURVEY_NOTIFY_*` `Toggle` constants — no per-event step exists.

#### SurveyUiSteps — `surveyManager/SurveyUiSteps.java` (N075, N076, N087)

- `@Then("Loading spinner should disappear after data loads")`
- `@Then("PB Alert message {string} should be displayed with severity {string}")`
- `@When("User change the application language to {string}")` ·
  `@Then("Survey module labels should not be in English:")` · `@Then("Page layout direction should be {string}")`

#### SignUpSettingsSteps — `signUpSettings/SignUpSettingsSteps.java`

- `@Then("It shown header font size is similar but font style of all the settings page is different")`
- `@Then("It shown related setting notes {string}")`
- `@Then("Validate Access Control Profile select section should be Displayed {string}")`
- `@Then("Validate Sign Up Settings Button should be (Enable|Disable) {string}")`
- `@Then("Validate proper page should be redirected when click Sign up Settings page Learn More {string}")`
-
`@Then("Validate assigned profile should displayed in select profile dropdown field of sign up settings {string} {string}")`
- `@Then("Validate proper confirmation message should displayed in discard window in Signup settings {string}")`
- `@Then("Validate if ACP name exceed maximum length it should warped {string}")`
- `@Then("Validate select profile dropdown in sign up settings should be listed properly {string}")`
- `@And("Note All the ACP")`

#### Access permission

**SingleAccessSteps — `accessPermission/SingleAccessSteps.java`**

- `@Then("Validate single access help icon mouseover text {string}")`
- `@Then("Validate select field shown all access by default {string}")`
- `@Then("Validate apply button show properly")`
- `@And("Note the artifacts under the sections")`
- `@Then("Read check box should be selected and Disable by default")`

**CustomizedAccessSteps — `accessPermission/CustomizedAccessSteps.java`**

- `@Then("Validate user access with permissions {string}")`
- `@Then("(Customized|Single) Access should be selected")`
- `@Then("Validate customized access help icon mouseover text")`
- `@Then("Validate the user or group tap is disabled state until user choose repository browser")`
- `@Then("Validate the read and collaborate access is selected by default in customized access permission")`
- `@Then("Validate the apply recursively toggle button is on by default")`
- `@Then("Validate add button is shown properly")`
- `@Then("{string} should be listed as having access to the selected artifact")` ·
  `@Then("{string} should not listed as having access to the selected artifact")`
- `@Then("Repository browser section should shown {string}")`
- `@Then("Validate my Diagrams shown properly")`
- `@Then("Validate the child artifacts of the selected package is shown properly")` (+ `is not shown`,
  `based on parent package access` variants)
- `@Then("User should not accessible inactive usergroup access {string}")`
- `@Then("Add element option should not visible to the user")` ·
  `@Then("Add element option should be visible to the user")`
- `@And("Select artifact in repository browser {string}")`
- `@And("Note the artifacts under the selected package {string}")`

#### Users & groups

**UsersAndLicenseManagementSteps — `usersAndLicenseManagement/UsersAndLicenseManagementSteps.java`**

- `@Then("User should get all admin access in menu")` · `@Then("User should not get all admin access in menu")`
- `@Then("Status should be displayed (Active|Inactive) in table for user {string}")`
- `@Then("Error message should be displayed for trying login inactive user")`
- `@Then("Confirmation PopUp window should be displayed for Delete user from Portal")`
- `@Then("Edit User Group page should not list user {string}")`
- `@Then("Validate the repository membership window is disappeared when click close button")`
- `@Then("Validate the user can able to login by temporary password {string}")`
- `@Then("The toggle status of {string} in edit user page for {string} should be {string}")`
- `@And("Open review {string}")`

**UsersInRepositorySteps — `usersInRepository/UsersInRepositorySteps.java`** (large — add/list/search/pagination/sort of
repository users; selected items below)

- `@Then("Added User should be available in Table")` · `@Then("Added user should listed in Users table {string}")`
- `@Then("Warning PopUp window should displayed for user is already exist in Prolaborate")`
- `@Then("Validation error message should be displayed under the email field {string} {string}")`
- `@Then("User should not able to save {string}")`
- `@Then("User and UserGroup dropdown in access permissions page should list {string} (User Group|User)")` (+
  `should not list`)
- `@When("User enter the email without specified domain")` ·
  `@Then("Email field error message should displayed for without domain")`
- `@When("User navigate to create Review -Add Contributors tab")` ·
  `@Then("User should be see added user in Add Contributors tab")`
- `@When("User create one review with added user")` · `@Then("Added user should be removed from the existing Review")`
- `@Then("Confirmation PopUp window should be displayed for Remove user from Repository")`
- `@Then("User should redirected to default dashboard page {string}")` ·
  `@Then("User should redirected to Welcome to Prolaborate Page")`
- `@Then("Add Existing Users page should be shown {string}")` · `@Then("Search option should be shown {string}")`
- `@Then("Validating search results shown properly based on (username|mail|type) {string}")`
- `@Then("Validate the user can able to change pagination value {string}")`
- `@Then("Validate Next and previous should be shown {string}")` ·
  `@Then("Validate FirstPage FinalPage Option is shown {string}")`
- `@When("User click column header {string}")` ·
  `@Then("Validate list should be ascending/descending order in (User Name|Email|Type) column in Add Existing Users page {string}")`
- `@And("Select AD (user|group)")` · `@And("Select AD (user|group) {string}")`
- `@Then("Adding multiple number of users in portal (i = {int})")`
- `@Then("Validate select all checkbox should be shown {string}")` ·
  `@Then("Validate individual checkbox should be shown for users {string}")`
- `@Then("User Group Membership dropdown should list the groups which is associated with repository {string}")`
- `@Then("Validate user is listed with name {string}, email {string}, type {string} and status {string}")`
- `@Then("Repository membership column should be shown {string}")`
- `@When("Select the active directory domain")`
- _…and additional sort/pagination/search/validation steps in the same file._

**UserGroupManagementSteps — `userGroupManagement/UserGroupManagementSteps.java`** (very large, ~2000 lines — portal
user-group CRUD, admin access, repository membership, filters, pagination). Representative reusable steps:

- `@Then("Portal settings tab should be contain user group management option")` (+ `should not contain`)
- `@Then("User group management page should contain Create User Group button")`
- `@Then("User Group should be listed in (User Group|User Group Management|Add Existing User Group) table {string}")`
- `@Then("User Group name input field should displayed error message {string}")`
- `@Then("Validate the Select All option is displayed {string}")` ·
  `@Then("Validate all the users check box should be selected {string}")` (+ Unselected)
- `@Then("validate all repositories should be shown in under repository access section {string}")`
- `@Then("Default Dashboard should be Disabled when no repository is selected")` ·
  `@Then("Default dashboard dropdown should enabled for selected repositories {string}")`
- `@Then("Validate {string} user group status column should be shown {string}")`
- `@Then("All check box in administrative access should be checked and disabled")` (+ Unchecked)
- `@Then("Validate delete confirmation popup should be shown {string}")` ·
  `@Then("Validate the confirmation popup message {string}")`
- `@Then("Validate User Group Management page Table Headers, Alignment and Sorting should be shown {string}")`
- `@Then("Repository {string} should be displayed in Associated Repositories column for group {string}")`
- `@Then("Validate Repository Membership window should be appeared for {string} {string}")`
- `@Then("Pagination option should be shown {string}")`
- `@Then("Validate User Group Management page table column header should contain filter option {string}")`
- _…plus ~100 further validation steps for repository membership, filters, ACP association, my-profile propagation._

**UserGroupInRepositorySteps — `userGroupInRepository/UserGroupInRepositorySteps.java`**

- `@Then("Access should be denied for unauthorized user")`
- `@Then("Feature set is disabled in the {string} group")`
- `@And("User assigned all features to the user group")` · `@And("Remove all features from the group")`
- `@Then("Edit User Group should be non editable except Default dashboard field")`
- `@Then("Add User Group dropdown should list all expected options")`
- `@Then("Features set should be enabled (row {int}) {string}")`
- `@Then("Validate sort option should be shown in status header (row {int}) {string}")` · ascending/descending order
  variants
- `@Then("Validate maximize icon is displayed (row {int}) {string}")` ·
  `@Then("Validate maximize option working properly (row {int}) {string}")`
- `@Then("In Administrative Access Featured should be selected {string}")` ·
  `@Then("Administrative Access section should be disabled")`
- `@Then("Verify User Groups empty state page is displayed")`
- `@Then("Remove Confirmation window should be shown for User Group")`
-
`@Then("User Group should be not listed in (User Group|User Group Management|Add Existing User Group) table {string}")`
- `@Then("User should navigate to Add Existing User Group Page")` · Add button enabled/disabled states
- `@Then("Unassociated User Groups should listed for repository {string}")`
- `@Then("All check box in administrative access should be checked")`

#### MFA

**MultiFactorAuthenticationSteps — `multiFactorAuthentication/MultiFactorAuthenticationSteps.java`** (~80 steps: setup
wizard, enforced/configured columns, recovery codes, security page). Representative:

- `@Then("Security field should be available")` · `@Then("MFA toggle button label name should be available")`
- `@Then("MFA toggle button should be OFF by default")`
- `@Then("MFA Enforced toggle button should be (On|Off)")` ·
  `@Then("MFA Enforced toggle state label should be (Yes|No)")`
- `@Then("(MFA Enforced|MFA Configured) column should be shown {string} for users")`
-
`@Then("(MFA Configured|MFA Enforced) column should be shown Not Applicable for Active Directory and Identity Provider")`
- `@Then("OTP Authenticator set up now window should be shown")` (+ with/without Skip variants)
- `@Then("(qrCode|ManualEntryCode) should be shown in set up authenticator window")`
- `@Then("Validate OTP field should not allow more than six digits")` ·
  `@Then("... should not allow alphabetic characters")`
- `@Then("Authenticate MFA window should be shown")` (+ must-have user name / TOTP field / continue / recovery link)
- `@Then("Error message should be shown for (already used|invalid) recovery code")`
- `@Then("Backup verification codes window should be appeared {string}")` (+ contents/close/regenerate)
- `@Then("Remove MFA Configuration button should be in {string} state")`
- `@Then("Change password section must be available in change password page {string}")`
- _…full list in file._

#### Charts — designer configuration (`charts/designerConfigurationBasedCharts/*`)

**AddNewChartWidgetSteps** — `Create chart widget window should be appeared {string}`,
`add widget button should be disable until select the widget`, `not able to select multiple charts`,
`Designer configuration window should be shown {string}`, `skip to query button should be appeared`.
**DesignerConfigurationSteps** — `dropdown should display following values:`,
`{string} field should display following values:`, `Query entry field should be empty/not be empty/disabled/editable`,
`{string} toggle should be {string}`, `Designer configuration page should be displayed`,
`All packages should be shown based on section in source selection {string}`,
`Select all levels check-box should be checked all type of charts {string}`,
`User remove from {string} dropdown field {string}`, `Query Configuration page should be appeared {string}`,
`Designer configuration selected data should be retain/rested {string}`,
`Edit auto generated query confirmation dialog window should be displayed {string}`, + more. **FilterByPropertySteps** —
`Condition drop-down field should be shown IN default {string}`,
`The condition field enabled only after chose filter property value {string}`,
`Bar chart should be displayed based on Filter by property multiple IN / NOT IN / special character {string}`.
**BarChartSteps** — `bar chart should display following values:`, `bar chart should display following Y axis values:`,
`Y-Axis field validation message should be shown when click next without specify {string}`. **ColumnChartSteps** —
`column chart should display following values:`, `column chart should display following X axis values:`,
`Detailed report should display data for {string}`. **PieChartSteps** —
`Pie chart should be displayed based on edited query of designer configuration (row {int}) {string}`,
`Chart legends should be displayed based on chosen in Build Chart based on {string} {string}`,
`Chart Build Chart Based On field validation message ...`. **BubbleChartSteps** —
`bubble chart should display following values:`, `bubble chart should display labels:`,
`X-Axis and Y-Axis field validation message ...`, `bubble chart should display following count values:`,
`Proper message should be shown for the maximum limit reached {string}`. **NestedPieChartSteps** — 27 `@Then`
validations for source selection, MDG toggle, filter-by-property, display label, level-two connectors (see file).
**RoadMapChartSteps** — designer config for road map, invalid/prior date validation, basic-properties / tagged-value
based rendering, dependency query (7 steps). **RoadMapChartSettingsSteps** — ~40 `@Then` validations: info-on-hover,
color range/series, font/size/color/height, click-through, timeline (year/week/date/month), separators, milestones.
**selectAllLevels** — 17 `@Then` validations for recursive select-all package/element checkbox behavior.

#### Charts — dynamic (`charts/dynamicCharts/DynamicChartSteps.java`)

~33 `@Then` steps for dashboard common dropdown & widget filter dropdown (basic property / tagged values / stereotype /
hidden / technology / inherited properties, search, per-chart rendering). E.g.
`Dashboard should contain common dropdown`, `Widget should contain filter dropdown {string}`,
`Validate all charts are rendered based on the choose property in common dropdown {string} {string}`.

#### Dashboard filters

**DashboardFilterSteps — `dashboardFilters/DashboardFilterSteps.java`** — ~35 `@Then` steps:
`Chart should render based on following {string}`, filter button/panel visibility & fields, basic/tagged property
listing, condition dropdown, filter value as text/dropdown/tags, date pickers, applied filter chips, no-data messages,
nested chart render. **MultiDashboardFilter — `dashboardFilters/MultiDashboardFilter.java`** — ~29 steps:
`@And("User click on filter panel close button")`, stereotype default/confirmation,
`Add Filter button should be (disabled|enabled)`, collapsed row summary/ellipsis/tooltip,
`Applied filter chip {int} should display {string}`, `Filters badge count should be {int}`,
`Dashboard filter should be read only mode`, +X more chip expand/collapse, `User expands the Repository side panel`.

#### Widgets

**CardWidgetSteps — `typesOfWidgets/CardWidgetSteps.java`** (~75 steps) — Card widget wizard: choose-a-widget catalog
validation, Designer/Query/Customize Card steps, placeholders & Execute Query, Card Definition field,
Symbol/PrefixSuffix dropdowns, Title/Data/Definition format (font family/size/color), preview rendering, widget
full/minimized/delete. Setup actions like `@And("User drag and drop the {string}")`,
`@And("User enters {int} characters in the Card Definition input field")`. **ReportWidgetSteps —
`typesOfWidgets/ReportWidgetSteps.java`** — `User selects {string} from the (Report|Dashboard) selection popup`,
`User (enter|update) query in respective field {string}`, `element icon on report based on query`, pagination,
edit-columns dropdown & search, subreport query/view, `(Enable|Disable) MDG Based Report`, detailed-reports validation,
`User click Edit of dashboard in dashboard overview page`.

---

## 8. Feature Files

`src/test/resources/featureFiles/` — **80 files, 14 functional areas, ~2,414 scenarios.** Several folders reuse the same
`Feature:` title across files.

### accessPermissions

- `accessPermissions/SingleAccess.feature` — *This is for Access Permission* (31)
- `accessPermissions/CustomizedAccess.feature` — *This is for Access Permission* (45)

### charts/designerConfigurationBasedCharts

- `addNewChartWidget.feature` — *Add New Chart Widget feature TestCases* (6)
- `barChart.feature` — *Bar chart widget TestCases* (16)
- `bubbleChart.feature` — *Bubble chart widget TestCases* (17)
- `columnChart.feature` — *Column chart widget TestCases* (16)
- `designerConfiguration.feature` — *Designer Configuration Of Chart Widget TestCases* (37)
- `donutChart.feature` — *Donut chart widget TestCases* (14)
- `filterByProperty.feature` — *Filter By Property Field Of Chart Widget TestCases* (6)
- `lifeCycleRoadMap.feature` — *Add Life Cycle Road Map chart TestCase* (127)
- `nestedPieChart.feature` — *Nested Pie chart widget TestCases* (33)
- `pieChart.feature` — *Pie chart widget TestCases* (14)
- `roadMapChart.feature` — *RoadMap chart widget TestCases* (18)
- `roadMapChartSettings.feature` — *RoadMap chart Settings TestCases* (42)
- `selectAllLevels.feature` — *Select all level feature TestCases* (17)

### charts/dynamicChats

- `dynamicBarChart.feature` — *Dynamic charts - Bar* (46)
- `dynamicColumnChart.feature` — *Dynamic charts - Column* (46)
- `dynamicDonutChart.feature` — *Dynamic charts - Donut* (50)
- `dynamicLandscapeChart.feature` — *Dynamic charts - Landscape* (22)
- `dynamicPieChart.feature` — *Dynamic charts - Pie* (52)
- `dynamicStackedBarChart.feature` — *Dynamic charts - Stacked Bar* (44)
- `dynamicStackedColumnChart.feature` — *Dynamic charts - Stacked Column* (43)

### dashboardFilter (all *Dashboard Filter Scenarios*)

`DashboardFilterReportWidget` (14), `DashboardFiltersBar` (28), `DashboardFiltersBubble` (28), `DashboardFiltersColumn`
(28), `DashboardFiltersDonut` (28), `DashboardFiltersLifecycleRoadMap` (25), `DashboardFiltersNestedPie` (7),
`DashboardFiltersPie` (28), `DashboardFiltersRoadMap` (25), `DashboardFiltersStackedBar` (28),
`DashboardFiltersStackedColumn` (28).

### multiDashboardFilter (all *Multi Dashboard Filters*)

`MultiDashboardFilterCommon` (30), `Bar` (41), `Bubble` (39), `Column` (41), `Donut` (41), `LifecycleRoadMap` (29),
`NestedPie` (16), `Pie` (41), `Reports` (9), `RoadMap` (35), `StackedBar` (41), `StackedColumn` (41).

### multiDashboardFilterQuery (all *Multi Dashboard Filters*)

`MultiDashboardFilterCommon` (28), `Bar` (39), `Bubble` (39), `Column` (38), `Donut` (41), `NestedPie` (16), `Pie` (39),
`Reports` (9), `RoadMap` (35), `StackedBar` (39), `StackedColumn` (39).

### multiFactorAuthentication

- `MultiFactorAuthentication.feature` — *Multi-Factor Authentication Scenarios* (282)

### signUpSettings

- `signUpSettings.feature` — *Validating SignUp Setting Scenarios* (12)

### surveyManager

- `SurveyMenuVisibility.feature` — *Survey Manager menu visibility* (2 — TC-SURV-N001, N002)
- `CreateSurvey.feature` — *Create Survey validation* (6 — TC-SURV-N013, N015, N077, N082, N093, N095)
- `SurveyAccess.feature` — *Survey Manager access and permissions* (3 — TC-SURV-N003, N004, N006)
- `ManageSurveys.feature` — *Manage Surveys* (8 — TC-SURV-N007 … N011, N079, N085, N100)
- `SurveyQuestions.feature` — *Survey question authoring and publishing rules* (10 — TC-SURV-N016, N018 … N022, N078,
  N083, N084, N088)
- `SurveyParticipants.feature` — *Survey templates, participants and co-authors* (7 — TC-SURV-N023 … N027, N069, N070)
- `SurveyLifecycle.feature` — *Survey publish, status and close lifecycle* (6 — TC-SURV-N028, N029, N030, N034, N035,
  N036)
- `SurveyDetail.feature` — *Survey Detail page — overview, responses and export* (10 — TC-SURV-N038 … N044, N071, N090,
  N091)
- `SurveyRespond.feature` — *Survey respond — My Surveys, answering, save progress and submit* (10 — TC-SURV-N046,
  N048 … N053, N080, N081, N097)
- `SurveyTemplates.feature` — *Survey Templates — system and custom templates* (4 — TC-SURV-N055, N056, N057, N058)
- `SurveyNotifications.feature` — *Survey invitation, completion and reminder notifications* (7 — TC-SURV-N047, N059 …
  N062, N065, N066)
- `SurveyUi.feature` — *Survey UI behaviour — loaders, toasts and localisation* (3 — TC-SURV-N075, N076, N087)

> Dropped from the UI suite (no UI surface — scheduler / deployment / audit-schema): TC-SURV-N032, N033, N037, N045,
> N063, N064, N072, N086, N092. Skipped by Type=API: TC-SURV-N005, N014, N073, N260. Absent from the source workbook:
> TC-SURV-N054, N067, N068, N074, N089, N094, N098, N099.
> Deferred fragments: N028 in-app notifications, N036 respondent submission, N040 seeded multi-type response
> aggregation, N051 HTTP-422 status assertion (UI half only).

### typesOfWidgets

- `ReportWidget.feature` — *Add EA Report widget TestCase* (12)
- `CardWidget.feature` — *Prolaborate --- Card_Widget Testing* (95)

### userAndLicenseManagement (all *Users in UserManagement TestCases*)

`ListAllUser` (5), `RepositoryMembershipInPortalUserList` (1), `GetPortalUserDetails` (3), `DeletePortalUser` (7),
`AddPortalUser` (9), `UpdateAddedUserDetails` (7).

### userGroupInRepository

- `RepositoryLevelUserGroup.feature` — *UserGroup - Repository level TestCase* (52)

### userGroupManagement

- `UserGroupManagement.feature` — *User Group Management Scenarios* (94)

### usersInRepository

`AddActiveDirectoryUsersRepository` (5), `AddExistingUsers` (8), `AddRepositoryUser` (14), `DeleteRepositoryUser` (8),
`GetRepositoryUserDetails` (4), `ListRepositoryUsers` (4), `PaginationInRepositoryUserList` (1),
`RepositoryMembershipInRepositoryUserList` (1), `SearchField` (1), `UpdateRepositoryUser` (11).

---

## 9. Reuse Cheat-Sheet

- **New page interaction?** Check `PageObjectManager` accessors first; extend the matching Page Object rather than
  adding a new one.
- **New UI action step?** Check `CommonUiSteps` and `WidgetConfigurationSteps` — most generic
  click/select/toggle/table/dropdown actions already exist.
- **Dropdown / Toggle / RadioButton / Card by display name?** Add a constant to the matching enum in `pages/components/`
  instead of a new locator.
- **Chart/report configuration?** Reuse `ChartConfigurationHelper` / `ReportConfigurationHelper` (driven by a data-table
  `Map`).
- **Waits / clicks / actions?** Use `WaitUtils`, `ClickUtils`, `ActionUtils` — never raw `Thread.sleep` or unguarded
  clicks.
- **DB restore / mail / MFA / config / query / files?** Use `DatabaseFactory`, `MailUtil`, `MFAUtil`/`MFAQRUtil`,
  `ConfigReader`, `QueryReader`, `FileUtil`.
