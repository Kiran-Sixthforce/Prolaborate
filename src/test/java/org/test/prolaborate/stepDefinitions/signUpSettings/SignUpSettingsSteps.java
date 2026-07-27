package org.test.prolaborate.stepDefinitions.signUpSettings;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.test.prolaborate.base.BaseSteps;
import org.testng.asserts.SoftAssert;

import java.time.Duration;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import static org.openqa.selenium.support.ui.ExpectedConditions.numberOfWindowsToBe;
import static org.testng.Assert.*;
import static prolaborate.base.BaseClass.getTitle;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class SignUpSettingsSteps extends BaseSteps  {


    SoftAssert softAssert;
    List<String> profiles ;


    @Then("It shown header font size is similar but font style of all the settings page is different")
    public void it_shown_header_font_size_is_similar_but_font_style_of_all_the_settings_page_is_different() {
        waitForAppReady();

        WebElement signUpHeader = getDriver().findElement(By.xpath("//h3//span[text()='Sign Up Settings']"));

        String fontSize = signUpHeader.getCssValue("font-size");
        String fontStyle = signUpHeader.getCssValue("font-family");
        System.out.println("Header Text: " + fontSize + " : " + fontStyle);

        assertEquals(fontSize, "24px", "Font Size is differ from expected\n TestCase Fail");
        assertEquals(fontStyle, "Arial", "Font Style is differ from expected\n TestCase Fail");
        System.out.println("Font Size and Style as per expected \nTestCase Pass");

    }

    @Then("It shown related setting notes {string}")
    public void it_shown_related_setting_notes(String expected) {
        waitForAppReady();
        WebElement noteContent = getDriver().findElement(By.xpath("//app-notes-block"));
        String content = noteContent.getText().trim();
        System.out.println("Sign Up Settings page Notes : " + content);
        assertEquals(content, expected, "Expected Note Content not Displayed\n TestCase Fail");
        System.out.println("Expected Note Content Displayed \nTestCase Pass");
    }

    @Then("Validate Access Control Profile select section should be Displayed {string}")
    public void validateAccessControlProfileSelectSectionShouldBeDisplayed(String testCase) {
        System.out.println(testCase);
        softAssert = new SoftAssert();
        waitForAppReady();
        WebElement headerOfProfileSelectingField = getDriver().findElement(By.xpath("//app-guest-signup-settings//h3"));
        String headerText = headerOfProfileSelectingField.getText().trim();
        System.out.println("Header Of Profile Selecting Field : " + headerText);
        softAssert.assertEquals(headerText, "Access Control Profile");
        WebElement dropdownSection = getDriver().findElement(By.xpath("//h3[text()='Access Control Profile']/following-sibling::div[contains(@class,'form-wrapper')]"));
        WebElement dropdownHeader = dropdownSection.findElement(By.xpath(".//label"));
        softAssert.assertEquals(dropdownHeader.getText().trim(), "Select Profile");
        WebElement helpIcon = dropdownHeader.findElement(By.xpath("./following-sibling::app-helpicon"));
        mouseHover(helpIcon);
        String tooltipMessage = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println(tooltipMessage);
        softAssert.assertEquals(tooltipMessage, "Choose Profile to configure default repository access and User Group membership");
        softAssert.assertAll();
        System.out.println("Expected Text Displayed \nTestCase Pass");

    }

    @Then("^Validate Sign Up Settings Button should be (Enable|Disable) \"([^\"]*)\"$")
    public void validateSignUpSettingsButtonShouldBeEnabled(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        String switchButtonEnable = getDriver().findElement(By.xpath("//app-switchbtn//label[normalize-space(text())='Enable']")).getAttribute("class");
        String switchButtonDisable = getDriver().findElement(By.xpath("//app-switchbtn//label[normalize-space(text())='Disable']")).getAttribute("class");
        assert switchButtonEnable != null;
        assert switchButtonDisable != null;
        if (action.equals("Enable")) {
            assertTrue(switchButtonEnable.endsWith("active"), "Button not Enabled\n TestCase Fail");
            assertFalse(switchButtonDisable.contains("active"), "Button not Enabled\n TestCase Fail");
        } else {
            assertFalse(switchButtonEnable.endsWith("active"), "Button not Enabled\n TestCase Fail");
            assertTrue(switchButtonDisable.contains("active"), "Button not Enabled\n TestCase Fail");
        }
        System.out.println("Button is Properly working\nTestCase Pass");
    }

    @Then("Validate proper page should be redirected when click Sign up Settings page Learn More {string}")
    public void validateProperPageShouldBeRedirectedWhenClickSignUpSettingsPageLearnMore(String testCase) {
        System.out.println(testCase);
        sleep(3000);
        softAssert = new SoftAssert();
        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(20));
        assertTrue(wait.until(numberOfWindowsToBe(2)), "New Tab is not opened");

        ArrayList<String> tabs = new ArrayList<>(getDriver().getWindowHandles());
        getDriver().switchTo().window(tabs.get(1));

        String pageTitle = getTitle();
        softAssert.assertEquals(pageTitle, "Sign Up for Prolaborate - Prolaborate");
        String pageHeader = getDriver().findElement(By.xpath("//h1[1]")).getText();
        softAssert.assertEquals(pageHeader, "Sign Up for Prolaborate", "Learn more ink is not properly redirected\n--->TestCase Fail<---");
        softAssert.assertAll();
        System.out.println("Learn more ink is properly redirected \n--->TestCase Pass<---");
    }

    @Then("Validate assigned profile should displayed in select profile dropdown field of sign up settings {string} {string}")
    public void validateAssignedProfileShouldDisplayedInSelectProfileDropdownFieldOfSignUpSettings(String expectedACP, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement dropdownField = getDriver().findElement(By.xpath("//label[normalize-space(text())='Select Profile']/following-sibling::app-select/ng-select"));
        WebElement value = dropdownField.findElement(By.xpath("./div/div"));
        assertEquals(value.getText(), expectedACP, "Assigned ACP is not shown\n--->TestCase Fail<---");
        System.out.println("Assigned ACP is shown\n--->TestCase Pass<---");
    }

    @Then("Validate proper confirmation message should displayed in discard window in Signup settings {string}")
    public void validateProperConfirmationMessageShouldDisplayedInDiscardWindowInSignupSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement confirmationMessage1 = getDriver().findElement(By.xpath("(//ngb-modal-window//div//p)[1]"));
        System.out.println(confirmationMessage1.getText());
        assertEquals(confirmationMessage1.getText().trim(), "The changes have not been saved yet! Would you like to discard the changes or go back and save?", "Proper warning message is not shown\n--->TestCase Fail<---");
        System.out.println("Proper warning message is shown\n--->TestCase Pass<---");

    }

    @Then("Validate if ACP name exceed maximum length it should warped {string}")
    public void validateIfACPNameExceedMaximumLengthItShouldWarped(String arg0) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement wrapped = getDriver().findElement(By.xpath("//ng-dropdown-panel//span[contains(.,'A paragraph')]"));
        int wrappedHeight = wrapped.getSize().getHeight();

        WebElement single = getDriver().findElement(By.xpath("//ng-dropdown-panel//span[contains(.,'TestACP')]"));
        int singleHeight = single.getSize().getHeight();

        System.out.println("Wrapped Height: " + wrappedHeight);
        System.out.println("Single-line Height: " + singleHeight);

        assertTrue(wrappedHeight > singleHeight, "Text is not Wrapped\nTestCase Fail");
        System.out.println("Text is wrapped\nTestCase Pass");

    }

    @Then("Validate select profile dropdown in sign up settings should be listed properly {string}")
    public void validateSelectProfileDropdownInSignUpSettingsShouldBeListedProperly(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> groups = getDriver().findElements(By.xpath("//ng-dropdown-panel//div[contains(@class,'ng-dropdown-panel-items')]//span[text()]"));
        List<String> actualList = new ArrayList<>();
        for (WebElement group : groups) {
            actualList.add(group.getText());
        }
        assertEquals(actualList, profiles, "Dropdown not Listed properly\n--->TestCase Fail<---");
        System.out.println("Dropdown Listed properly\n--->TestCase Pass<---");
    }

    @And("Note All the ACP")
    public void noteAllTheACP() {
        sleep();
        profiles = new ArrayList<>();
        List<WebElement> profileNames = getDriver().findElements(By.xpath("//table//tbody//td[1]"));
        for (WebElement profileName : profileNames) {
            profiles.add(profileName.getText().trim());
        }
        System.out.println(profiles);

    }
}




