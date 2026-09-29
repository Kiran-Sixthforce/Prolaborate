package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class BurgerMenuSteps extends BaseSteps {

    @When("User click on burger menu")
    public void user_click_on_burger_menu() {
        waitForAppReady();
        waitForClickable(By.xpath("//*[@id='dropdownManual']")).click();
    }

    /**
     * @param option menu option
     * @param under  Header section
     */
    @And("^User click on the \"([^\"]*)\" option under (Repository Configuration|Portal Settings|License Configuration)$")
    public void userClickOnTheOptionUnderMenu(String option, String under) {

        waitForAppReady();

        WebElement sectionLocator = waitUntilVisible(By.xpath("//strong[@id='dropdownManual']//following::h4[normalize-space(text())='" + under + "']/../.."));
        WebElement optionLocator = sectionLocator.findElement(By.xpath(".//a/div[normalize-space(text())='" + option + "']"));
        optionLocator.click();
    }
}
