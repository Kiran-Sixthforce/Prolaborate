package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.Select;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.util.Locale;
import java.util.Objects;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class DashboardFilterPanelSteps extends BaseSteps {

    public static LocalDate selectedFromDate;
    public static LocalDate selectedToDate;

    @And("Select a Property Name in add filter model window {string}")
    public void selectAPropertyNameInAddFilterModelWindow(String propertyName) {
        sleep();
        getDriver().findElement(By.xpath("//app-dashboard-filter-panel//label[normalize-space()='PROPERTY']/following-sibling::ng-select")).click();//dropdown of Property Name
        sleep();
        getDriver().findElement(By.xpath("//ng-dropdown-panel//div[@role='option']//span[normalize-space()='" + propertyName + "']")).click();

    }

    @And("^(Enter|Select|Remove) the Filter Value in add filter model window \"([^\"]*)\"$")
    public void enterTheFilterValueInAddFilterModelWindow(String action, String inputValue) {
        sleep();
        By valueFieldLocator = By.xpath(
                "//label[normalize-space()='VALUE']/following-sibling::ng-select//input " +
                        "| " +
                        "//label[normalize-space()='VALUE']/following-sibling::app-inputtwowaybind//input"
        );
        switch (action) {
            case "Enter" -> {

                WebElement valueField = getDriver().findElement(valueFieldLocator);

                valueField.clear();
                valueField.sendKeys(inputValue);

                String type = valueField.getAttribute("type");

                // ng-select input needs ENTER
                if ("text".equalsIgnoreCase(type)) {
                    valueField.sendKeys(Keys.ENTER);
                }
            }
            case "Select", "Remove" -> {
                WebElement dropdownState = getDriver().findElement(By.xpath("//label[normalize-space()='VALUE']//following-sibling::ng-select"));
                WebElement dropdownButton = getDriver().findElement(By.xpath("//label[normalize-space()='VALUE']//following-sibling::ng-select//span[@class='ng-arrow-wrapper']"));
                String state = Objects.requireNonNull(dropdownState.getAttribute("class")).contains("opened") ? "Dropdown is open" : "Dropdown is closed";
                if (state.equals("Dropdown is closed")) {
                    dropdownButton.click();
                }
                sleep();
                getDriver().findElement(By.xpath("//ng-dropdown-panel//div[@role='option' and normalize-space()='" + inputValue + "']")).click();
            }
            default -> System.out.println("Undefined Action--------");
        }
        sleep();
    }

    @And("User click the applied filter chip edit icon")
    public void userClickTheAppliedFilterChipEditIcon() {
        waitForAppReady();
        waitForCommonLoader();

        By filterEditIcon = By.xpath("//button[@aria-label='Edit filters']");//value Edit button
        WaitUtils.waitForClickable(filterEditIcon);
        getDriver().findElement(filterEditIcon).click();
    }

    @And("Remove filter value {string} in Filter by Conditions window")
    public void removeFilterValueInFilterByConditionsWindow(String needTORemove) {
        sleep();
        getDriver().findElement(By.xpath("//span[normalize-space()='" + needTORemove + "']/preceding-sibling::span")).click();
    }

    @And("Select a Condition {string}")
    public void selectAMatchType(String condition) {
        getDriver().findElement(By.xpath("//label[normalize-space()='CONDITION']/following-sibling::ng-select//span[@class='ng-arrow-wrapper']")).click();//Match Type Dropdown
        getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='" + condition + "']")).click();
    }

    @And("^Select a (From|To) Date \"([^\"]*)\"$")
    public void selectDate(String action, String date) {

        waitForAppReady();
        waitForCommonLoader();

        LocalDate selectedDate;

        if ("Today".equalsIgnoreCase(date)) {
            selectedDate = LocalDate.now();
        } else if ("Tomorrow".equalsIgnoreCase(date)) {
            selectedDate = LocalDate.now().plusDays(1);
        } else if ("Yesterday".equalsIgnoreCase(date)) {
            selectedDate = LocalDate.now().minusDays(1);
        } else {
            selectedDate = LocalDate.parse(date,
                    DateTimeFormatter.ofPattern("dd/MMM/yyyy"));
        }

        // Store the selected date
        if ("From".equalsIgnoreCase(action)) {
            selectedFromDate = selectedDate;
        } else {
            selectedToDate = selectedDate;
        }

        String placeholder = action.equalsIgnoreCase("From") ? "1" : "2";

        waitForClickable(By.xpath("(//app-date-picker | //app-reactive-date-picker)[" + placeholder + "]"))
                .click();

        if ("Today".equalsIgnoreCase(date)) {
            waitForClickable(By.xpath("//div[contains(@class,'today')]//following::div[2]"))
                    .click();
            return;
        }

        if ("Tomorrow".equalsIgnoreCase(date)) {

            String ariaLabel = selectedDate.format(
                    DateTimeFormatter.ofPattern("EEEE, MMMM d, yyyy", Locale.ENGLISH));

            By tomorrowDate = By.xpath("//div[@aria-label='" + ariaLabel + "']");
            waitForClickable(tomorrowDate).click();
            return;
        }

        String day = String.valueOf(selectedDate.getDayOfMonth());
        String month = selectedDate.getMonth().getDisplayName(TextStyle.SHORT, Locale.ENGLISH);
        String year = String.valueOf(selectedDate.getYear());

        new Select(getDriver().findElement(By.xpath("//select[@title='Select year']")))
                .selectByVisibleText(year);

        new Select(getDriver().findElement(By.xpath("//select[@title='Select month']")))
                .selectByVisibleText(month);

        By dateSelect = By.xpath("//div[contains(@aria-label,'" + month + "')]/div[text()='" + day + "']");
        waitUntilVisible(dateSelect);
        waitForClickable(dateSelect).click();
    }

    @And("User expand filter row {int}")
    public void userExpandFilterRow(int rowNum) {

        WebElement filterRow = waitForClickable(By.xpath("//div[@class='filter-panel-rows']/child::div[" + rowNum + "]"));

        WebElement filterSummary = filterRow.findElement(By.xpath(".//span[contains(@class,'filter-row-summary-prop')]"));

        filterSummary.click();
    }

    @And("User Remove filter {int}")
    public void userRemoveFilter(int rowNum) {
        WebElement filterRow = waitForClickable(By.xpath("//div[@class='filter-panel-rows']/child::div[" + rowNum + "]"));
        WebElement filterRemoveIcon = filterRow.findElement(By.xpath(".//button[@aria-label='Remove']"));
        filterRemoveIcon.click();
    }

    @And("^Enter (Min|Max) value (\\d+) in filter block$")
    public void enterValueInFilterBlock(String field, int inputValue) {
        WebElement inputField = waitUntilVisible(By.xpath("//label[normalize-space(text())='VALUE']/following::input[@placeholder='" + field + "']"));
        inputField.sendKeys(String.valueOf(inputValue));
    }

    @And("User click remove icon of filter block {int}")
    public void userClickRemoveIconOfFilterBlock(int rowNum) {
        WebElement filterRow = waitForClickable(By.xpath("//div[@class='filter-panel-rows']/child::div[" + rowNum + "]"));
        WebElement removeIcon = filterRow.findElement(By.xpath(".//button[@aria-label='Remove']"));

        removeIcon.click();
    }
}
