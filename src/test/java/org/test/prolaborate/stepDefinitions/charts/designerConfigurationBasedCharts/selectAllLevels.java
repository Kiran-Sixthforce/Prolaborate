package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.java.PendingException;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.*;

public class selectAllLevels extends BaseSteps  {


    @Then("Validate the child package should not be selected {string} {string}")
    public void validateTheChildPackageShouldNotBeSelectedRow(String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> checkBoxs = new ArrayList<>();
        List<WebElement> childPackages = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li"));
        for (WebElement childPackage : childPackages) {
            String checkBox = childPackage.getAttribute("aria-checked");
            checkBoxs.add(checkBox);
        }
        System.out.println("Child packages check box sate : " + checkBoxs);
        boolean childPackageCheckBox = checkBoxs.contains("true");
        assertFalse(childPackageCheckBox, "Testcase Fail");
        

    }

    @Then("Validate the child elements should be selected {string} {string}")
    public void validateTheChildElementsShouldBeSelectedRow(String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> validationResults  = new ArrayList<>();
        List<WebElement> children = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']//li[@role='treeitem']"));
        for (WebElement child : children) {

            String childName = child.getAttribute("aria-label");
            System.out.println("Child Artifact Name : " + childName);

            String checkBox = child.getAttribute("aria-checked");
            System.out.println("Check box Status : " + checkBox);

            boolean isPackage = !child.findElements(By.xpath(".//*[contains(@class,'Package')]")).isEmpty();

            assert checkBox != null;
            boolean isValid;
            if (isPackage) {
                System.out.println("Child Artifact is Package\n");
                isValid = checkBox.equals("false");
            } else {
                System.out.println("Child Artifact is Element/Diagram\n");
                isValid = checkBox.equals("true");
            }
            validationResults .add(String.valueOf(isValid));
        }
        assertFalse(validationResults.contains("false"),"Children Package Selected or Children Element/Diagram Not Selected \nTestCase Fail");
        System.out.println("Children Elements/Diagram Only Selected\nTestCase Pass");
    }

    @Then("Validate the child elements should not be selected {string} {string}")
    public void validateTheChildElementsShouldNotBeSelectedRow(String elementName, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> checkBoxes = new ArrayList<>();
        scroll(By.xpath("//li[@aria-label='" + elementName + "']//button"));
        getDriver().findElement(By.xpath("//li[@aria-label='" + elementName + "']//button")).click();//expend the child element
        List<WebElement> children = getDriver().findElements(By.xpath("//li[@aria-label='" + elementName + "']/child::ul//li"));
        for (int i = 1; i <= children.size(); i++) {
            String checkBox = getDriver().findElement(By.xpath("(//li[@aria-label='" + elementName + "']/child::ul//li)[" + i + "]")).getAttribute("aria-checked");
            System.out.println("check box : " + checkBox);
            assert checkBox != null;
            boolean checkBoxSate = checkBox.equals("false");
            checkBoxes.add(String.valueOf(checkBoxSate));
        }
        System.out.println("Child elements of the child check box sate : " + checkBoxes);
        boolean childElementsCheckBox = checkBoxes.contains("true");
        assertTrue(childElementsCheckBox, "-->TestCase Failed<--\nSecond Level child elements are selected");
        System.out.println("-->TestCase pass<--\nSecond Level child elements are not selected");

    }

    @Then("Validate User should able to uncheck the elements individually {string} in {string} {string}")
    public void validateUserShouldAbleToUncheckTheElementsIndividuallyInRow(String elementName, String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li[@aria-label='" + elementName + "']")).click();
        List<String> checkBoxs = new ArrayList<>();
        List<WebElement> childs = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li"));
        for (WebElement child : childs) {
            String childElementName = child.getAttribute("aria-label");
            assert childElementName != null;
            boolean checkBoxSate;
            if (childElementName.equals(elementName)) {
                checkBoxSate = Objects.equals(child.getAttribute("aria-checked"), "false");
            } else {
                checkBoxSate = Objects.equals(child.getAttribute("aria-checked"), "true");
            }
            checkBoxs.add(String.valueOf(checkBoxSate));
        }
        System.out.println("child check box state is shown Properly : " + checkBoxs);
        boolean childElementsCheckBox = checkBoxs.contains("false");
        assertFalse(childElementsCheckBox, "-->TestCase Failed<--\nUser cannot remove child elements individually");
        System.out.println("-->TestCase pass<--\nUser can remove child elements individually");

    }

