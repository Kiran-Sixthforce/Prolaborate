package org.test.prolaborate.stepDefinitions.accessPermission;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.List;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.sleep;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class SingleAccessSteps extends BaseSteps {

    public static List<String> artifacts = null;


    @Then("Validate single access help icon mouseover text {string}")
    public void validateSingleAccessHelpIconMouseoverTextMessageRow(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement helpIconOfCustomizedAccess = getDriver().findElement(By.xpath("//label[text()='Single Access']//following::app-helpicon"));
        mouseHover(helpIconOfCustomizedAccess);
        String tooltipMessage = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println(tooltipMessage);
        assertEquals(tooltipMessage, "Single access for everyone in the repository");
    }

    @Then("Validate select field shown all access by default {string}")
    public void validate_select_field_shown_all_access_by_default_row(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expected = new ArrayList<>();
        expected.add("Read");
        expected.add("Write");
        expected.add("Collaborate");
        List<String> actual = new ArrayList<>();
        List<WebElement> elements = getDriver().findElements(By.xpath("//ng-select//span//span[text()]"));
        for (WebElement element : elements) {
            String text = element.getText();
            actual.add(text);
        }
        assertEquals(actual, expected);
    }

    @Then("Validate apply button show properly")
    public void validate_apply_button_show_properly_row() {
        waitForCommonLoader();
        boolean displayed = getDriver().findElement(By.xpath("//span[text()='Apply']")).isDisplayed();
        assertTrue(displayed);
    }

    @And("Note the artifacts under the sections")
    public void noteTheArtifactsUnderTheSections() {
        waitForCommonLoader();
        List<WebElement> browser = getDriver().findElements(By.xpath("//div//td//span//span//span"));
        artifacts = new ArrayList<>();
        for (WebElement webElement : browser) {
            artifacts.add(webElement.getText());
        }
        System.out.println(artifacts);
    }

    @Then("Read check box should be selected and Disable by default")
    public void readCheckBoxShouldBeSelectedAndDisableByDefault() {
       waitForCommonLoader();
        accessPermissionPage().openPermissionSelectorDropdown();
        WebElement read = getDriver().findElement(By.id("item-0"));
        System.out.println("Read isselected - " + read.isSelected());
        System.out.println("Read isDisabled - " + read.isEnabled());
        assertTrue(read.isSelected() && !read.isEnabled());
    }
}
