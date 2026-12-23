package org.test.prolaborate.stepDefinitions.accessPermission;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.*;

public class CustomizedAccessSteps extends BaseSteps {

    public static int size;
    public static String selectedRepositoryBrowser;


    @Then("Validate user access with permissions {string}")
    public void validateUserAccessWithPermissions(@NonNull String accessList) {
        waitForAppReady();
        waitForCommonLoader();

        artifactPropertiesPage().clickProperties();
        waitForCommonLoader();

        List<String> expectedAccess = Arrays.stream(accessList.split(","))
                .map(String::trim)
                .toList();

        List<String> allAccessTypes = Arrays.asList("Read", "Write", "Collaborate");

        for (String access : allAccessTypes) {
            boolean canAccess = switch (access) {
                case "Read" -> artifactPropertiesPage().isReadAccessGranted("Actork");
                case "Write" -> artifactPropertiesPage().isWriteAccessGranted();
                case "Collaborate" -> artifactPropertiesPage().isCollaborateAccessGranted();
                default -> false;
            };

            if (expectedAccess.contains(access)) {
                assertTrue(canAccess, access + " should be allowed but is not");
            } else {
                assertFalse(canAccess, access + " should NOT be allowed but is");
            }
        }
    }

    @Then("^(Customized|Single) Access should be selected$")
    public void accessPermissionShouldBeSelected(String radioButtonLabel) {

        boolean radioButton = getDriver().findElement(By.id(radioButtonLabel)).isSelected();
        assertTrue(radioButton);
    }

    @Then("^(Customized|Single) access help icon mouseover text$")
    public void accessHelpIconMouseoverTextMessageRow(String helpIconLabel) {
        waitForCommonLoader();

        WebElement helpIconOfCustomizedAccess = getDriver().findElement(By.xpath("//label[text()='"+helpIconLabel+" Access']//following::app-helpicon[1]"));
        mouseHover(helpIconOfCustomizedAccess);
        String tooltipMessage = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println(tooltipMessage);
        assertEquals(tooltipMessage, "Customized access for users based on their roles or groups");
    }

    @Then("Validate the user or group tap is disabled state until user choose repository browser")
    public void validateTheUserOrGroupTapIsDisabledStateUntilUserChooseRepositoryBrowserRow() {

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

    @Then("Validate the read and collaborate access is selected by default in customized access permission")
    public void validateTheReadAndCollaborateAccessIsSelectedByDefaultInCustomizedAccessPermissionRow() {
        waitForCommonLoader();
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

    @Then("Validate the apply recursively toggle button is on by default")
    public void validateTheApplyRecursivelyToggleButtonIsOnByDefaultRow() {

        boolean undefined = getDriver().findElement(By.id("undefined")).isSelected();
        assertTrue(undefined);
    }

    @Then("Validate add button is shown properly")
    public void validateAddButtonIsShownProperlyRow() {
        waitForCommonLoader();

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

    @Then("{string} should not listed as having access to the selected artifact")
    public void shouldNotListedAsHavingAccessToTheSelectedArtifact(String expectedEntity) {
        sleep();
        List<String> accessEntities = new ArrayList<>();
        List<WebElement> accessEntitiesList = getDriver().findElements(By.xpath("(//app-access-permissions//table)[2]//p[1]"));
        for (WebElement accessEntity : accessEntitiesList) {
            accessEntities.add(accessEntity.getText());
        }
        assertFalse(accessEntities.contains(expectedEntity));
    }

    @Then("Repository browser section should shown {string}")
    public void repositoryBrowserSectionShouldShown(String expected) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expectedAccess = Arrays.stream(expected.split(","))
                .map(String::trim)
                .toList();

        waitUntilVisible(By.xpath("//span[@class='p-tree-node-label']"));

        List<WebElement> nodes = getDriver().findElements(By.xpath("//span[@class='p-tree-node-label']"));
        List<String> actual = nodes.stream()
                .map(e -> e.getText().trim())
                .sorted()
                .toList();

        assertEquals(actual, expectedAccess, "Nodes are not shown properly");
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
        assertEquals(actualCount, size);

    }

    @Then("Repository browser section should shown error message")
    public void repositoryBrowserSectionShouldShownErrorMessage() {
        waitForAppReady();
        waitForCommonLoader();
        waitForLoaderWithin(By.cssSelector("app-repository-browser"));
        String repoBrowser = getDriver().findElement(By.tagName("app-repository-browser")).getText();
        assertTrue(repoBrowser.contains("Access Permissions are not configured"));
    }

    @Then("Add element option should not visible to the user")
    public void addElementOptionShouldNotVisibleToTheUser() {
        waitForCommonLoader();
        sleep();
        int addElement = getDriver().findElements(By.xpath("//button[normalize-space()='Add Element']")).size();
        assertEquals(addElement, 0);
    }

    @Then("Add element option should be visible to the user")
    public void addElementOptionShouldBeVisibleToTheUserRow() {
        waitForCommonLoader();
        sleep();
        int addElement = getDriver().findElements(By.xpath("//button[normalize-space()='Add Element']")).size();
        assertEquals(addElement, 2);
    }

    @And("^(Select|Unselect) artifact in repository browser \"([^\"]*)\"$")
    public void selectOrUnselectArtifactInRepositoryBrowser(String action, String artifactName) {

        waitForAppReady();
        waitForCommonLoader();
        sleep();
        // Check whether a visible modal is available
        List<WebElement> modals = getDriver().findElements(By.xpath("//ngb-modal-window"));
        boolean isModalDisplayed = modals.stream().anyMatch(WebElement::isDisplayed);
        if (isModalDisplayed) {

            // Search only inside the visible modal
            WebElement  treeContainer = modals.stream()
                    .filter(WebElement::isDisplayed)
                    .reduce((first, second) -> second)
                    .orElseThrow()
                    .findElement(By.xpath(".//li[@role='treeitem' and @aria-label='" + artifactName + "']"));
            scroll(treeContainer);
            treeContainer.click();
            return;
        }

        WebElement artifact = getDriver().findElement(
                By.xpath("//li[@role='treeitem' and @aria-label='" + artifactName + "']"));

        boolean isSelected = "true".equalsIgnoreCase(artifact.getAttribute("aria-checked"));

        boolean shouldBeSelected = action.equalsIgnoreCase("Select");

        if (isSelected != shouldBeSelected) {
            try {
                WebElement checkbox = artifact.findElement(By.cssSelector("p-checkbox"));
                checkbox.click();
            } catch (NoSuchElementException e) {
                // Some artifacts may not contain a checkbox
                artifact.click();
            }
        }

        selectedRepositoryBrowser = shouldBeSelected ? artifactName : null;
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