    @Then("Validate User should able to remove package and children when uncheck package {string} {string}")
    public void validateUserShouldAbleToRemovePackageAndChildrenWhenUncheckPackageRow(String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']/div")).click();
        List<String> checkBoxs = new ArrayList<>();
        List<WebElement> childs = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li"));
        for (WebElement child : childs) {
            boolean checkBoxSate = Objects.equals(child.getAttribute("aria-checked"), "false");
            checkBoxs.add(String.valueOf(checkBoxSate));
        }
        boolean packageSate = Objects.equals(getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']")).getAttribute("aria-checked"), "false");
        checkBoxs.add(String.valueOf(packageSate));
        System.out.println("Package and Child check boxes is unselected: " + checkBoxs);
        boolean packageAndElementsCheckBox = checkBoxs.contains("false");
        assertFalse(packageAndElementsCheckBox, "Testcase Fail");
        assertFalse(false, "-->TestCase Fail<--\nUser cannot remove package and child elements ");
        System.out.println("-->TestCase pass<--\nUser can remove package and child elements");

    }

    @Then("Validate the child elements and packages should be selected {string} {string}")
    public void validateTheChildElementsAndPackagesShouldBeSelectedRow(String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> checkBoxs = new ArrayList<>();
        List<WebElement> childs = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li"));
        for (int i = 1; i < childs.size(); i++) {
            String childName = getDriver().findElement(By.xpath("(//li[@aria-label='" + packageName + "']/child::ul//li)[" + i + "]")).getAttribute("aria-label");
            System.out.println("child name : " + childName);
            String checkBox = getDriver().findElement(By.xpath("(//li[@aria-label='" + packageName + "']/child::ul//li)[" + i + "]")).getAttribute("aria-checked");
            System.out.println("check box : " + checkBox);
            String childType = getDriver().findElement(By.xpath("(//li[@aria-label='" + packageName + "']/child::ul//li//span)[" + i + "]")).getAttribute("class");
            System.out.println("child type : " + childType);
            assert childType != null;
            assert checkBox != null;
            boolean checkBoxSate = checkBox.equals("true");
            checkBoxs.add(String.valueOf(checkBoxSate));
        }
        System.out.println("Child packages and elements check box sate : " + checkBoxs);
        boolean childArtifactsCheckBox = checkBoxs.contains("false");
        assertFalse(childArtifactsCheckBox, "-->TestCase Fail<--\nUser can select package and child elements ");
        System.out.println("-->TestCase pass<--\nUser cannot select package and child elements");

    }

    @Then("All level artifacts should be grayout {string}")
    public void allLevelArtifactsShouldBeGrayout(String artifactName) {

        waitForAppReady();
        waitForCommonLoader();

        WebElement parent = getDriver().findElement(
                By.xpath("//li[@role='treeitem' and @aria-label='" + artifactName + "']"));

        List<WebElement> allNodes = parent.findElements(By.xpath(".//li[@role='treeitem']"));

        for (WebElement node : allNodes) {

            String nodeName = node.getAttribute("aria-label");

            WebElement nodeContent = node.findElement(
                    By.xpath("./div[contains(@class,'p-tree-node-content')]"));

            String className = nodeContent.getAttribute("class");

            boolean isSelectable = className != null && className.contains("p-tree-node-selectable");

            System.out.println(
                    "Artifact: " + nodeName +
                            " | Selectable: " + isSelectable +
                            " | Grayout: " + !isSelectable
            );

            assertFalse(isSelectable, "Artifact is not grayed out: " + nodeName);
        }
    }

    @Then("Validate the user should not able to uncheck the child artifacts {string} {string}")
    public void validateTheUserShouldNotAbleToUncheckTheChildArtifactsRow(String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> artifacts = new ArrayList<>();
        try {
            getDriver().findElement(By.xpath("(//li[@aria-label='" + packageName + "']/following-sibling::ul//li")).click();
            artifacts.add("false");
            System.out.println("User can uncheck the child package");
        } catch (Exception e) {
            artifacts.add("true");
            System.out.println("User can't uncheck the child package");
        }
        try {
            getDriver().findElement(By.xpath("(//li[@aria-label='" + packageName + "']/child::ul//li")).click();
            artifacts.add("false");
            System.out.println("User can uncheck the child element");
        } catch (Exception e) {
            artifacts.add("true");
            System.out.println("User can't uncheck the child element");
        }
        boolean packageAndElement = artifacts.contains("false");
        assertFalse(packageAndElement, "-->TestCase Fail<--\nChild Package and elements are selectable");
        System.out.println("-->TestCase pass<--\nChild Package and elements are not selectable");

    }

    @Then("Validate the child element of the child element should be selected {string} {string}")
    public void validateTheChildElementOfTheChildElementShouldBeSelectedRow(String childElement, String testCase) {
        sleep();
        System.out.println(testCase);
        scroll(By.xpath("//li[@aria-label='" + childElement + "']//button"));
        getDriver().findElement(By.xpath("//li[@aria-label='" + childElement + "']//button")).click();//expend button
        String artifactState = getDriver().findElement(By.xpath("//li[@aria-label='" + childElement + "']/child::ul//li")).getAttribute("aria-checked");
        System.out.println(artifactState);
        assert artifactState != null;
        boolean artifactStatus = artifactState.contains("true");
        assertTrue(artifactStatus, "-->TestCase Fail<--\nChild element of the child element is not selected");
        System.out.println("-->TestCase pass<--\nChild element of the child element is selected");

    }

//    @Then("Validate all the hierarchical parent artifacts should be disabled {string} {string}")
//    public void validateAllTheHierarchicalParentArtifactsShouldBeDisabledRow(String elementName, String testCase) {
//        sleep();
//        System.out.println(testCase);
//        System.out.println("Selected element is : " + elementName);
//        List<String> parentArtifacts = new ArrayList<>();
//        List<String> parentElements = new ArrayList<>(Arrays.asList("Customer Management", "ApplicationComponents", "ApplicationComponents", "Application Repository", "Application Domain", "Charts2", "Enterprise Architecture Model"));
//        System.out.println("Parent artifacts are : " + parentElements);
//        for (String parentElement : parentElements) {
//            String aClassValueOfParentArtifact = getDriver().findElement(By.xpath("//li[@aria-label='" + parentElement + "']")).getAttribute("class");
//            assert aClassValueOfParentArtifact != null;
//            boolean unSelectable = !aClassValueOfParentArtifact.contains("selectable");
//            parentArtifacts.add(String.valueOf(unSelectable));
//        }
//        boolean artifactStatus = !parentArtifacts.contains("false");
//        assertTrue(artifactStatus, "-->TestCase Fail<--\nHierarchical parents of selected elemnet is not disabled");
//        System.out.println("-->TestCase pass<--\nHierarchical parents of selected elemnet is disabled");
//
//    }

    @Then("All the hierarchical parent artifacts should be disabled {string}")
    public void allTheHierarchicalParentArtifactsShouldBeDisabledRow(String elementName) {

        waitForAppReady();
        waitForCommonLoader();

        System.out.println("Selected element: " + elementName);

        // Find the selected artifact
        WebElement selectedElement = getDriver().findElement(
                By.xpath("//li[@role='treeitem' and " +
                        "@aria-label='" + elementName + "' and @aria-checked='true']"));

        // Get only the actual hierarchical parents
        List<WebElement> parentArtifacts = selectedElement.findElements(
                By.xpath("ancestor::li[@role='treeitem']"));

        System.out.println("Hierarchical parent count: " + parentArtifacts.size());

        for (WebElement parent : parentArtifacts) {

            String parentName = parent.getAttribute("aria-label");

            WebElement parentContent = parent.findElement(
                    By.xpath("./div[contains(@class,'p-tree-node-content')]"));

            String classValue = parentContent.getAttribute("class");

            boolean isDisabled = classValue == null || !classValue.contains("p-tree-node-selectable");

            System.out.printf(
                    "Parent: %-30s | Disabled: %s%n",
                    parentName,
                    isDisabled
            );

            assertTrue(isDisabled, "Hierarchical parent is not disabled: " + parentName);
        }
    }

    @Then("Selected package should be disabled {string}")
    public void selectedPackageShouldBeDisabled(String packageName) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement packageElement = getDriver().findElement(
                By.xpath("//li[@role='treeitem' and @aria-label='" + packageName + "']"));

        WebElement packageContent = packageElement.findElement(
                By.xpath("./div[contains(@class,'p-tree-node-content')]"));

        String classValue = packageContent.getAttribute("class");

        boolean isDisabled = classValue == null || !classValue.contains("p-tree-node-selectable");

        System.out.println("Package: " + packageName + " | Disabled: " + isDisabled);

        assertTrue(isDisabled,
                "Selected package '" + packageName + "' is not disabled when Select All Levels is checked");

    }

