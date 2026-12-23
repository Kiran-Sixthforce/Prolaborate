package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.When;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.Color;
import org.openqa.selenium.support.ui.Select;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.helpers.reports.ReportConfigurationHelper;
import prolaborate.utils.QueryReader;
import prolaborate.utils.WaitUtils;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static prolaborate.base.BaseClass.getTitle;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.*;
import static prolaborate.utils.WaitUtils.waitForAppReady;

public class WidgetConfigurationSteps extends BaseSteps {

    public static List<String> selectedColors;
    public static String separatorColor = null;
    public static String specificColor1;

    @And("User set color for specific data {string}")
    public void userSetColorForSpecificData(String specificName) {
        sleep();
        getDriver().findElement(By.xpath("//span[text()='ADD']")).click();
        getDriver().findElement(By.xpath("(//span[text()='ADD']/following::input)[1]")).sendKeys(specificName);
        getDriver().findElement(By.xpath("(//button[@class='color-pick-btn'])[1]")).click();//color pick field
        WebElement color = getDriver().findElement(By.xpath("//div[text()='Preset colors']/following-sibling::div/*[12]"));//select color
        String rgbValueOfColor = color.getCssValue("background-color");
        specificColor1 = Color.fromString(rgbValueOfColor).asHex();
        System.out.println("Specific Color 1 : " + specificColor1);
        color.click();

    }

    @And("User click on {string} widget")
    public void userClickOnWidget(String widget) {
        waitForCommonLoader();
        createDashboardPage().chooseWidget(widget);
    }

    @And("Enter the widget title {string}")
    public void enterTheWidgetTitle(String widgetTitle) {
        waitForAppReady();
        waitForCommonLoader();
        getDriver().findElement(By.xpath("//input[@placeholder='Give a title to the widget']")).sendKeys(widgetTitle);
    }

    @And("User close the choose report window")
    public void userCloseTheChooseReportWindow() {
        createDashboardPage().closeChooseReportWindow();
    }

    @When("User expand the {string}")
    public void user_expand_the(String packageName) {
        waitForAppReady();
        waitForCommonLoader();
        sleep();
        // Check whether a visible modal is available
        List<WebElement> modals = getDriver().findElements(By.xpath("//ngb-modal-window"));
        boolean isModalDisplayed = modals.stream().anyMatch(WebElement::isDisplayed);
        if (isModalDisplayed) {

            // Search only inside the visible modal
            WebElement  treeContainer = modals.stream()
                    .filter(WebElement::isDisplayed)
                    .reduce((first, second) -> second)
                    .orElseThrow()
                    .findElement(By.xpath(".//*[@aria-label='" + packageName + "']//button[1]"));
            scroll(treeContainer);
            treeContainer.click();
            return;
        }

        if (getTitle().equals("Dashboard - Prolaborate - Start Here | Prolaborate") || getTitle().equals("My Diagrams | Prolaborate")) {
            String repositoryBrowserContainer = getDriver().findElement(By.xpath("//div[contains(@class,'browser-container')]")).getAttribute("class");
            assert repositoryBrowserContainer != null;
            if (repositoryBrowserContainer.contains("invisible")) {
                getDriver().findElement(By.xpath("//button[@aria-label='Toggle Repository Browser']")).click();
            }
        }
        scroll(By.xpath("//*[@aria-label='" + packageName + "']//button[1]"));
        getDriver().findElement(By.xpath("//*[@aria-label='" + packageName + "']//button[1]")).click();//extend the package
    }

    @When("User select {string} from source selection")
    public void user_select_from_source_selection(String selectedSource) {
        waitForAppReady();
        waitForCommonLoader();

        String[] sources = selectedSource.split(",");

        for (String s : sources) {
            String artifactName = s.trim();
            By checkbox = By.xpath(
                    "//li[@aria-label='" + artifactName + "']//p-checkbox");
            scroll(checkbox);

            waitUntilVisible(checkbox);

            waitForClickable(checkbox).click();

            System.out.println("Selected source: " + artifactName);
        }


    }

