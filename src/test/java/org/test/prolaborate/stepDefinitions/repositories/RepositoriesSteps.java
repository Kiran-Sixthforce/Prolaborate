package org.test.prolaborate.stepDefinitions.repositories;

import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;

import static org.testng.Assert.assertEquals;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class RepositoriesSteps {


    @Then("Proper Error Message {string} Appears for {string}")
    public void properErrorMessageAppearsFor(String expectedMessage, String fieldName) {

        waitForAppReady();
        waitForCommonLoader();

        By errorMessageLocator = By.xpath(
                "//label[normalize-space(text())='Repository Name *']/following-sibling::div[@class='form-error-msg']");

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(10));

        WebElement errorMessage = wait.until(ExpectedConditions.visibilityOfElementLocated(errorMessageLocator));

        String actualMessage = errorMessage.getText().trim();

        assertEquals(actualMessage, expectedMessage, "Incorrect error message displayed for '" + fieldName + "'");
    }
}