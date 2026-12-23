package org.test.prolaborate.stepDefinitions.accessPermission;

import io.cucumber.datatable.DataTable;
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
import java.util.stream.Collectors;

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

        String expectedMessage = helpIconLabel.equals("Customized")
                ? "Customized access for users based on their roles or groups"
                : "Single access for everyone in the repository";

        WebElement helpIconOfCustomizedAccess = getDriver().findElement(By.xpath("//label[text()='"+helpIconLabel+" Access']//following::app-helpicon[1]"));
        mouseHover(helpIconOfCustomizedAccess);
        String tooltipMessage = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println(tooltipMessage);
        assertEquals(tooltipMessage, expectedMessage);
    }

    @Then("User or Group tab should be disabled before repository selection and enabled after repository selection")
    public void userOrGroupTabShouldBeDisabledBeforeRepositorySelectionAndEnabledAfterRepositorySelection() {
        waitForAppReady();
        waitForCommonLoader();

        By footer = By.xpath("//app-access-permissions//div[contains(@class,'table-footer')]");
        By repositoryNode = By.xpath("(//p-treenode//li//span[text()])[1]");

        String before = waitUntilVisible(footer).getAttribute("class");
        assertTrue(before.contains("disable"), "Should be disabled before selection");

        waitForClickable(repositoryNode).click(); //Select Repository Browser
        sleep();
        String after = getDriver().findElement(footer).getAttribute("class");

        assertFalse(after.contains("disable"),
                "User/Group tab should be enabled after repository selection");
    }

    @Then("^(Customized|Single) access permission dropdown should have \"([^\"]*)\" selected$")
    public void accessPermissionDropdownShouldHaveSelected(String type, String permissions) {
        waitForCommonLoader();

        By selected = By.xpath("//ng-select//span//span[text()]");
        waitUntilVisible(selected);

        List<String> expected = Arrays.asList(permissions.split("\\s*,\\s*"));
        List<String> actual = getDriver().findElements(selected).stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());

        assertEquals(actual, expected, type + " access default permissions are wrong");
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

    @Then("My Diagrams page should shown following diagrams:")
    public void myDiagramsPageShouldShownFollowingDiagrams(DataTable table) {
        waitForCommonLoader();
        By headers = By.cssSelector("app-diagrams-list-item h4");
        List<String> expectedDiagrams = table.asList();

        List<String> actualDiagrams = getDriver()
                .findElements(headers)
                .stream()
                .filter(WebElement::isDisplayed)
                .map(element -> element.getText().trim())
                .toList();

        assertEquals(actualDiagrams, expectedDiagrams, "Diagrams are not shown properly");
    }

    @Then("Validate the child artifacts of the selected package is not shown")
    public void validateTheChildArtifactsOfTheSelectedPackageIsNotShownRow() {
        waitForCommonLoader();
        int size = getDriver().findElements(By.xpath("//app-tree-repository//ul[@role='group']//p-treenode")).size();
        System.out.println("Total Elements actual -" + size);
        assertEquals(size, 0);
    }

    @Then("Repository browser section should shown error message")
    public void repositoryBrowserSectionShouldShownErrorMessage() {
        waitForAppReady();
        waitForCommonLoader();
        waitForLoaderWithin(By.cssSelector("app-repository-browser"));
        String repoBrowser = getDriver().findElement(By.tagName("app-repository-browser")).getText();
        assertTrue(repoBrowser.contains("Access Permissions are not configured"));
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