    @And("User {string} fully qualified name")
    public void userFullyQualifiedName(String state) {
        sleep();
        System.out.println("Clicking for Fully Qualified Name toggle state : " + state);
        getDriver().findElement(By.id("stereotypeFqName")).click();
    }

    @And("User open {string} dropdown {int} in designer configuration level {int}")
    public void userOpenDropdownInDesignerConfigurationLevel(String dropdownName, int dropdownIndex, int level) {
        waitForAppReady();
        waitForCommonLoader();

        By locator;

        switch (level) {
            case 0 -> {
                if (dropdownName.contains("START DATE") || dropdownName.contains("END DATE")) {
                    locator = By.xpath("//label[text()='" + dropdownName + "']//following::span[@class='ng-arrow-wrapper'][" + dropdownIndex + "]");
                } else {
                    locator = By.xpath("//label[contains(.,'"+dropdownName+"')]//following::span[@class='ng-arrow-wrapper'][" + dropdownIndex + "]");
                }
            }
            case 1, 2, 3, 4, 5, 6, 7 ->
                    locator = By.xpath("//div[contains(@class,'level" + level + "')]/div[@class='form-body']/div//label[contains(.,'" + dropdownName + "')]//following::span[@class='ng-arrow-wrapper'][" + dropdownIndex + "]");

            default -> throw new IllegalStateException("Unexpected value: " + level);
        }
        waitForClickable(locator).click();

        waitForAppReady();
    }

    @And("User enter filter value for filter by property level {int} {string}")
    public void userEnterFilterValueForFilterByProperty(int level, String filterValue) {
        if (level == 1) {
            getDriver().findElement(By.xpath("(//input[@placeholder='Enter values'])[" + level + "]")).sendKeys(filterValue, Keys.ENTER);//filter value
        } else {
            getDriver().findElement(By.xpath("//input[@placeholder='Enter values']")).sendKeys(filterValue, Keys.ENTER);//filter value
        }

    }

    @And("User {string} fully qualified name level {int}")
    public void userFullyQualifiedNameLevel(String condition, int level) {
        sleep();
        WaitUtils.waitForLoaderToDisappear(By.cssSelector("div .loader"));
        switch (level) {
            case 1:
            case 0:
                getDriver().findElement(By.xpath("//input[@id='stereotypeFqName1' or @id='stereotypeFqName']")).click();
                System.out.println("Fully Qualified Name toggle is : " + condition);
                break;
            case 2:
                getDriver().findElement(By.id("connectorStereotypeFqName2")).click();
                System.out.println("Fully Qualified Name toggle is : " + condition);
                break;
            default:
                throw new IllegalStateException("Unexpected value: " + level);
        }
    }

    @And("Delete widget {string}")
    public void deleteWidget(String widgetName) {
        waitForAppReady();

        List<WebElement> inputs = getDriver().findElements(By.xpath("//input[@placeholder='Widget Title']"));

        for (WebElement input : inputs) {

            String value = input.getAttribute("value");

            if (widgetName.equals(value)) {

                WebElement widgetContainer = input.findElement(By.xpath("./ancestor::gridster-item"));

                WebElement deleteBtn = widgetContainer.findElement(
                        By.xpath("./app-dashboard-widget//div[contains(@class,'d-table-row')]//button[@aria-label='Delete']"));

                ((JavascriptExecutor) getDriver()).executeScript("arguments[0].scrollIntoView({block:'center'});", deleteBtn);

                deleteBtn.click();
                System.out.println("Clicked Delete for widget: " + widgetName);
                return;
            }
        }
        throw new RuntimeException(
                "Widget not found: " + widgetName
        );

    }

    @And("User close the retain and reset popup window")
    public void userCloseTheRetainAndResetPopupWindow() {
        getDriver().findElement(By.xpath("//h4[text()='Designer Configuration']//following-sibling::button")).click();
    }

    @And("User remove artifact from selected source {string}")
    public void userRemoveArtifactFromSelectedSource(String artifact) {
        sleep();
        getDriver().findElement(By.xpath(
                "//*[contains(@class,'badge-tag')][.//*[normalize-space()='"+artifact+"']]" +
                        "//fa-icon[.//*[@data-icon='xmark']]")).click();
    }

