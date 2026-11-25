package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

import java.util.*;

import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.*;
import static prolaborate.utils.WaitUtils.waitForClickable;

public class UserGroupSteps extends BaseSteps {
    public static List<String> groupName = null;
    public static List<String> activeGroupName = null;
    public static List<String> inactiveGroupName = null;
    public static Set<String> associatedRepositories;
    public static Map<String, List<String>> groupRepoMap;
    public static Map<String, List<String>> repoGroupMap;

    @And("^(Add|Remove) user in group \"([^\"]*)\"$")
    public void updateUserInGroup(String action, @NonNull String userName) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement checkboxButton = WaitUtils.waitForClickable(
                By.xpath("//div[contains(@class,'user-groups-user-list')]//ul//span[normalize-space()='"
                        + userName + "']/following-sibling::span/button")
        );

        boolean isUnchecked = checkboxButton.getAttribute("aria-label").toLowerCase()
                .contains("unchecked");

        if ("Add".equals(action)) {
            assertTrue(isUnchecked, "User '" + userName + "' is already selected. Cannot ADD again.");
        } else {
            assertFalse(isUnchecked, "User '" + userName + "' is not selected. Cannot REMOVE.");
        }

        checkboxButton.click();
    }

    @And("^(Give|Revoke) Admin access to group$")
    public void AdminAccessToGroup(@NonNull String action) {
        sleep();
        By adminAccess = By.id("FeatureSetGroup");
        scroll(adminAccess);
        WebElement adminAccessCheckbox = getDriver().findElement(adminAccess);
        if (action.equals("Give")) {
            if (!adminAccessCheckbox.isSelected()) {
                adminAccessCheckbox.click();
            }
        } else if (action.equals("Revoke")) {
            if (adminAccessCheckbox.isSelected()) {
                adminAccessCheckbox.click();
            }
        } else {
            System.out.println("Undefined Action");
        }

    }

    @And("^(Give|Remove) Repository \"([^\"]*)\" access to group$")
    public void giveRepositoryAccessToGroup(String action, String repositoryName) {
        waitForCommonLoader();
        System.out.println("User " + action + " " + repositoryName + " Access");

        getDriver().findElement(By.xpath("//input[@aria-label='" + repositoryName + "']")).click();
    }

    @And("^(Unselect|Select) the \"([^\"]*)\" in Administrative Access$")
    public void TheInAdministrativeAccess(String action, String NeedToUncheck) {
        sleep();
        System.out.println("User " + action + " " + NeedToUncheck + " Feature set");
        scroll(By.xpath("//fieldset/div[2]"));
        sleep(500);
        getDriver().findElement(By.xpath("//input[@aria-label='" + NeedToUncheck + "']")).click();
    }

    @And("Note (All|Active|Inactive) the groups$")
    public void noteActiveTheGroups(String basedON) {
        sleep();
        List<String> headers = new ArrayList<>();
        List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (WebElement tableHeader : tableHeaders) {
            headers.add(tableHeader.getText().trim());
        }
        System.out.println(headers);
        int statusIndex = headers.indexOf("Status") + 1;
        List<WebElement> groupStatausList = getDriver().findElements(By.xpath("//td[" + statusIndex + "]"));
        groupName = new ArrayList<>();
        switch (basedON) {
            case "All" -> {
                List<WebElement> groups = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));
                for (WebElement group : groups) {
                    groupName.add(group.getText());
                }
            }
            case "Active" -> {
                for (int i = 0; i < groupStatausList.size(); i++) {
                    int j = i + 1;
                    if (groupStatausList.get(i).getText().equals(basedON)) {
                        groupName.add(getDriver().findElement(By.xpath("(//td[2])[" + j + "]")).getText().trim());
                    }
                }
                activeGroupName = groupName;
            }
            case "Inactive" -> {
                for (int i = 0; i < groupStatausList.size(); i++) {
                    int j = i + 1;
                    if (groupStatausList.get(i).getText().equals(basedON)) {
                        groupName.add(getDriver().findElement(By.xpath("(//td[2])[" + j + "]")).getText().trim());
                    }
                }
                inactiveGroupName = groupName;
            }
            default -> throw new IllegalStateException("Unexpected value: " + basedON);
        }

    }

    @And("Note all associated Repositories")
    public void noteAllAssociatedRepositories() {
        sleep();
        associatedRepositories = new HashSet<>();
        groupRepoMap = new HashMap<>();
        repoGroupMap = new HashMap<>();

        List<WebElement> rows = getDriver().findElements(By.xpath("//table//tbody//tr"));

        for (WebElement row : rows) {
            String groupName = row.findElement(By.xpath("./td[2]")).getText().trim();
            WebElement column = row.findElement(By.xpath("./td[3]")); // repository column

            List<String> repoList = new ArrayList<>();

            List<WebElement> moreLink = column.findElements(By.xpath(".//a[contains(normalize-space(text()),'+')]"));
            if (!moreLink.isEmpty()) {
                moreLink.get(0).click();
                sleep();
                List<WebElement> listOfRepositories = getDriver().findElements(By.xpath("//ngb-modal-window//li//span[text()]"));
                for (WebElement repo : listOfRepositories) {
                    String repoName = repo.getText().trim();
                    repoList.add(repoName);
                    associatedRepositories.add(repoName);
                    repoGroupMap.computeIfAbsent(repoName, k -> new ArrayList<>()).add(groupName);
                }
                getDriver().findElement(By.xpath(("//ngb-modal-window//span[normalize-space(text())='Close']"))).click(); // close model window
                sleep();

            } else {
                String associatedRepository = column.getText().trim();
                if (!associatedRepository.equalsIgnoreCase("Not Set") && !associatedRepository.isEmpty()) {
                    repoList.add(associatedRepository);
                    associatedRepositories.add(associatedRepository);
                    repoGroupMap.computeIfAbsent(associatedRepository, k -> new ArrayList<>()).add(groupName);
                }
            }
            groupRepoMap.put(groupName, repoList);
        }

        for (Map.Entry<String, List<String>> entry : groupRepoMap.entrySet()) {
            System.out.println("Group: " + entry.getKey() + " Associated Repositories: " + entry.getValue());
        }

        for (Map.Entry<String, List<String>> entry : repoGroupMap.entrySet()) {
            System.out.println("Repository: " + entry.getKey() + " Associated Groups: " + entry.getValue());
        }

        System.out.println("Associated Repositories - " + associatedRepositories);

    }

    /**
     * @param action         select or Remove
     * @param entityType     group or dashboard
     * @param entityName     dashboard name or group name
     * @param repositoryName repository name
     * @param pageContext    page name
     */
    @And("^(Select|Remove) (dashboard|group) \"([^\"]*)\" for \"([^\"]*)\" in (Edit User Group page|Repository Membership window)$")
    public void selectOrRemoveRepositoryEntity(
            @NonNull String action,
            String entityType,
            String entityName,
            String repositoryName,
            @NonNull String pageContext) {

        waitForCommonLoader();
        System.out.println("Action: " + action + ", Entity: " + entityType);

        String containerXpath = pageContext.equals("Edit User Group page") ? "//app-new-repo-dashboard-access" : "//ngb-modal-window";

        By repositoryLabel = By.xpath(containerXpath + "//div[contains(@class,'table-body')]//label[normalize-space()='" + repositoryName + "']");

        WebElement repository = waitUntilVisible(repositoryLabel);

        WebElement dropdown = repository.findElement(By.xpath("./ancestor::div[contains(@class,'row')]//ng-select"));

        if (action.equals("Select")) {
            dropdown.click();
            By option = By.xpath("//ng-dropdown-panel//span[normalize-space()='" + entityName + "']");
            waitForClickable(option).click();
        } else {

            if ("Repository Membership window".equals(pageContext)) {

                // Open dropdown and unselect the selected option
                dropdown.click();
                By option = By.xpath("//ng-dropdown-panel//span[normalize-space()='" + entityName + "']");
                waitForClickable(option).click();
                return;
            }

            WebElement removeIcon = dropdown.findElement(
                    By.xpath(
                            ".//span[contains(@class,'select-option-label') and normalize-space()='" + entityName + "']" +
                                    "/ancestor::div[contains(@class,'ng-value')]" +
                                    "/following-sibling::span[contains(@class,'ng-clear-wrapper') or contains(@class,'ng-value-icon')]"
                    )
            );
            removeIcon.click();
        }
    }

    @And("Adding multiple number of user group in user group management for checking pagination option \\(i = {int})")
    public void addingMultipleNumberOfUserGroupInUserGroupManagementForCheckingPaginationOptionI(int numberOfUserGroup) {
        sleep();
        for (int i = 0; i < numberOfUserGroup; i++) {
            getDriver().findElement(By.xpath("//span[contains(text(),'Create User Group')]")).click();
            sleep();
            WebElement inputField = waitUntilVisible(By.xpath("//label[text()='Name *']//following::input[1]"));
//            WebElement inputField = getDriver().findElement(By.xpath("//label[text()='Name *']//following::input[1]"));
            inputField.sendKeys("testUserGroup" + i, Keys.TAB);

            getDriver().findElement(By.xpath("//span[contains(text(),'Save')]")).click();
            sleep();
            getDriver().findElement(By.xpath("//span[contains(text(),'Create User Group')]"));
        }
    }


}