    @Then("Validate selected package childs should be disabled after unchecked recursive {string} {string}")
    public void validateSelectedPackageChildsShouldBeDisabledAfterUncheckedRecursiveRow(String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> artifacts = new ArrayList<>();
        List<WebElement> childs = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li"));
        for (WebElement child : childs) {
            String childClassValue = child.getAttribute("class");
            assert childClassValue != null;
            boolean unSelectable = !childClassValue.contains("selectable");
            artifacts.add(String.valueOf(unSelectable));
        }
        boolean artifactStatus = !artifacts.contains("false");
        assertTrue(artifactStatus, "Testcase Fail");
        assertTrue(true, "-->TestCase Fail<--\nChilds are selectable");
        System.out.println("-->TestCase pass<--\nChilds are not selectable");

    }

    @Then("Validate user should able to remove selected package and children through browser {string} {string}")
    public void validateUserShouldAbleToRemoveSelectedPackageAndChildrenThroughBrowserRow(String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        By parentPackage = By.xpath("//li[@aria-label='" + packageName + "']/div");
        scroll(parentPackage);
        getDriver().findElement(parentPackage).click();//remove selected package
        List<String> artifacts = new ArrayList<>();
        List<WebElement> children = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li"));
        for (WebElement child : children) {
            String childClassValue = child.getAttribute("aria-checked");
            assert childClassValue != null;
            boolean unChecked = childClassValue.contains("false");
            artifacts.add(String.valueOf(unChecked));
        }
        System.out.println(artifacts);
        boolean artifactStatus = !artifacts.contains("false") & Objects.equals(getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']")).getAttribute("aria-checked"), "false");
        assertTrue(artifactStatus, "Testcase Fail");
        assertTrue(true, "-->TestCase Fail<--\nChilds and parent are not removed");
        System.out.println("-->TestCase pass<--\nChilds and parent are removed");

    }

    @Then("^Following artifact should be (checked|unchecked) \"([^\"]*)\"$")
    public void followingArtifactShouldBeUnchecked(String expectedState, String artifactName) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement artifact = getDriver().findElement(
                By.xpath("//li[@role='treeitem' and @aria-label='" + artifactName + "']"));

        boolean isChecked = "true".equalsIgnoreCase(artifact.getAttribute("aria-checked"));

        boolean expectedChecked = expectedState.equalsIgnoreCase("Checked");

        assertEquals(isChecked, expectedChecked, "Artifact '" + artifactName + "' expected to be " + expectedState);

    }