    @And("^User (ON|OFF) edit auto-generated query$")
    public void userEditAutoGeneratedQuery(String action) {
        System.out.println("Edit Auto Generated Query toggle is  : " + action);
        getDriver().findElement(By.id("chartEditAutoGeneratedQuery")).click();
    }

    @And("User (Checked|Unchecked) select all levels$")
    public void userSelectAllLevels(String checkBox) {
        waitForAppReady();

        WebElement selectAllLevels = getDriver().findElement(By.id("0"));

        boolean isCurrentlyChecked = selectAllLevels.isSelected();
        boolean shouldBeChecked = checkBox.equalsIgnoreCase("Checked");

        System.out.println(
                "Select all levels | Expected: " +
                        (shouldBeChecked ? "Checked" : "Unchecked") +
                        " | Actual: " +
                        (isCurrentlyChecked ? "Checked" : "Unchecked")
        );

        if (isCurrentlyChecked != shouldBeChecked) {
            selectAllLevels.click();
        }
    }

    @And("User click on configure of Widget {string}")
    public void userClickOnConfigureOfWidget(String widgetTitle) {

        waitUntilVisible(By.xpath("//input[@placeholder='Widget Title']"));

        List<String> widgets = new ArrayList<>();
        List<WebElement> numberOfWidgets = getDriver().findElements(By.xpath("//input[@placeholder='Widget Title']"));
        for (WebElement widget : numberOfWidgets) {
            widgets.add(widget.getAttribute("value"));
        }
        int positionOfWidget = widgets.indexOf(widgetTitle) + 1;

        waitForClickable(By.xpath("(//app-dashboard-widget-block)[" + positionOfWidget + "]/div/div[1]//button[@aria-label='Configure']")).click();

    }

    @And("User click on {string} in chart settings")
    public void userClickOnInChartSettings(String chartSettings) {
        getDriver().findElement(By.linkText(chartSettings)).click();
    }

    @And("User select the text color {string}")
    public void userSelectTheTextColor(String color) {
        sleep();
        getDriver().findElement(By.xpath("//button[@class='color-pick-btn']")).click();//color picker button
        List<WebElement> presetColors = getDriver().findElements(By.xpath("//div[contains(@class,'preset-colors')]/div"));
        for (WebElement presetColor : presetColors) {
            String style = Color.fromString(presetColor.getCssValue("background-color")).asHex();
            System.out.println(style);
            if (style.contains(color)) {
                presetColor.click();
                break;
            }
        }
    }

    @And("User choose separator color")
    public void userChooseSeparatorColor() {
        sleep();
        getDriver().findElement(By.xpath("//button[@class='color-pick-btn']")).click();//color picker button
        WebElement color = getDriver().findElement(By.xpath("//div[contains(@class,'preset-colors')]/div[4]"));
        separatorColor = Color.fromString(color.getCssValue("background-color")).asHex();
        System.out.println("Separator color: " + separatorColor);
        color.click();
    }

    @And("User click on chart configure icon")
    public void userClickOnChartConfigureIcon() {
        sleep();
        getDriver().findElement(By.xpath("(//span[text()=' CHART ']/following-sibling::span/app-button/button)[1]")).click();
    }

    @And("User add milestone {string} with name {string} and date {string}")
    public void userAddMilestoneWithNameAndDate(String milestone, String milestoneName, String miLessonDate) {
        getDriver().findElement(By.xpath("//button/span[text()='ADD']")).click();//milestone ADD button
        getDriver().findElement(By.xpath("(//input[@placeholder='Enter data...'])[" + milestone + "]")).sendKeys(milestoneName);
        getDriver().findElement(By.xpath("(//input[@placeholder='Date']/parent::div/following-sibling::div)[" + milestone + "]")).click();
        String[] split = miLessonDate.split("/");
        String day = split[0];
        String month = split[1];
        String year = split[2];
        Select yearSelect = new Select(getDriver().findElement(By.xpath("//select[@title='Select year']"))); // year select
        yearSelect.selectByVisibleText(year);
        Select monthSelect = new Select(getDriver().findElement(By.xpath("//select[@title='Select month']"))); // month select
        monthSelect.selectByVisibleText(month);
        getDriver().findElement(By.xpath("//div[contains(@aria-label,'" + month + "')]/div[text()='" + day + "']")).click();
    }

