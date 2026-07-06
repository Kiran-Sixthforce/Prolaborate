package org.test.prolaborate.stepDefinitions.accessPermission;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.NoSuchElementException;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class CustomizedAccessSteps extends BaseSteps {

    public static int size;
    public static String selectedRepositoryBrowser;


    private static boolean isElementDisplayed(By locator) {
        WebElement element = WaitUtils.waitUntilVisible(locator);
        boolean displayed = element.isDisplayed();
        System.out.println("Read" + " operation accessed -- " + displayed);
        return displayed;
    }

    public static boolean accessVerification(@NonNull String action, String elementNameForRead) {

        try {
            switch (action) {
                case "Read":
                    return isElementDisplayed(By.xpath("//div[text()='" + elementNameForRead + "']"));

                case "Write":
                    By writeLocator = By.xpath("(//label[contains(text(),'Name')])[2]//following::input[1]");
                    if (getDriver().findElements(writeLocator).isEmpty()) {
                        return false;
                    }
                    waitUntilVisible(writeLocator)
                            .sendKeys("test");
                    System.out.println("Write operation accessed");
                    return true;
                case "Collaborate":

                    waitUntilVisible(By.xpath("(//app-property-window//app-button-theme//button)[1]")).click();

                    waitUntilVisible(By.xpath("//app-property-window-discussion//app-input//input")).click();
                    sleep();
                    By textArea = By.xpath("//div[@role='textbox']");

                    if (getDriver().findElements(textArea).isEmpty()) {
                        return false;
                    }
                    getDriver().findElement(textArea).sendKeys("test");
                    System.out.println("Collaborate operation on accessed");
                    return true;

                default:
                    System.out.println("Invalid option: " + action);
                    return false;
            }
        } catch (NoSuchElementException e) {
            return false;
        }

    }

    @Then("Validate user access with permissions {string}")
    public void validateUserAccessWithPermissions(@NonNull String accessList) {
        waitForAppReady();
        waitForCommonLoader();

        artifactsOverviewPage().clickArtifactsPropertiesButton();

        waitForCommonLoader();

        List<String> expectedAccess =
                Arrays.stream(accessList.split(","))
                        .map(String::trim)
                        .toList();

        List<String> allAccessTypes = Arrays.asList("Read", "Write", "Collaborate");

        for (String access : allAccessTypes) {
            boolean canAccess = accessVerification(access, "Actork");

            if (expectedAccess.contains(access)) {
                assertTrue(canAccess, access + " should be allowed but is not");
            } else {
                assertFalse(canAccess, access + " should NOT be allowed but is");
            }
        }
    }

    @Then("^(Customized|Single) Access should be selected$")
    public void accessPermissionShouldBeSelected(String radioButtonLable) {

        boolean radioButton = getDriver().findElement(By.id(radioButtonLable)).isSelected();
        assertTrue(radioButton);
    }

    @Then("Validate customized access help icon mouseover text {string}")
    public void validateCustomizedAccessHelpIconMouseoverTextMessageRow(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement helpIconOfCustomizedAccess = getDriver().findElement(By.xpath("//label[text()='Customized Access']//following::app-helpicon[1]"));
        mouseHover(helpIconOfCustomizedAccess);
        String tooltipMessage = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println(tooltipMessage);
        assertEquals(tooltipMessage, "Customized access for users based on their roles or groups");
    }

    @Then("Validate the user or group tap is disabled state until user choose repository browser {string}")
    public void validateTheUserOrGroupTapIsDisabledStateUntilUserChooseRepositoryBrowserRow(String testCase) {
        System.out.println(testCase);
        By tableFooterSection = By.xpath("//app-access-permissions//div[contains(@class,'table-footer')]");
        String before = getDriver().findElement(tableFooterSection).getAttribute("class");
        assert before != null;
        assertTrue(before.contains("disable"));
        getDriver().findElement(By.xpath("(//p-treenode//li//span[text()])[1]")).click(); //Select Repository Browser
        sleep();
        String after = getDriver().findElement(tableFooterSection).getAttribute("class");
        assert after != null;
        assertFalse(after.contains("disable"));
    }

    @Then("Validate the read and collaborate access is selected by default in customized access permission {string}")
    public void validateTheReadAndCollaborateAccessIsSelectedByDefaultInCustomizedAccessPermissionRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expected = new ArrayList<>();
        expected.add("Read");
        expected.add("Collaborate");
        List<String> actual = new ArrayList<>();
        List<WebElement> elements = getDriver().findElements(By.xpath("//ng-select//span//span[text()]"));
        for (WebElement element : elements) {
            String text = element.getText();
            actual.add(text);
        }
        assertEquals(actual, expected);
    }

    @Then("Validate the apply recursively toggle button is on by default {string}")
    public void validateTheApplyRecursivelyToggleButtonIsOnByDefaultRow(String testCase) {
        System.out.println(testCase);
        boolean undefined = getDriver().findElement(By.id("undefined")).isSelected();
        assertTrue(undefined);
    }

    @Then("Validate add button is shown properly {string}")
    public void validateAddButtonIsShownProperlyRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean displayed = getDriver().findElement(By.xpath("//app-access-permissions//span[text()='Add']")).isDisplayed();
        assertTrue(displayed);
    }

    @Then("{string} should be listed as having access to the selected artifact")
    public void shouldBeListedAsHavingAccessToTheSelectedArtifact(String expectedEntity) {
        sleep();
        List<String> accessEntities = new ArrayList<>();
        List<WebElement> accessEntitiesList = getDriver().findElements(By.xpath("(//app-access-permissions//table)[2]//p[1]"));
        for (WebElement accessEntity : accessEntitiesList) {
            accessEntities.add(accessEntity.getText());
        }
        assertTrue(accessEntities.contains(expectedEntity));
    }

    @Then("Repository browser section should shown {string}")
    public void repositoryBrowserSectionShouldShown(String expected) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement browser = waitUntilVisible(By.xpath("//span[@class='p-tree-node-label']"));
        assertEquals(browser.getText(), expected);
    }

    @Then("Validate my Diagrams shown properly")
    public void validateMyDiagramsShownProperlyRow() {
        waitForCommonLoader();
        String header = getDriver().findElement(By.tagName("h3")).getText();
        assertEquals(header, "My Diagrams");
    }

    @Then("Validate the child artifacts of the selected package is shown properly")
    public void validateTheChildArtifactsOfTheSelectedPackageIsShownProperlyRow() {
        waitForAppReady();
        waitForCommonLoader();

        waitUntilVisible(By.xpath("//app-tree-repository//li//p-treenode"));
        int actualCount = getDriver().findElements(By.xpath("//app-tree-repository//li//p-treenode")).size();
        System.out.println("Total Elements actual -" + actualCount);
        assertEquals(actualCount, size);

    }

    @Then("Validate the child artifacts of the selected package is not shown")
    public void validateTheChildArtifactsOfTheSelectedPackageIsNotShownRow() {
        waitForCommonLoader();
        int size = getDriver().findElements(By.xpath("//app-tree-repository//ul[@role='group']//p-treenode")).size();
        System.out.println("Total Elements actual -" + size);
        assertEquals(size, 0);
    }

    @Then("Validate the child artifacts of the selected package is shown properly based on parent package access")
    public void validateTheChildArtifactsOfTheSelectedPackageIsShownProperlyBasedOnParentPackageAccessRow() {
        waitForCommonLoader();
        int actualCount = getDriver()
                .findElements(By.xpath("//li[@aria-label='Local test package']//p-treenode"))
                .size();
        System.out.println("Total Elements actual -" + actualCount);
        assertEquals(actualCount,size);

    }

    @Then("User should not accessible inactive usergroup access {string}")
    public void userShouldNotAccessibleInactiveUsergroupAccessRow(String testCase) {
        System.out.println(testCase);
        sleep();
        String repoBrowser = getDriver().findElement(By.tagName("app-repository-browser")).getText();
        assertTrue(repoBrowser.contains("Access Permissions are not configured"));
    }

    @Then("Add element option should not visible to the user")
    public void addElementOptionShouldNotVisibleToTheUser() {
        waitForCommonLoader();
        sleep();
        int addElement = getDriver().findElements(By.xpath("//button[normalize-space()='Add Element']")).size();
        assertEquals(addElement,0);
    }

    @Then("Add element option should be visible to the user")
    public void addElementOptionShouldBeVisibleToTheUserRow() {
        waitForCommonLoader();
        sleep();
        int addElement = getDriver().findElements(By.xpath("//button[normalize-space()='Add Element']")).size();
        assertEquals(addElement,2);
    }

    @And("Select artifact in repository browser {string}")
    public void selectArtifactInRepositoryBrowser(String artifactName) {
        sleep();
        waitForClickable(By.xpath("//li[@role='treeitem' and @aria-label='" + artifactName + "']/div")).click();
        selectedRepositoryBrowser = artifactName;
    }

    @And("Note the artifacts under the selected package {string}")
    public void noteTheArtifactsUnderTheSelectedPackage(String packageName) {
        waitForAppReady();
        waitForCommonLoader();

        getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']//child::button")).click();
        sleep();
        size = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']//following::ul/p-treenode"))
                .size();
        System.out.println("Total Elements in expected -" + size);

    }

}