    @Then("Validate package and child elements should be unchecked in browser {string} {string}")
    public void validatePackageAndChildElementsShouldBeUncheckedInBrowserRow(String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement parentPackage = getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']"));
        List<String> artifacts = new ArrayList<>();
        List<WebElement> childs = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li"));
        for (WebElement child : childs) {
            String childClassValue = child.getAttribute("aria-checked");
            assert childClassValue != null;
            boolean Checked = childClassValue.contains("false");
            artifacts.add(String.valueOf(Checked));
        }
        boolean artifactStatus = !artifacts.contains("false") && Objects.equals(parentPackage.getAttribute("aria-checked"), "false");
        assertTrue(artifactStatus, "-->TestCase Fail<--\nAll artifacts are not removed");
        System.out.println("-->TestCase pass<--\nAll artifacts are removed");

    }

    @Then("Validate user should able to remove element individually from selected source {string} package name {string} {string}")
    public void validateUserShouldAbleToRemoveElementIndividuallyFromSelectedSourcePackageNameRow(String artifactName, String packageName, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement parentPackage = getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']"));
        List<String> artifacts = new ArrayList<>();
        List<WebElement> childs = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/child::ul//li"));
        for (WebElement child : childs) {
            if (Objects.equals(child.getAttribute("aria-label"), artifactName)) {
                String childClassValue = child.getAttribute("aria-checked");
                assert childClassValue != null;
                boolean Checked = childClassValue.contains("false");
                artifacts.add(String.valueOf(Checked));
            } else {
                String childClassValue = child.getAttribute("aria-checked");
                assert childClassValue != null;
                boolean Checked = childClassValue.contains("true");
                artifacts.add(String.valueOf(Checked));
            }
        }
        boolean artifactStatus = !artifacts.contains("false") && Objects.equals(parentPackage.getAttribute("aria-checked"), "true");
        assertTrue(artifactStatus, "-->TestCase Fail<--\nIndividual artifact is not removed");
        System.out.println("-->TestCase pass<--\nIndividual artifact is removed");

    }

