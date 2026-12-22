package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.Color;
import org.openqa.selenium.support.ui.Select;
import org.test.prolaborate.base.BaseSteps;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class PropertiesWindowSteps extends BaseSteps {

    @And("Update the element name {string} in Properties window")
    public void updateTheElementNameInPropertiesWindow(String updatedName) {
        WebElement nameInputField = getDriver().findElement(By.xpath("//app-basic-properties//label[normalize-space(text())='Name']/following-sibling::div//input"));
        nameInputField.clear();
        nameInputField.sendKeys(updatedName);
    }

    @And("Update the element tagged value demo {string} in Properties window")
    public void updateTheElementTaggedValueDemoInPropertiesWindow(String selectingValue) {
        WebElement nameInputField = getDriver().findElement(By.xpath("//app-basic-properties//label[normalize-space(text())='demo']/following-sibling::div//input"));
        nameInputField.click();
        getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='" + selectingValue + "']")).click();
    }

    @Then("In element overview page attribute value of {string} should be")
    public void inElementOverviewPageAttributeValueOfShouldBe(String attribute, DataTable table) {

        waitForAppReady();
        waitForCommonLoader();
        waitForLoaderWithin(By.xpath("//app-element-view-page"));

        List<String> expectedItems = table.asList(String.class).stream()
                .map(String::trim)
                .filter(item -> !item.isEmpty())
                .toList();

        List<WebElement> rows = getDriver().findElements(By.cssSelector(".element-prop-table tr"));

        boolean attributeFound = false;

        for (WebElement row : rows) {

            List<WebElement> labels = row.findElements(By.cssSelector("td:first-child label"));

            if (labels.isEmpty()) continue;

            String actualAttribute = labels.get(0).getText().trim();

            if (!actualAttribute.equalsIgnoreCase(attribute)) continue;

            WebElement valueCell = row.findElement(By.cssSelector("td:nth-child(2)"));

            // Handle color properties
            List<WebElement> colorElements = valueCell.findElements(
                    By.cssSelector("app-colorpicker input.color-pick")
            );

            List<String> actualItems;

            if (!colorElements.isEmpty()) {
                // Handle color properties
                actualItems = colorElements.stream()
                        .map(colorElement -> Color.fromString(
                                colorElement.getCssValue("background-color")
                        ).asHex())
                        .toList();

            } else {
                // Expand Show More if available
                List<WebElement> showMoreButtons = valueCell.findElements(
                        By.xpath(".//button[contains(normalize-space(), 'Show More')]")
                );

                if (!showMoreButtons.isEmpty()) {
                    showMoreButtons.get(0).click();

                    waitForAppReady();
                    waitForCommonLoader();
                }
                // Handle properties containing linked elements
                List<WebElement> links = valueCell.findElements(By.cssSelector("a"));

                if (!links.isEmpty()) {

                    actualItems = links.stream()
                            .map(WebElement::getText)
                            .map(String::trim)
                            .filter(item -> !item.isEmpty())
                            .toList();

                } else {

                    // Handle normal property values
                    String actualValue = valueCell.getText().trim();

                    actualItems = Arrays.stream(actualValue.split("\\R"))
                            .map(String::trim)
                            .filter(item -> !item.isEmpty())
                            .toList();
                }
            }

            List<String> comparisonExpected = expectedItems;

            if (attribute.toLowerCase().contains("date")) {
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");

                comparisonExpected = expectedItems.stream()
                        .map(item -> CommonUiSteps.resolveDate(item).format(formatter))
                        .toList();
            }

            List<String> sortedActual = actualItems.stream()
                    .sorted(String.CASE_INSENSITIVE_ORDER)
                    .toList();

            List<String> sortedExpected = comparisonExpected.stream()
                    .sorted(String.CASE_INSENSITIVE_ORDER)
                    .toList();

            assertEquals(sortedActual, sortedExpected, "Attribute value mismatch for: " + attribute);

            attributeFound = true;
            break;
        }

        assertTrue(attributeFound, "Attribute not found in element overview page: " + attribute);
    }

    @Then("In element overview page attribute value of {string} should be empty")
    public void inElementOverviewPageAttributeValueOfShouldBeEmpty(String attribute) {

        waitForAppReady();
        waitForCommonLoader();
        waitForLoaderWithin(By.xpath("//app-element-view-page"));

        List<WebElement> rows =
                getDriver().findElements(By.cssSelector(".element-prop-table tr"));

        boolean attributeFound = false;

        for (WebElement row : rows) {

            String name = row.findElement(By.cssSelector("td:first-child label")).getText().trim();

            if (name.equalsIgnoreCase(attribute)) {

                String actualValue = row.findElement(By.cssSelector("td:nth-child(2)")).getText();

                assertTrue(actualValue.isBlank(), "Expected attribute '" + attribute
                        + "' to be empty, but found: " + actualValue);

                attributeFound = true;
                break;
            }
        }

        assertTrue(attributeFound,
                "Attribute not found in element overview page: " + attribute);
    }

    @Then("Properties panel should be open {string}")
    public void propertiesPanelShouldBeOpen(String expectedHeader) {
        waitForAppReady();
        waitForCommonLoader();
        assertTrue(artifactPropertiesPage().isPropertiesPanelOpen(expectedHeader),
                "Properties panel should be open but is not displayed");
    }

    @Then("Properties panel should be closed {string}")
    public void propertiesPanelShouldBeClosed(String expectedHeader) {
        assertFalse(artifactPropertiesPage().isPropertiesPanelOpen(expectedHeader),
                "Properties panel should be closed but is still open");
    }

    @And("User select {string} from {string} dropdown in property window")
    public void userSelectFromDropdownInPropertyWindow(String value, String propertyName) {
        waitForAppReady();
        By dropdown = By.xpath(
                "//app-property-window//label[.//span[normalize-space()='" + propertyName + "'] " +
                        "or normalize-space()='" + propertyName + "']//following::span[@class='ng-arrow-wrapper'][1]");
        waitUntilVisible(dropdown);
        waitForClickable(dropdown).click();
        CommonUiSteps.selectFromDropdown(value);
    }

    @Then("Property window Alert message {string} should be displayed")
    public void propertyWindowAlertMessageShouldBeDisplayed(String expectedMessage) {

        String alert = waitUntilVisible(By.xpath("//app-property-window-alert//span")).getText().trim();

        assertEquals(alert, expectedMessage, "Unexpected alert message");
    }

    @And("User select {string} from dropdown in Properties window header")
    public void userSelectFromDropdownInPropertiesWindowHeader(String dropdownSelect) {
        waitForAppReady();
        waitForClickable(By.xpath(
                "//app-property-window//div[contains(@class,'property-title')]//ng-select")).click();
        waitForClickable(By.xpath(
                "//ng-dropdown-panel//span[text()='" + dropdownSelect + "']")).click();

    }

    @And("User clicks the target element {string} in traceability")
    public void clickTargetElementInTraceability(String targetElement) {

        waitForAppReady();
        waitForCommonLoader();

        By targetLocator = By.xpath(
                "//h4[normalize-space()='Traceability']" +
                        "/following-sibling::app-show-more//table" +
                        "//tr/td//a[normalize-space()='" + targetElement + "']"
        );

        WebElement element = waitUntilVisible(targetLocator);

        waitForClickable(element);
        element.click();

        waitForAppReady();
        waitForCommonLoader();
    }

    @And("User select the color {string} for {string} property in property window")
    public void userSelectColorInPropertyWindow(String color, String propertyName) {

        waitForAppReady();

        By colorPicker = By.xpath(
                "//app-property-window//label[.//span[normalize-space()='" +
                        propertyName + "'] or normalize-space()='" + propertyName +
                        "']//following::button[contains(@class,'color-pick-btn')][1]"
        );

        waitUntilVisible(colorPicker);
        waitForClickable(colorPicker).click();

        List<WebElement> presetColors = getDriver().findElements(
                By.xpath("//div[contains(@class,'preset-colors')]/div"));

        boolean colorFound = false;

        for (WebElement presetColor : presetColors) {

            String actualColor = Color.fromString(presetColor.getCssValue("background-color")).asHex();

            if (actualColor.equalsIgnoreCase(color)) {
                presetColor.click();
                colorFound = true;
                break;
            }
        }

        assertTrue(colorFound, "Color not found in preset colors: " + color);
    }

    @And("User click date {string} for {string} property in property window")
    public void userClickDateForPropertyInPropertyWindow(String date, String propertyName) {

        waitForAppReady();

        By datePicker = By.xpath(
                "//app-property-window//div[" +
                        "./label[.//span[normalize-space()='" + propertyName +
                        "'] or normalize-space()='" + propertyName + "']]" +
                        "/following-sibling::div[./app-date-picker]//button"
        );

        waitForClickable(datePicker).click();

        LocalDate selectedDate = CommonUiSteps.resolveDate(date);

        // Select required month
        WebElement monthDropdown = waitUntilVisible(
                By.cssSelector("ngb-datepicker select[aria-label='Select month']")
        );

        new Select(monthDropdown).selectByValue(
                String.valueOf(selectedDate.getMonthValue())
        );

        // Select required year
        WebElement yearDropdown = waitUntilVisible(
                By.cssSelector("ngb-datepicker select[aria-label='Select year']")
        );

        new Select(yearDropdown).selectByValue(
                String.valueOf(selectedDate.getYear())
        );

        // Select exact date
        String ariaLabel = selectedDate.format(
                DateTimeFormatter.ofPattern("EEEE, MMMM d, yyyy", Locale.ENGLISH)
        );

        By dateLocator = By.cssSelector(
                "ngb-datepicker div[role='gridcell'][aria-label='" + ariaLabel + "']"
        );

        waitForClickable(dateLocator).click();
    }

    @And("User enter {string} in {string} field in property window")
    public void userEnterInFieldInPropertyWindow(String value, String propertyName) {
        waitForAppReady();
        By field = By.xpath(
                "//app-property-window//div[./label[.//span[normalize-space()='"+propertyName+"'] " +
                        "or normalize-space()='"+propertyName+"']]" +
                        "/following-sibling::div//*[self::input or self::textarea]");
        waitUntilVisible(field).sendKeys(value);
    }
}
