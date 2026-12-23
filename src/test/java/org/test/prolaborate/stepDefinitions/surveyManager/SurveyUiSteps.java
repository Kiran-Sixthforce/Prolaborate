package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.List;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.isDisplayed;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForClickable;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

/**
 * Cross-cutting Survey UI steps — loaders, toast severity and localisation
 * (TC-SURV-N075, N076, N087).

 * These are one-off validations used by a single scenario each, so per the skill's Page Object
 * Design Rules the locators stay inline here rather than being promoted onto a page object.
 * The toast message itself is still asserted with the existing common step
 * {@code PB Alert message {string} should be displayed}; only the severity check is new.
 */
public class SurveyUiSteps extends BaseSteps {

    // --- Loading indicators (N075) ---

    /**
     * Asserts the app settles: the shared loader is gone and the survey content has rendered.
     * Only the "spinner disappears / content is ready" half of the testcase is automated —
     * asserting the spinner is visible mid-fetch is a race that produces a flaky test.
     */
    @Then("Loading spinner should disappear after data loads")
    public void loadingSpinnerShouldDisappearAfterDataLoads() {
        waitForCommonLoader();
        waitForAppReady();

        By spinner = By.cssSelector(".block-ui-wrapper, .loading-spinner, .spinner-border");
        assertFalse(isDisplayed(spinner),
                "A loading spinner is still displayed after the data finished loading");
    }

    // --- Toast severity (N076) ---

    @Then("PB Alert message {string} should be displayed with severity {string}")
    public void pbAlertMessageShouldBeDisplayedWithSeverity(String message, String severity) {
        By toast = By.xpath("//app-toast//*[contains(normalize-space(),\"" + message + "\")]"
                + "/ancestor-or-self::*[contains(@class,'toast')][1]");

        WebElement element = prolaborate.utils.WaitUtils.waitUntilVisible(toast);
        String cssClass = element.getAttribute("class");

        assertTrue(cssClass != null && cssClass.toLowerCase().contains(severity.toLowerCase()),
                "Toast '" + message + "' does not carry the '" + severity
                        + "' severity. Actual class: " + cssClass);
    }

    // --- Localisation (N087) ---

    @When("User change the application language to {string}")
    public void userChangeTheApplicationLanguageTo(String language) {
        waitForAppReady();
        waitForCommonLoader();
        topNavigationBar().clickProfileIcon();
        waitForClickable(By.xpath(
                "//*[self::a or self::button][contains(normalize-space(),'Language')"
                        + " or contains(normalize-space(),'My Profile')]")).click();
        waitForAppReady();

        waitForClickable(By.cssSelector("[data-test='language-dropdown'], .language-select")).click();
        waitForClickable(By.xpath("//*[self::span or self::div or self::option]"
                + "[normalize-space()='" + language + "']")).click();
        waitForAppReady();
        waitForCommonLoader();
    }

    /**
     * Asserts the Survey module labels are no longer the English source strings. The testcase
     * supplies no expected translations for the seven languages, so this checks that each named
     * English label has been replaced rather than comparing against a translation table.
     */
    @Then("Survey module labels should not be in English:")
    public void surveyModuleLabelsShouldNotBeInEnglish(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> englishLabels = table.asList();
        String pageText = getDriver().findElement(By.tagName("body")).getText();

        for (String label : englishLabels) {
            assertFalse(pageText.contains(label),
                    "English label '" + label + "' is still rendered after switching language");
        }
    }

    @Then("Page layout direction should be {string}")
    public void pageLayoutDirectionShouldBe(String expected) {
        waitForAppReady();
        String direction = getDriver().findElement(By.tagName("html")).getAttribute("dir");
        if (direction == null || direction.trim().isEmpty()) {
            direction = getDriver().findElement(By.tagName("body")).getAttribute("dir");
        }
        assertEquals(direction == null ? "" : direction.trim(), expected,
                "Page layout direction mismatch");
    }
}
