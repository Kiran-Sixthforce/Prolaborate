package org.test.prolaborate.stepDefinitions.typesOfWidgets;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class ImageWidgetSteps {

    @Then("User can unable to upload the image")
    public void userCanUnableToUploadTheImage() {
        waitForAppReady();
        waitForCommonLoader();
        WebElement errorMessage = getDriver().findElement(By.xpath("//label[normalize-space()='Upload Image']/following::span[normalize-space()='Invalid image file format']"));
        assertTrue(errorMessage.isDisplayed(), "User can able to upload the image, but should not able to upload the image");
    }


    @Then("Validate the image {string} configured successfully")
    public void validateTheImageConfiguredSuccessfully(String imgFile) {
        waitForCommonLoader();
        WebElement Image = getDriver().findElement(By.xpath("//img[@name='" + imgFile + "' and contains(@class,'img-fluid')]"));
        assertTrue(Image.isDisplayed(), "Image is not uploaded");
    }

    @And("User click {string} widget in the dashboard view page")
    public void userClickWidget(String widgetName) {
        waitForCommonLoader();
        By widgetLink = By.xpath("//gridster-item[.//*[contains(@class,'widget-title') and normalize-space()='" + widgetName + "']]//app-dashboard-widget-view//div[contains(@class,'widget-content')]//a[@href]");
        WebElement link = waitForClickable(widgetLink);
        link.click();
    }

    @Then("Validate the uploaded image and added link in the edit view")
    public void validateTheUploadedImageAndAddedLinkInTheEditView() {
        waitForCommonLoader();
        By uploadedImageLocator = By.xpath("//label[contains(., 'Uploaded file:')]//span[normalize-space(.)='test.png']");

        WebElement uploadedImage = getDriver().findElement(uploadedImageLocator);
        assertTrue(uploadedImage.isDisplayed(), "Uploaded image filename is not displayed in edit view");

        String link = getDriver().findElement(By.xpath("//label[normalize-space(.)='Link']/following::input[@type='text'][1]")).getAttribute("value").trim();
        assertEquals(link,"https://sparxsystems.com/prolaborate/resources/v4/documentation/add-repositories" ,"Added Link is not displayed in the edit view");
    }

    @Then("User not able to insert the image using image URL alone")
    public void userNotAbleToInsertTheImageUsingImageURLAlone() {
        waitForAppReady();
        waitForCommonLoader();
        WebElement errorMessage = getDriver().findElement(By.xpath("//label[text()='Upload Image']/following::span[normalize-space()='No image chosen for upload']"));
        assertTrue(errorMessage.isDisplayed(), "User can able to insert the image using image URL alone");
    }
}