    @And("User change the color of milestone {string} as {string}")
    public void userChangeTheColorOfMilestoneAs(String milestone, String color) {
        getDriver().findElement(By.xpath("(//button[@class='color-pick-btn'])[" + milestone + "]")).click();//color picker button
        List<WebElement> presetColors = getDriver().findElements(By.xpath("//div[contains(@class,'preset-colors')]/div"));
        for (WebElement presetColor : presetColors) {
            String style = Color.fromString(presetColor.getCssValue("background-color")).asHex();
            System.out.println(style);
            if (style.contains(color)) {
                presetColor.click();
                break;
            }
        }
    }

    @And("User enter placeholder value of {string} is {string}")
    public void userEnterPlaceholderValueOfIs(String placeholderName, String placeholderValue) {
        waitForAppReady();
        WebElement placeholderValueField = getDriver().findElement(By.xpath("//span[contains(normalize-space(text()),'<#" + placeholderName + "#>')]/parent::div/following-sibling::div//input"));
        placeholderValueField.clear();
        placeholderValueField.sendKeys(placeholderValue);
    }

    @And("User delete milestone {string}")
    public void userDeleteMilestone(String milestone) {
        getDriver().findElement(By.xpath("(//app-button-clear[@class='ms-auto']//button)[" + milestone + "]")).click(); //delete milestone
    }

    @And("User select color range {string}")
    public void userSelectColorRange(String theme) {
        sleep();
        getDriver().findElement(By.xpath("//div[text()='" + theme + "']/following-sibling::div/*[1]//input")).click();
        List<WebElement> colors = getDriver().findElements(By.xpath("//div[text()='" + theme + "']/following-sibling::div/*[2]/*/*//*"));
        selectedColors = new ArrayList<>();
        for (WebElement color : colors) {
            String rgbValueOfColor = color.getCssValue("background-color");
            String hexValueOfColor = Color.fromString(rgbValueOfColor).asHex();
            selectedColors.add(hexValueOfColor);
        }
        System.out.println("Selected Color Range : " + selectedColors);
    }

    @And("User enter dependency mapping query {string}")
    public void userEnterDependencyMappingQuery(String keyName) {
        //choose file field
        String query = QueryReader.getQuery(keyName);
        System.out.println(query);
        assert query != null;
        getDriver().findElement(By.xpath("//textarea")).sendKeys(query);
    }

    @And("User find artifact from selected source {string}")
    public void userFindArtifactFromSelectedSource(String artifactName) {
        waitForCommonLoader();
        getDriver().findElement(By.xpath(
                "//*[contains(@class,'badge-tag')][.//*[normalize-space()='"+artifactName+"']]" +
                        "//fa-icon[.//*[@data-icon='eye']] | //app-create-review-step-two-right-section//fa-icon[@data-test-name='"+artifactName+"']")).click();//find icon
    }

    @And("User config level {int} Report with:")
    public void userConfigLevelReportWith(int level, @NonNull DataTable table) {
        sleep();
        Map<String, String> inputMap = table.asMap(String.class, String.class);
        ReportConfigurationHelper helper = new ReportConfigurationHelper();
        helper.configure(inputMap, level);
    }

    @And("User enter {string} in Text widget")
    public void userEnterInTextWidget(String content) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement textArea = waitUntilVisible(By.xpath("//div[@role='textbox']"));
        textArea.sendKeys(content);
    }

    @When("User uploads image {string} in Image Widget")
    public void userUploadsImageInImageWidget(String fileName) {

        waitForAppReady();
        waitForCommonLoader();

        // Build file path (keep your test files in resources/uploads/)
        String filePath = System.getProperty("user.dir")
                + "/src/test/resources/" + fileName;

        // Locate input[type='file']
        WebElement fileInput = getDriver().findElement(
                By.xpath("//input[@type='file']"));

        // Upload file
        fileInput.sendKeys(filePath);
    }
}
