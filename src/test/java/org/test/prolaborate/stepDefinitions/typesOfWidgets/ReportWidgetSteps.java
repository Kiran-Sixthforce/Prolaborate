package org.test.prolaborate.stepDefinitions.typesOfWidgets;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import prolaborate.utils.QueryReader;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class ReportWidgetSteps {

    //tag1
    @And("^User selects \"([^\"]*)\" from the (Report|Dashboard) selection popup")
    public void userSelectsFromTheSelectionPopup(String entityName, String entityType) {
        waitForAppReady();
        waitForCommonLoader();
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

    //tag4
    @Then("User should see element icon on report based on query {string} {string}")
    public void userShouldSeeElementIconOnReportBasedOnQuery(String elementName, String testCase) throws InterruptedException {
        sleep();
        System.out.println(testCase);
        WebElement iconLocation = getDriver().findElement(By.xpath("//app-dashboard-widget-view//table//tbody//td[1]//i"));
        String aClass = iconLocation.getAttribute("class");
        assert aClass != null;
        assertTrue(aClass.contains("pbicon-UML_Component"), "Testcase Fail\n Appropriate icon not shown");
        System.out.println("TestCase pass\n Appropriate icon shown");
    }


    //tag6
    @Then("Validate pagination should work properly in report widget {string}")
    public void validatePaginationShouldWorkProperlyInReportWidgetRow(String testCase) {
        waitForAppReady();
        waitForCommonLoader();

        System.out.println(testCase);

        //pagination field
        String defaultPaginationValue = waitUntilVisible(By.xpath("//span[@aria-label='Rows per page']")).getText();
        int defaultPaginationNumber = Integer.parseInt(defaultPaginationValue);
        System.out.println("Default Pagination number: " + defaultPaginationNumber);

        //table
        int defaultNumberOfRowsInTable = getDriver().findElements(By.xpath("//app-mdg-table-view//table//tr//td[1]")).size();
        System.out.println("Default NumberOfRowsInTable: " + defaultNumberOfRowsInTable);

        assertEquals(defaultPaginationNumber, defaultNumberOfRowsInTable, "Not shown Default state Properly\n Testcase Fail");

        waitUntilVisible(By.xpath("//span[@aria-label='Rows per page']")).click(); //pagination dropdown trigger
        waitUntilVisible(By.xpath("//span[text()='20']")).click(); //pagination value select

        waitForAppReady();

        String chosenPaginationValue = waitUntilVisible(By.xpath("//span[@aria-label='Rows per page']")).getText();
        int chosenPaginationNumber = Integer.parseInt(chosenPaginationValue);
        System.out.println("chosen Pagination number: " + chosenPaginationNumber);

        //table
        int shownNumberOfRowsInTable = getDriver().findElements(By.xpath("//app-mdg-table-view//table//tr//td[1]")).size();
        System.out.println("shownNumberOfRowsInTable: " + shownNumberOfRowsInTable);

        assertEquals(chosenPaginationNumber, shownNumberOfRowsInTable, "Not shown Updated state Properly\n Testcase Fail");
        System.out.println("Pagination Working properly\n Testcase Pass");

    }

    //tag7
    @And("^User (open|close) edit columns dropdown in report widget$")
    public void userOpenEditColumnsDropdownInReportWidget(String action) {
        waitForAppReady();
        System.out.println("Dropdown - " + action);
        waitForClickable(By.xpath("//p-multiselect[@placeholder='Choose Columns']")).click();
    }

    @And("User enter column name in search field {string}")
    public void userEnterColumnNameInSearchField(String columnName) {
       waitUntilVisible(By.xpath("//input[@role='searchbox']")).sendKeys(columnName);
    }

    @Then("Searched column only shown in dropdown {string} {string}")
    public void searchedColumnOnlyShownInDropdownRow(String columnName, String testCase) {
        System.out.println(testCase);
        List<WebElement> columnDropdownList = getDriver().findElements(By.xpath("//p-multiselectitem//li"));
        for (WebElement columnDropdown : columnDropdownList) {
            String column_Name = columnDropdown.getText();
            assertEquals(column_Name, columnName, "Column search Not working Properly\n Testcase Fail");
            System.out.println("Column search working Properly\n Testcase Pass");
        }

    }

    //tag8
    @And("User enter chart name {string}")
    public void userEnterChartName(String chartName) {
        getDriver().findElement(By.xpath("//input[@placeholder='Enter Chart Name']")).sendKeys(chartName);
    }


    @Then("Detailed Reports of report widget should be shown report name {string} {string}")
    public void detailedReportsOfReportWidgetShouldBeShownReportName(String chartName, String testCase) throws InterruptedException {
        sleep();
        System.out.println(testCase);
        String reportName = getDriver().findElement(By.xpath("//h3")).getText();
        assertEquals("Detailed Reports - " + chartName, reportName, "Report Name not Shown Properly\n Testcase Fail");
        System.out.println("Report Name Shown Properly\n Testcase Pass");
    }

    //tag10
    @Then("Validate user should not able to hide all column {string}")
    public void validateUserShouldNotAbleToHideAllColumn(String testCase) {
        System.out.println(testCase);
        waitUntilVisible(By.xpath("//p-multiselectitem"));
        List<WebElement> checkBox = getDriver().findElements(By.xpath("//p-multiselectitem//li"));
        for (int i = 0; i < checkBox.size() - 1; i++) {
            checkBox.get(i).click();
        }
        String attribute = checkBox.get(checkBox.size() - 1).getAttribute("class");
        assert attribute != null;
        boolean checkBoxState = attribute.contains("p-disabled");
        System.out.println(checkBoxState);
        if (checkBoxState) {
            System.out.println("--TestCase pass--");
        } else {
            System.out.println("--TestCase fail--");
        }
    }

    //tag11
    @Then("Validate user should can view maximum entries {string}")
    public void validateUserShouldCanViewMaximumEntries(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        waitUntilVisible(By.xpath("//span[@aria-label='Rows per page']")).click(); //pagination dropdown trigger
        getDriver().findElement(By.xpath("//span[text()='50']")).click(); //pagination value select
        sleep();
        int shownNumberOfRowsInTable = getDriver().findElements(By.xpath("//app-mdg-table-view//table//tr//td[1]")).size();
        System.out.println("shownNumberOfRowsInTable: " + shownNumberOfRowsInTable);

        assertEquals(shownNumberOfRowsInTable, 50, "Not shown Updated state Properly\n Testcase Fail");
        System.out.println("Maximum Entries Listed\n Testcase Pass");

    }

    //tag12
    @And("User enter subreport query in respective field {string}")
    public void userEnterSubreportQueryInRespectiveField(String keyName) throws IOException {
        //choose file field
        String query = QueryReader.getQuery(keyName);
        System.out.println(query);
        assert query != null;
        getDriver().findElement(By.xpath("//textarea[@placeholder='Enter Result Query here']")).sendKeys(query);
    }

    @And("User click on view in subreport column")
    public void userClickOnViewInSubreportColumn() throws InterruptedException {
        sleep();
        getDriver().findElement(By.xpath("(//table//a//span[text()=' View '])[1]")).click();//supreport view link
    }

    @Then("Detailed reports page should shown main and subreport in same page {string}")
    public void detailedReportsPageShouldShownMainAndSubreportInSamePage(String testCase) {
        waitForAppReady();

        System.out.println(testCase);

        String header = waitUntilVisible(By.xpath("//h3")).getText().trim();
        assertEquals(header,"Detailed Reports - test");

        String subHeader = waitUntilVisible(By.xpath("//h4")).getText().trim();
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

        waitForAppReady();
        waitForCommonLoader();

        List<String> expected = Arrays.stream(expectedHeaders.split(","))
                .map(String::trim)
                .map(String::toLowerCase)
                .toList();

        List<String> actual = getDriver()
                .findElements(By.xpath("//app-dashboard-widget-view//table//th"))
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .map(String::toLowerCase)
                .toList();

        System.out.println("Expected Headers: " + expected);
        System.out.println("Actual Headers  : " + actual);

        List<String> missingHeaders = expected.stream()
                .filter(header -> !actual.contains(header))
                .toList();

        assertTrue(missingHeaders.isEmpty(), "Missing table columns: " + missingHeaders
                + "\nExpected: " + expected
                        + "\nActual: " + actual);

        System.out.println("All expected columns are properly shown\nTestcase Pass");
    }


    @And("User click Edit of dashboard in dashboard overview page")
    public void userClickEditOfDashboardInDashboardOverviewPage() throws InterruptedException {
        sleep();
        getDriver().findElement(By.xpath("//app-dashboard-view-page//app-button//span[text()='Edit']")).click();

    }

    @And("User click in display columns dropdown in report table {string}")
    public void userClickInDisplayColumnsDropdownInReportTable(String columnName) throws InterruptedException {
        sleep();
        getDriver().findElement(By.xpath("//li[@aria-label='" + columnName + "']")).click();
    }
}