    @Then("Artifact should be highlighted in browser {string}")
    public void artifactShouldBeHighlightedInBrowser(String artifactName) {
        waitForAppReady();
        waitForCommonLoader();

        // Check whether a visible modal is available
        List<WebElement> modals = getDriver().findElements(By.xpath("//ngb-modal-window"));

        boolean isModalDisplayed = modals.stream().anyMatch(WebElement::isDisplayed);

        // Use the visible modal as the search context; otherwise use the page
        WebElement searchContext = isModalDisplayed
                ? modals.stream()
                .filter(WebElement::isDisplayed)
                .findAny().orElseThrow()
                : getDriver().findElement(By.tagName("body"));


        WebElement artifact = searchContext.findElement(
                By.xpath(".//li[@role='treeitem' and @aria-label='" + artifactName + "']"));

        WebElement artifactContent = artifact.findElement(
                By.xpath("./div[contains(@class,'p-tree-node-content')]")
        );

        String className = artifactContent.getAttribute("class");

        System.out.println("Artifact: " + artifactName + " | Class: " + className);

        boolean isHighlighted = className != null && className.contains("selected-color");

        assertTrue(isHighlighted, "Artifact '" + artifactName + "' is not highlighted");

    }

    @Then("Selected items section should be empty")
    public void selectedItemsSectionShouldBeEmpty() {

        By selectedItemsLocator = By.xpath(
                "//*[contains(@class,'badge-tag')]"
        );

        List<WebElement> selectedItems = getDriver().findElements(selectedItemsLocator);

        assertTrue(
                selectedItems.isEmpty(),
                "Selected items section is not empty. Found: " + selectedItems.size() + " items"
        );
    }
}
