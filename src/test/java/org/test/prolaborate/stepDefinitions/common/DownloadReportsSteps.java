package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

import java.time.Duration;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class DownloadReportsSteps extends BaseSteps {

    @And("User initiates report download with file name {string}")
    public void userInitiatesReportDownloadWithFileName(String reportName) {
        By locator = By.xpath("//span[contains(@class,'dwnload-excel')]");
        WaitUtils.waitForClickable(locator).click();
        sleep();
        getDriver().findElement(By.xpath("//input[@placeholder='Enter a suitable file name']")).sendKeys(reportName);
        getDriver().findElement(By.xpath("//button//span[text()='Download']")).click();
    }

    @And("User downloads the completed report {string}")
    public void userDownloadsTheCompletedReport(String reportName) {

        By statusLocator = By.xpath("//td[normalize-space()='" + reportName + "']/following-sibling::td[3]");
        By downloadBtnLocator = By.xpath("//td[normalize-space()='" + reportName + "']/following-sibling::td//span[text()='Download']");
        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofMinutes(5));

        wait.until(driver -> {
            driver.navigate().refresh();
            String statusText = driver.findElement(statusLocator).getText().trim();
            return statusText.equalsIgnoreCase("Completed");
        });

        WaitUtils.waitForClickable(downloadBtnLocator).click();
    }
}
