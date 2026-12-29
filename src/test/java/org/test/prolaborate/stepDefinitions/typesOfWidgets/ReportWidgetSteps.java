package org.test.prolaborate.stepDefinitions.typesOfWidgets;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.QueryReader;

import java.util.*;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class ReportWidgetSteps {

    @And("^User selects \"([^\"]*)\" from the (Report|Dashboard|Diagram|Hyperlinks|Analyzer) selection popup")
    public void userSelectsFromTheSelectionPopup(String entityName, String entityType) {
        waitForAppReady();
        waitForLoaderWithin(By.cssSelector("ngb-modal-window"));
        By radioButton  = By.xpath("//tr[.//span[normalize-space()='"+entityName+"']]//p-radiobutton");
        waitForClickable(radioButton ).click();
    }


    @And("^User (enter|update) query in respective field \"([^\"]*)\"$")
    public void userEnterQueryInRespectiveField(String action, String keyName) {
        waitForAppReady();
        String query = QueryReader.getQuery(keyName);
        System.out.println(query);
        if ("enter".equals(action)) {
            assert query != null;
            waitUntilVisible(By.xpath("//div[1]/app-textarea/textarea")).sendKeys(query);
        } else {
            waitUntilVisible(By.xpath("//div[1]/app-textarea/textarea")).clear();
            assert query != null;
            waitUntilVisible(By.xpath("//div[1]/app-textarea/textarea")).sendKeys(query);
        }

    }

     @Then("User should see element icon on report based on query")
          public void userShouldSeeElementIconOnReportBasedOnQuery() {
          waitForCommonLoader();
          WebElement iconLocation = getDriver().findElement(By.xpath("//app-dashboard-widget-view//table//tbody//td[1]//i"));
          String aClass = iconLocation.getAttribute("class");
          assertTrue(aClass != null && aClass.contains("pbicon-UML_Component"), "Testcase Fail\n Appropriate icon not shown");
          System.out.println("TestCase pass\n Appropriate icon shown");
     }

    @And("User enter column name in search field {string}")
    public void userEnterColumnNameInSearchField(String columnName) {
       waitUntilVisible(By.xpath("//input[@role='searchbox' and @placeholder='Search']")).sendKeys(columnName);
    }

    @And("User enter chart name {string}")
    public void userEnterChartName(String chartName) {
        getDriver().findElement(By.xpath("//input[@placeholder='Enter Chart Name']")).sendKeys(chartName);
    }

    @Then("Validate user should can view maximum entries")
    public void validateUserShouldCanViewMaximumEntries() {
        waitForAppReady();
        waitForCommonLoader();
        waitUntilVisible(By.xpath("//span[@aria-label='Rows per page']")).click(); //pagination dropdown trigger
        getDriver().findElement(By.xpath("//span[text()='50']")).click(); //pagination value select
        sleep();
        int shownNumberOfRowsInTable = getDriver().findElements(By.xpath("//app-mdg-table-view//table//tr//td[1]")).size();
        assertEquals(shownNumberOfRowsInTable, 50, "Maximum Entries not Listed properly\n Testcase Fail");
        System.out.println("Maximum Entries Listed\n Testcase Pass");
    }

    @And("User enter subreport query in respective field {string}")
    public void userEnterSubreportQueryInRespectiveField(String keyName){
        String query = QueryReader.getQuery(keyName);
        System.out.println(query);
        assert query != null;
        getDriver().findElement(By.xpath("//textarea[@placeholder='Enter Result Query here']")).sendKeys(query);
    }

    @And("User click on view in subreport column")
    public void userClickOnViewInSubreportColumn(){
        waitForCommonLoader();
        getDriver().findElement(By.xpath("(//table//a//span[text()=' View '])[1]")).click();//supreport view link
    }

    @Then("Detailed reports page should shown main and subreport in same page")
    public void detailedReportsPageShouldShownMainAndSubreportInSamePage() {
        waitForAppReady();

        String header = waitUntilVisible(By.xpath("//app-title//h3")).getText().trim();
        assertEquals(header,"Detailed Reports - test");

        String subHeader = waitUntilVisible(By.xpath("//app-subreport-table-view//h4")).getText().trim();
        assertEquals(subHeader,"Detailed Reports - test :: Subreport");

        System.out.println("Detailed Report with Sub Report shown Properly\nTestCase Pass");

    }

    @And("^(Enable|Disable) MDG Based Report$")
    public void disableMDGBasedReport(String action) {
        WebElement mdgToggle = getDriver().findElement(By.id("mdgButton"));
        switch (action) {
            case "Enable": {
                if (!mdgToggle.isSelected()) mdgToggle.click();
                sleep();
                if (mdgToggle.isSelected()) {
                    System.out.println("MDG Based Report is successfully Enabled");
                } else {
                    throw new AssertionError("MDG Based Report failed to Enable");
                }
                break;
            }
            case "Disable": {
                if (mdgToggle.isSelected()) mdgToggle.click();
                sleep();
                if (!mdgToggle.isSelected()) {
                    System.out.println("MDG Based Report is successfully Disabled");
                } else {
                    throw new AssertionError("MDG Based Report failed to Disable");
                }
                break;
            }
            default:
                System.out.println("Unexpected value: " + action);
        }

    }

    @Then("Validate table should be contain {string} columns")
    public void validateTableShouldBeContainColumns(String expectedHeaders) {

        waitForCommonLoader();
        List<String> expected = Arrays.stream(expectedHeaders.split(","))
                .map(String::trim)
                .map(String::toLowerCase)
                .sorted()
                .toList();

        List<String> actual = getDriver()
                .findElements(By.xpath("//app-dashboard-widget-view//table//th"))
                .stream()
                .map(header -> header.getText().trim().toLowerCase())
                .sorted()
                .toList();

        assertEquals(actual, expected,
                "Columns are not properly shown\nTestcase Fail");

    }

    @And("User click the artifact {string} in the report widget")
    public void userClickTheArtifactInTheReportWidget(String artifact) {
        waitForCommonLoader();
        getDriver().findElement(By.xpath("//app-datatables-name//a//span[text()='"+artifact+"']")).click();
    }

    @Then("Validate {string} properties tab appears")
    public void validatePropertiesTabAppears(String artifactTitle) {
        waitForCommonLoader();
        WebElement propertyTitle = getDriver().findElement(By.xpath("//app-property-window//div[contains(@class,'property-title')]//h4"));
        assertTrue(propertyTitle.isDisplayed(), "Property title is not displayed");
        assertEquals(propertyTitle.getText(),artifactTitle,"Property title is not matched");


        WebElement propertyName = getDriver().findElement(By.xpath("//label[normalize-space()='Name']/parent::div/following-sibling::div//input"));
        assertTrue(propertyName.isDisplayed(), "Property Name is not displayed");
        assertEquals(propertyName.getAttribute("value"),artifactTitle,"Property Name is not matched");

    }

    @Then("Detailed Reports of report widget should be shown report name {string}")
    public void detailedReportsOfReportWidgetShouldBeShownReportName(String name) {
        waitForCommonLoader();
        String reportName = getDriver().findElement(By.xpath("//h3//span[text()='Detailed Reports - "+name+"']")).getText();
        assertEquals(reportName, "Detailed Reports - "+name , "Detail report page not shown");
        System.out.println("Report Name Shown Properly\n Testcase Pass");
    }

    @Then("Validate next and previous button redirect to respective page in the report widget")
    public void validateNextAndPreviousButtonRedirectToRespectivePageInTheReportWidget() {
        sleep();

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'next')]")).click();
        waitForCommonLoader();
        List<String> secondPageList = new ArrayList<>();
        List<WebElement> secondPage = getDriver().findElements(By.xpath("//td[1]"));
        for (WebElement webElement : secondPage) {
            secondPageList.add(webElement.getText());
        }

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'prev')]")).click();
        waitForCommonLoader();
        List<String> firstPageList = new ArrayList<>();
        List<WebElement> firstPage = getDriver().findElements(By.xpath("//td[1]"));
        for (WebElement webElement : firstPage) {
            firstPageList.add(webElement.getText());
        }
        assertTrue(
                Collections.disjoint(
                        firstPageList.subList(1, firstPageList.size()),
                        secondPageList.subList(1, secondPageList.size())
                ),
                "Common records found between first and second pages"
        );
        System.out.println("Next previous page is properly redirected\ntestCase Pass");
    }


    @Then("Validate FirstPage FinalPage directs respective page when clicked in the report widget")
    public void validateFirstPageFinalPageDirectsRespectivePageWhenClickedInTheReportWidget() {
        sleep();

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'last')]")).click();
        sleep();
        List<String> lastPageList = new ArrayList<>();
        List<WebElement> lastPage = getDriver().findElements(By.xpath("//h3//span[text()='Widget1']//following::tbody//td[1]"));
        for (WebElement element : lastPage) {
            lastPageList.add(element.getText());
        }
        String entriesShown = getDriver().findElement(By.xpath("//p-paginator//span[contains(@class,'p-paginator-current')]")).getText().trim();
        assertEquals(entriesShown, "Showing 21 to 38 of 38 entries");
        sleep();
        String aClass = getDriver().findElement(By.xpath("//span[contains(@class,'p-paginator-pages')]/button[@aria-label='2']")).getAttribute("class");
        assert aClass != null;
        boolean selectedPage = aClass.contains("selected");
        assertTrue(selectedPage);

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'first')]")).click();
        sleep();
        List<String> firstPageList = new ArrayList<>();
        List<WebElement> firstPage = getDriver().findElements(By.xpath("//h3//span[text()='Widget1']//following::tbody//td[1]"));
        for (WebElement webElement : firstPage) {
            firstPageList.add(webElement.getText());
        }
        entriesShown = getDriver().findElement(By.xpath("//p-paginator//span[contains(@class,'p-paginator-current')]")).getText().trim();
        assertEquals(entriesShown, "Showing 1 to 20 of 38 entries");
        sleep();
        aClass = getDriver().findElement(By.xpath("//span[contains(@class,'p-paginator-pages')]/button[@aria-label='1']")).getAttribute("class");
        assert aClass != null;
        boolean selectPage = aClass.contains("selected");
        assertTrue(selectPage);

        assertTrue(Collections.disjoint(firstPageList, lastPageList),"Last and First page is not properly redirected\nTestCase Fail");
        System.out.println("Last and First page is properly redirected\nTestCase Pass");

    }

    @Then("Validate the choose report window list should shown")
    public void validateTheChooseReportWindowListShouldShown(DataTable dataTable) {
        waitForCommonLoader();
        List<String> expected = dataTable.asList().stream().sorted().toList();

        List<String> actual = getDriver()
                .findElements(By.xpath("//app-datatables-name"))
                .stream()
                .map(e -> e.getText().trim())
                .sorted()
                .toList();

        assertEquals(actual, expected, "Choose Report window list values are incorrect");
    }

    @And("^User (open|close) datatable layout dropdown in report widget$")
    public void userOpenDatatableLayoutDropdownInReportWidget(String action) {
        waitForClickable(By.xpath("//p-multiselect[@data-test='datatable-layout-dropdown']")).click();
    }

    @Then("Searched column only shown in dropdown {string}")
    public void searchedColumnOnlyShownInDropdown(String column) {
        String columnName = getDriver().findElement(By.xpath("//p-multiselect-item/li")).getText();
        assertEquals(columnName,column,"Searched column does not show");
    }

    @Then("Validate user should not able to hide all column in the report widget")
    public void validateUserShouldNotAbleToHideAllColumnInTheReportWidget() {

        getDriver().findElement(
                By.xpath("(//p-multiselect-item//p-checkbox)[2]")
        ).click();

        List<WebElement> checkboxes =
                getDriver().findElements(By.xpath("//p-multiselect-item//p-checkbox"));

        int checkedCount = 0;
        int disabledCount = 0;

        for (WebElement checkbox : checkboxes) {

            ActionUtils.scroll(checkbox);

            String checkedValue = checkbox.getAttribute("data-p-checked");
            String classValue = checkbox.findElement(By.xpath("./ancestor::li[1]"))
                    .getAttribute("class");

            System.out.println("Checked value: " + checkedValue);
            System.out.println("Class value: " + classValue);

            if ("true".equals(checkedValue)) {
                checkedCount++;
            }

            if (classValue != null && classValue.contains("p-disabled")) {
                disabledCount++;
            }
        }

        assertEquals(checkedCount, 1,
                "Only one checkbox should remain checked");

        assertEquals(disabledCount, 1,
                "Only one option should be disabled");

        System.out.println("All checkbox states validated successfully.");
    }

    @Then("Validate user can navigate to all the slides and view the report")
    public void validateUserCanNavigateToAllTheSlidesAndViewTheReport(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();
        Map<String, List<String>> expectedPages = new LinkedHashMap<>();

        for (Map<String, String> row : dataTable.asMaps()) {
            expectedPages.computeIfAbsent(row.get("Page"), k -> new ArrayList<>())
                    .add(row.get("Expected Entry"));
        }
        System.out.println(expectedPages);
        List<String> pages = new ArrayList<>(expectedPages.keySet());

        for (int i = 0; i < pages.size(); i++) {

            String pageNumber = pages.get(i);
            List<String> expected = expectedPages.get(pageNumber);

            List<String> actual = getDriver()
                    .findElements(By.xpath("//app-datatables-name"))
                    .stream()
                    .map(WebElement::getText)
                    .map(String::trim)
                    .toList();

            assertEquals(actual, expected,
                    "Entries mismatch on Page " + pageNumber);

            if (i < pages.size() - 1) {
                getDriver().findElement(By.xpath("//button[@aria-label='Next Page']")).click();
                waitForCommonLoader();
            }
        }
    }

    @And("User select rows per page {string}")
    public void userSelectRowsPerPage(String rowsPerPage) {
        waitUntilVisible(By.xpath("//span[@aria-label='Rows per page']")).click(); //pagination dropdown trigger
        waitUntilVisible(By.xpath("//span[text()='"+rowsPerPage+"']")).click();
    }


    @Then("Validate the values in the column {string} {string} sort in {string} order")
    public void validateColumnSorting(String columnPosition, String columnName, String sortOrder) {
        waitForCommonLoader();

        String headerXPath = "//p-table//thead/tr/th[" + columnPosition + "]";

        String columnValuesXPath = "//p-table//tbody/tr/td[" + columnPosition + "]";

        String actualHeader = getDriver()
                .findElement(By.xpath(headerXPath))
                .getText().trim();

        assertEquals(actualHeader, columnName, "Column header mismatch!");

        List<String> actualValues = getDriver()
                .findElements(By.xpath(columnValuesXPath))
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .toList();

        List<String> expectedValues = new ArrayList<>(actualValues);

        if (sortOrder.equalsIgnoreCase("Ascending")) {

            expectedValues.sort(String.CASE_INSENSITIVE_ORDER);

        } else if (sortOrder.equalsIgnoreCase("Descending")) {

            expectedValues.sort(String.CASE_INSENSITIVE_ORDER.reversed());

        } else {

            throw new IllegalArgumentException("Invalid sort order: " + sortOrder);
        }

        assertEquals(actualValues, expectedValues,
                "Column values are not in " + sortOrder + " order!");
    }

    @Then("Validate warning message {string} show in widget")
    public void validateWarningMessageShowInWidget(String warningMessage) {
        WebElement message = getDriver().findElement(By.xpath("//app-nodata"));
        assertTrue(message.isDisplayed(),"Warning message is not displayed");
        assertEquals(message.getText(), warningMessage, "Warning message mismatch!");
    }
}
