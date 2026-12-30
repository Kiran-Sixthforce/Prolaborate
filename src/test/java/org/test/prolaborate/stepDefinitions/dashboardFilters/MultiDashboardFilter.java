package org.test.prolaborate.stepDefinitions.dashboardFilters;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.List;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class MultiDashboardFilter extends BaseSteps {

    private int visibleChipCountBefore;
    private int hiddenChipCountBefore;

    By panelLocator = By.xpath("//app-dashboard-filter-panel");
    By chipsBarLocator = By.xpath("//app-dashboard-filter-chips");

    @And("User click on filter panel close button")
    public void userClickOnFilterPanelCloseButton() {

        WebElement panel = waitUntilVisible(panelLocator);
        waitForClickable(By.xpath(".//button[@aria-label='Close']"));

        WebElement closeBtn = panel.findElement(
                By.xpath(".//button[@aria-label='Close']"));
        closeBtn.click();
    }

    @Then("Filter button tooltip should be {string}")
    public void filterButtonTooltipShouldBe(String expectedMessage) {

        waitForAppReady();
        waitForCommonLoader();

        WebElement addFilterDropdown = getDriver().findElement(By.xpath("//button[normalize-space()='Filters']"));
        mouseHover(addFilterDropdown);
        sleep();
        String tooltipMessage = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        assertEquals(tooltipMessage, expectedMessage);
    }

    @Then("Empty state should be shown when no stereotype is selected")
    public void emptyStateShouldBeShownWhenNoStereotypeIsSelected() {
        WebElement panel = waitUntilVisible(panelLocator);

        // Empty state message
        WebElement emptyMessage = panel.findElement(
                By.xpath(".//*[contains(text(),'Select a stereotype to begin filtering')]"));

        assertTrue(emptyMessage.isDisplayed(),
                "Empty state message not visible\n--->TestCase Fail<---");

    }

    @Then("Stereotype {string} should be selected by default in the Filter Panel")
    public void stereotypeShouldBeSelectedByDefaultInTheFilterPanel(String expectedText) {
        waitForAppReady();

        WebElement panel = waitUntilVisible(panelLocator);

        WebElement selectedStereotype = panel.findElement(
                By.xpath(".//div[@class='filter-panel-stereotype-section']/ng-select//div[contains(@class,'ng-value')]"));

        String actualText = selectedStereotype.getText().trim();

        assertEquals(actualText, expectedText,
                "Expected stereotype is not selected by default in Filter Panel\n--->TestCase Fail<---");
    }


    @Then("Filter button should be Disable")
    public void filterButtonShouldBeDisable() {
        waitForAppReady();
        waitForCommonLoader();

        WebElement filterButton = getDriver().findElement(By.xpath("//button[normalize-space()='Filters']"));
        assertTrue(filterButton.getAttribute("class").contains("disabled"), "DropDown is Not Displayed \n ---> TestCase Fail");
    }

    @Then("Confirmation modal should be displayed for changing stereotype")
    public void confirmationModalShouldBeDisplayedForChangingStereotype() {
        waitForAppReady();
        waitForCommonLoader();

        // Modal container
        WebElement modal = waitUntilVisible(By.xpath("//app-confirmdialog"));

        // Modal title
        WebElement title = modal.findElement(By.xpath(".//h4[normalize-space()='Change Stereotype']"));

        // Warning message
        WebElement warningMessage = modal.findElement(By.xpath(".//p[normalize-space()='Changing the stereotype will clear the existing filters from the panel. Do you wish to proceed?']"));

        // Buttons
        WebElement cancelButton = modal.findElement(By.xpath(".//button[normalize-space()='Cancel']"));

        WebElement continueButton = modal.findElement(By.xpath(".//button[normalize-space()='Continue']"));

        // Close icon
        WebElement closeIcon = modal.findElement(By.xpath(".//button[contains(@class,'close')]"));

        // Assertions
        assertTrue(title.isDisplayed(), "Change Stereotype title is not visible");

        assertTrue(warningMessage.isDisplayed(), "Warning message is not visible");

        assertTrue(cancelButton.isDisplayed(), "Cancel button is not visible");

        assertTrue(continueButton.isDisplayed(), "Continue button is not visible");

        assertTrue(closeIcon.isDisplayed(), "Close icon is not visible");
    }

    @Then("Confirmation modal should be displayed for Clear All")
    public void confirmationModalShouldBeDisplayedForClearAll() {
        waitForAppReady();
        waitForCommonLoader();

        // Modal container
        WebElement modal = waitUntilVisible(By.xpath("//app-confirmdialog"));

        // Modal title
        WebElement title = modal.findElement(By.xpath(".//h4[normalize-space()='Clear all filters?']"));

        // Warning message
        WebElement warningMessage = modal.findElement(By.xpath(".//p[normalize-space()='This will remove the selected stereotype and added filters from the panel. Do you wish to proceed?']"));

        // Buttons
        WebElement cancelButton = modal.findElement(By.xpath(".//button[normalize-space()='Cancel']"));

        WebElement continueButton = modal.findElement(By.xpath(".//button[normalize-space()='Confirm']"));

        // Close icon
        WebElement closeIcon = modal.findElement(By.xpath(".//button[contains(@class,'close')]"));

        // Assertions
        assertTrue(title.isDisplayed(), "Clear all title is not visible");

        assertTrue(warningMessage.isDisplayed(), "Warning message is not visible");

        assertTrue(cancelButton.isDisplayed(), "Cancel button is not visible");

        assertTrue(continueButton.isDisplayed(), "Confirm button is not visible");

        assertTrue(closeIcon.isDisplayed(), "Close icon is not visible");
    }

    @Then("Filter block should have all the appropriate fields")
    public void filterBlockShouldHaveAllTheAppropriateFields() {

        WebElement filterBlock = waitUntilVisible(By.xpath("//div[@class='filter-panel-rows']"));

        // Property dropdown
        WebElement propertyDropdown = filterBlock.findElement(
                By.xpath(".//label[normalize-space()='PROPERTY']/following::ng-select[1]"));

        // Condition dropdown
        WebElement conditionDropdown = filterBlock.findElement(
                By.xpath(".//label[normalize-space()='CONDITION']/following::ng-select[1]"));

        // Value field
        WebElement valueField = filterBlock.findElement(
                By.xpath(".//label[normalize-space()='VALUE']/following::input[1]"));

        // Close icon
        WebElement closeIcon = filterBlock.findElement(
                By.xpath(".//button[@aria-label='Remove']"));

        // Assertions
        assertTrue(filterBlock.isDisplayed(),
                "Filter block container not visible");

        assertTrue(propertyDropdown.isDisplayed(),
                "Property dropdown not visible");

        assertTrue(conditionDropdown.isDisplayed(),
                "Condition dropdown not visible");

        assertTrue(valueField.isDisplayed(),
                "Value field not visible");

        assertTrue(closeIcon.isDisplayed(),
                "Filter block close icon not visible");
    }

    @Then("^Add Filter button should be (disabled|enabled)$")
    public void addFilterButtonShouldBeDisabled(String expectedState) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement panel = waitUntilVisible(panelLocator);

        WebElement addFilterButton = panel.findElement(
                By.xpath(".//button[contains(normalize-space(),'Add Filter')]")
        );

        String buttonClass = addFilterButton.getAttribute("class");

        assertNotNull(buttonClass,
                "Unable to get Add Filter button class\n--->TestCase Fail<---");

        boolean isDisabled = buttonClass.contains("disabled");

        switch (expectedState.toLowerCase()) {

            case "disabled" ->
                    assertTrue(isDisabled,
                            "Add Filter button is enabled\n--->TestCase Fail<---");

            case "enabled" ->
                    assertFalse(isDisabled,
                            "Add Filter button is disabled\n--->TestCase Fail<---");

            default ->
                    fail("Invalid expected state : " + expectedState);
        }
    }

    @Then("Only one filter row should remain expanded")
    public void onlyOneFilterRowShouldRemainExpanded() {

        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> expandedRows = getDriver().findElements(
                By.xpath("//div[@class='filter-panel-rows']/child::div[contains(@class,'expanded')]")
        );

        assertEquals(expandedRows.size(), 1,
                "More than one filter row is expanded\n--->TestCase Fail<---");

        WebElement secondRow = getDriver().findElement(
                By.xpath("//div[@class='filter-panel-rows']/child::div[2]")
        );
        secondRow.click();

        assertTrue(secondRow.getAttribute("class").contains("expanded"),
                "Row 2 is not expanded\n--->TestCase Fail<---");

        WebElement firstRow = getDriver().findElement(
                By.xpath("//div[@class='filter-panel-rows']/child::div[1]")
        );

        WebElement thirdRow = getDriver().findElement(
                By.xpath("//div[@class='filter-panel-rows']/child::div[3]")
        );

        assertFalse(firstRow.getAttribute("class").contains("expanded"),
                "Row 1 is expanded\n--->TestCase Fail<---");

        assertFalse(thirdRow.getAttribute("class").contains("expanded"),
                "Row 3 is expanded\n--->TestCase Fail<---");
    }

    @Then("Collapsed filter row summary displays Property, Condition, and Value")
    public void collapsedFilterRowSummaryDisplaysPropertyConditionAndValue() {

        waitForAppReady();
        waitForCommonLoader();

        WebElement collapsedRow = getDriver().findElement(By.xpath("//div[contains(@class,'filter-row-collapsed')]"));

        WebElement property = collapsedRow.findElement(By.xpath(".//span[contains(@class,'filter-row-summary-prop')]"));

        WebElement condition = collapsedRow.findElement(By.xpath(".//span[contains(@class,'filter-row-summary-cond')]"));

        WebElement value = collapsedRow.findElement(By.xpath(".//span[contains(@class,'filter-row-summary-val')]"));

        // Validate texts are displayed
        assertTrue(property.isDisplayed(), "Property is not displayed\n--->TestCase Fail<---");

        assertTrue(condition.isDisplayed(), "Condition is not displayed\n--->TestCase Fail<---");

        assertTrue(value.isDisplayed(), "Value is not displayed\n--->TestCase Fail<---");

        // Validate texts are not empty
        assertFalse(property.getText().trim().isEmpty(), "Property text is empty\n--->TestCase Fail<---");

        assertFalse(condition.getText().trim().isEmpty(), "Condition text is empty\n--->TestCase Fail<---");

        assertFalse(value.getText().trim().isEmpty(), "Value text is empty\n--->TestCase Fail<---");

        // Optional style validations
        String propertyFontWeight = property.getCssValue("font-weight");
        assertTrue(propertyFontWeight.equals("700") || propertyFontWeight.equals("bold"),
                "Property text is not bold\n--->TestCase Fail<---"
        );

        String conditionOpacity = condition.getCssValue("opacity");
        System.out.println("Condition Opacity : " + conditionOpacity);

        String valueClass = value.getAttribute("class");
        assertTrue(valueClass.contains("val"),
                "Value token style is not applied\n--->TestCase Fail<---");
    }

    @Then("The long collapsed-row value is truncated with ellipsis and displays tooltip on hover")
    public void theLongCollapsedRowValueIsTruncatedWithEllipsisAndDisplaysTooltipOnHover() {

        waitForAppReady();
        waitForCommonLoader();

        // Summary row containing the truncated text
        WebElement summaryRow = waitUntilVisible(
                By.xpath("//div[contains(@class,'filter-row-summary')]")
        );

        // Value text element
        WebElement valueElement = waitUntilVisible(
                By.xpath("//span[contains(@class,'filter-row-summary-val')]")
        );

        // Validate value is displayed
        assertTrue(valueElement.isDisplayed(),
                "Collapsed value is not displayed\n--->TestCase Fail<---");

        // Validate CSS ellipsis styles
        assertEquals(
                summaryRow.getCssValue("text-overflow"),
                "ellipsis",
                "Ellipsis truncation is not applied\n--->TestCase Fail<---"
        );

        assertEquals(
                summaryRow.getCssValue("white-space"),
                "nowrap",
                "White-space nowrap is not applied\n--->TestCase Fail<---"
        );

        String overflow = summaryRow.getCssValue("overflow");

        assertTrue(
                overflow.equalsIgnoreCase("hidden")
                        || overflow.equalsIgnoreCase("clip"),
                "Overflow style is not applied properly\n--->TestCase Fail<---"
        );

        // Validate text is actually truncated
        JavascriptExecutor js = (JavascriptExecutor) getDriver();

        Long scrollWidth = ((Number) js.executeScript(
                "return arguments[0].scrollWidth;", summaryRow)).longValue();

        Long clientWidth = ((Number) js.executeScript(
                "return arguments[0].clientWidth;", summaryRow)).longValue();

        System.out.println("Scroll Width : " + scrollWidth);
        System.out.println("Client Width : " + clientWidth);

        assertTrue(
                scrollWidth > clientWidth,
                "Text is not visually truncated with ellipsis\n--->TestCase Fail<---"
        );

        String property = waitUntilVisible(
                By.xpath("//span[contains(@class,'filter-row-summary-prop')]"))
                .getText().trim();

        String condition = waitUntilVisible(
                By.xpath("//span[contains(@class,'filter-row-summary-cond')]"))
                .getText().trim();

        String value = waitUntilVisible(
                By.xpath("//span[contains(@class,'filter-row-summary-val')]"))
                .getText().trim();

        String expectedValue =
                property + " " + condition + " " + value;

        // Hover to display tooltip
        mouseHover(summaryRow);

        // Wait for tooltip to appear
        WebElement tooltip = waitUntilVisible(
                By.xpath("//ngb-tooltip-window")
        );

        String tooltipText = tooltip.getText().trim();

        System.out.println("Displayed Value : " + expectedValue);
        System.out.println("Tooltip Text    : " + tooltipText);

        // Validate tooltip
        assertFalse(
                tooltipText.isEmpty(),
                "Tooltip text is empty\n--->TestCase Fail<---"
        );

        assertEquals(
                tooltipText,
                expectedValue,
                "Tooltip text does not match the full value\n--->TestCase Fail<---"
        );
    }

    @Then("Collapsed filter row {int} should display summary {string}")
    public void collapsedFilterRowShouldDisplaySummary(int rowNum, String expectedText) {

        waitForAppReady();
        waitForCommonLoader();

        WebElement collapsedRow = getDriver().findElement(By.xpath("(//div[contains(@class,'filter-row-collapsed')])[" + rowNum + "]"));

        WebElement summary = collapsedRow.findElement(By.xpath(".//div[contains(@class,'filter-row-summary')]"));

        String actualText = summary.getText()
//                .replace("\n", " ")
//                .replaceAll("\\s+", " ")
                .trim();

        assertEquals(actualText, expectedText,
                "Collapsed row summary text mismatch\n--->TestCase Fail<---");
    }

    @Then("Filter row should be removed immediately")
    public void filterRowShouldBeRemovedImmediately() {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> rows = getDriver().findElements(
                By.xpath("//div[@class='filter-panel-rows']/child::div")
        );

        assertEquals(rows.size(), 1, "Filter row is still present\n--->TestCase Fail<---");
    }

    @Then("Add Filter button should be contains {string}")
    public void addFilterButtonShouldBeContains(String expected) {

        WebElement panel = waitUntilVisible(panelLocator);

        WebElement addFilterButton = panel.findElement(By.xpath(".//button[contains(normalize-space(),'Add Filter')]"));

        assertTrue(addFilterButton.getText().contains(expected), "Add Filter count incorrect");
    }

    @Then("Applied filter chip {int} should display {string}")
    public void appliedFilterChipShouldDisplay(int chipNum, String expectedText) {

        waitForAppReady();
        waitForCommonLoader();

        WebElement chip = getDriver().findElement(
                By.xpath("//span[contains(@class,'chips-bar-chip chips-bar-chip-filter')][" + chipNum + "]")
        );

        String actualText = chip.getText()
                .replace("\n", " ")
                .replaceAll("\\s+", " ")
                .trim();

        assertEquals(actualText, expectedText,
                "Applied filter chip text mismatch\n--->TestCase Fail<---");
    }

    @Then("Value MinMax input field should numeric type")
    public void valueMinMaxInputFieldShouldNumericType() {
        waitForAppReady();
        waitForCommonLoader();

        WebElement minInputField = waitUntilVisible(By.xpath("//label[normalize-space(text())='VALUE']/following::input[@placeholder='Min']"));
        WebElement maxInputField = waitUntilVisible(By.xpath("//label[normalize-space(text())='VALUE']/following::input[@placeholder='Max']"));

        assertEquals(minInputField.getAttribute("type"),"number");
        assertEquals(maxInputField.getAttribute("type"),"number");
    }

    @Then("^Apply button should (disabled|enabled) in Filter panel$")
    public void applyButtonShouldInFilterPanel(String expectedState) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement panel = waitUntilVisible(panelLocator);

        WebElement addFilterButton = panel.findElement(
                By.xpath(".//button[contains(normalize-space(),'Apply')]")
        );

        String buttonClass = addFilterButton.getAttribute("class");

        assertNotNull(buttonClass,
                "Unable to get Add Filter button class\n--->TestCase Fail<---");

        boolean isDisabled = buttonClass.contains("disabled");

        switch (expectedState.toLowerCase()) {

            case "disabled" ->
                    assertTrue(isDisabled,
                            "Add Filter button is enabled\n--->TestCase Fail<---");

            case "enabled" ->
                    assertFalse(isDisabled,
                            "Add Filter button is disabled\n--->TestCase Fail<---");

            default ->
                    fail("Invalid expected state : " + expectedState);
        }
    }

    @Then("Filters badge count should be {int}")
    public void filtersBadgeCountShouldBe(int expectedCount) {

        waitForAppReady();
        waitForCommonLoader();

        WebElement badge = getDriver().findElement(
                By.xpath("//button[contains(normalize-space(),'Filters')]/span[2]")
        );

        String actualCount = badge.getText().trim();

        assertEquals(
                actualCount,
                String.valueOf(expectedCount),
                "Filters badge count mismatch\n--->TestCase Fail<---"
        );
    }

    @Then("Dashboard filter should be read only mode")
    public void dashboardFilterShouldBeReadOnlyMode() {
        waitForAppReady();
        waitForCommonLoader();
        By guestFilterBanner = By.xpath("//div[contains(@class,'guest-filter-banner')]/span");
        String message = waitUntilVisible(guestFilterBanner).getText();

        assertEquals(message,"You're viewing a shared dashboard. Filters are read-only.");

    }

    @Then("Check if the +X more chip expands filter chips inline")
    public void checkIfMoreChipExpandsFilterChipsInline() {

        WebElement chipsBar = waitUntilVisible(chipsBarLocator);

        List <WebElement> beforeFilterCount = chipsBar.findElements(
                By.xpath("//span[@class='chips-bar-chip chips-bar-chip-filter']"));

        int beforeCount = beforeFilterCount.size();

        WebElement moreChip = chipsBar.findElement(
                By.xpath(".//span[contains(text(),'more')]"));

        assertTrue(moreChip.isDisplayed(), "'+X more' chip is not displayed");

        String moreChipText = moreChip.getText().trim();

        // Extract numeric value from "+6 more"
        int hiddenChipCount = Integer.parseInt(
                moreChipText.replaceAll("[^0-9]", ""));

        moreChip.click();

        List <WebElement> afterFilterCount = chipsBar.findElements(
                By.xpath("//span[@class='chips-bar-chip chips-bar-chip-filter']"));
        int afterCount = afterFilterCount.size();

        assertEquals(afterCount,
                beforeCount + hiddenChipCount,
                "Filter chips count is not expanded correctly");

        WebElement showLess = chipsBar.findElement(
                By.xpath(".//span[contains(text(),'Show less')]"));

        assertTrue(showLess.isDisplayed(),
                "'Show less' text is not displayed after expansion");
    }

    @Then("Check if the filter chips are collapsed when clicking Show less")
    public void checkIfFilterChipsCollapsed() {

        WebElement chipsBar = waitUntilVisible(chipsBarLocator);

        WebElement showLess = chipsBar.findElement(
                By.xpath(".//span[contains(text(),'Show less')]"));

        List <WebElement> beforeFilterCount = chipsBar.findElements(
                By.xpath("//span[@class='chips-bar-chip chips-bar-chip-filter']"));

        int beforeCount = beforeFilterCount.size();

        showLess.click();

        WebElement moreChip = chipsBar.findElement(
                By.xpath(".//span[contains(text(),'more')]"));

        assertTrue(moreChip.isDisplayed(),
                "Filter chips are not collapsed back");
        String moreChipText = moreChip.getText().trim();

        // Extract numeric value from "+6 more"
        int hiddenChipCount = Integer.parseInt(
                moreChipText.replaceAll("[^0-9]", ""));

        List <WebElement> afterFilterCount = chipsBar.findElements(
                By.xpath("//span[@class='chips-bar-chip chips-bar-chip-filter']"));
        int afterCount = afterFilterCount.size();

        assertEquals(beforeCount,
                afterCount + hiddenChipCount,
                "Filter chips count is not expanded correctly");

    }

    @Then("Stereotype chip only should shown")
    public void stereotypeChipOnlyShouldShown() {
        waitForAppReady();
        waitForCommonLoader();
        List<WebElement> appliedValues = getDriver().findElements(By.xpath("//app-dashboard-filter-chips//span[contains(@class,'chips-bar-chip chips-bar-chip')]"));
        assertEquals(appliedValues.size(), 1);
    }

    private int getVisibleFilterChipCount() {

        return getDriver().findElements(
                By.xpath("//app-dashboard-filter-chips//span[contains(@class,'chips-bar-chip chips-bar-chip') and not(contains(@class,'more'))]")
        ).size();
    }
    private int getHiddenFilterChipCount() {

        try {

            String text = getDriver().findElement(
                    By.xpath("//span[contains(@class,'chips-bar-chip chips-bar-chip') and (contains(@class,'more'))]")
            ).getText();

            return Integer.parseInt(
                    text.replace("+", "")
                            .replace("more", "")
                            .trim());

        } catch (Exception e) {
            return 0;
        }
    }

    @Then("User stores the current filter chip counts")
    public void storeCurrentFilterChipCounts() {

        visibleChipCountBefore = getVisibleFilterChipCount();
        hiddenChipCountBefore = getHiddenFilterChipCount();
    }

    @Then("The number of visible filter chips should decrease")
    public void verifyVisibleChipsDecreased() {
        waitForAppReady();
        sleep();

        int currentVisibleCount = getVisibleFilterChipCount();

        assertTrue(currentVisibleCount < visibleChipCountBefore,
                "Visible filter chip count did not decrease");
    }

    @Then("The +X more count should increase accordingly")
    public void verifyHiddenCountIncreased() {

        int currentHiddenCount = getHiddenFilterChipCount();

        assertTrue(
                currentHiddenCount > hiddenChipCountBefore,
                "Hidden filter count did not increase");
    }

    @When("User expands the Repository side panel")
    public void userExpandsTheRepositorySidePanel() {
        waitForAppReady();
        waitForCommonLoader();
        getDriver().findElement(By.xpath("//button[@aria-label='Toggle Repository Browser']")).click();
    }

    @Then("In dropdown list {string} option should disabled")
    public void inDropdownListOptionShouldDisabled(String option) {
        waitForAppReady();
        waitForCommonLoader();
        String aClass = getDriver().findElement(By.xpath("//ng-dropdown-panel//span[normalize-space()='" + option + "']/..")).getAttribute("class");
        System.out.println(aClass);
        assert aClass != null;
        assertTrue(aClass.contains("disabled"));
    }

    @Then("In dropdown list {string} option should enable")
    public void inDropdownListOptionShouldEnable(String option) {
        waitForAppReady();
        waitForCommonLoader();
        String aClass = getDriver().findElement(By.xpath("//ng-dropdown-panel//span[normalize-space()='" + option + "']/..")).getAttribute("class");
        assert aClass != null;
        assertFalse(aClass.contains("disabled"));
    }
}
