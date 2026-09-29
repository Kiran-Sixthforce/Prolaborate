package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.pages.components.Dropdown;
import prolaborate.utils.ConfigReader;
import prolaborate.utils.WaitUtils;

import java.util.ArrayList;
import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;
import static prolaborate.utils.WaitUtils.waitForClickable;

public class UserSteps extends BaseSteps {

    public static List<String> userList = null;
    public static List<String> userDetailsForValidating = null;


    @And("User enter the user credentials")
    public void userEnterTheUserCredentials() {
        waitForCommonLoader();
        waitUntilVisible(By.xpath("//input[@placeholder='Enter Email of an user']")).sendKeys(ConfigReader.get("user.email"));
        waitUntilVisible(By.xpath("//input[@placeholder='Enter the First Name of the user']")).sendKeys(ConfigReader.get("user.firstname"));
        waitUntilVisible(By.xpath("//input[@placeholder='Enter the Last Name of the user']")).sendKeys(ConfigReader.get("user.lastname"));
        waitUntilVisible(By.xpath("//input[@placeholder='Enter a Password']")).sendKeys(ConfigReader.get("user.password"));
    }

    @And("User enter the user credentials userNo {int}")
    public void user_enter_the_user_credentials_userNo(Integer userNo) {
        WaitUtils.waitForCommonLoader();

        String firstName = ConfigReader.get("user.firstname");
        String lastName = ConfigReader.get("user.lastname");
        String password = ConfigReader.get("user.password");

        String email = firstName + lastName + userNo + "@mail.com";

        waitUntilVisible(By.xpath("//input[@placeholder='Enter Email of an user']")).sendKeys(email);
        waitUntilVisible(By.xpath("//input[@placeholder='Enter the First Name of the user']")).sendKeys(firstName);
        waitUntilVisible(By.xpath("//input[@placeholder='Enter the Last Name of the user']")).sendKeys(lastName + userNo);
        waitUntilVisible(By.xpath("//input[@placeholder='Enter a Password']")).sendKeys(password);

        System.out.println("[USER CREATED] " + email);
    }

    @And("^Select AD (user|group) with (AccessProfile|UserGroupMembership) \"([^\"]*)\"$")
    public void addADUser(@NonNull String entityType, @NonNull String dropdownLabel, String valueToSelect) {

        waitForAppReady();

        String uiLabel = dropdownLabel.replaceAll("([a-z])([A-Z])", "$1 $2");

        By dropdown = By.xpath("//label[normalize-space()='" + uiLabel + "']/following-sibling::app-select//span[@class='ng-arrow-wrapper']");
        waitForClickable(dropdown).click();

        By dropdownOption = By.xpath("//ng-dropdown-panel//span[normalize-space()='" + valueToSelect + "']");
        waitForClickable(dropdownOption).click();

        By advancedSearch = By.xpath("//span[normalize-space()='Advanced Search']");
        waitForClickable(advancedSearch).click();

        String searchValue = entityType.equals("user") ? "Autotestuser" : "AutotestGroup";

        By searchInput = By.xpath("(//ngb-modal-window//input[@type='text'])[4]");
        waitUntilVisible(searchInput).sendKeys(searchValue);

        getDriver().findElement(By.id("FormSubmitAdFilter")).click();
        sleep();
        By resultCheckbox = By.xpath("//td[2]//span[normalize-space()='" + searchValue + "']//preceding::td[1]//p-checkbox");
        waitForClickable(resultCheckbox).click();

    }

    @And("^Note the (active|all|ProlaborateAdmin) users from user list$")
    public void noteTheUsersFromUserList(String basedON){
        sleep();
        int columnNumber = -1;
        List<WebElement> userTableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (int i = 0; i < userTableHeaders.size(); i++) {

            if (userTableHeaders.get(i).getText().equalsIgnoreCase("Status") && (basedON.equalsIgnoreCase("active") || basedON.equalsIgnoreCase("all"))) {
                columnNumber = i + 1; // XPath is 1-based index
                break;
            } else if (userTableHeaders.get(i).getText().equalsIgnoreCase("Type") && (basedON.equalsIgnoreCase("ProlaborateAdmin"))) {
                columnNumber = i + 1; // XPath is 1-based index
                break;
            }
        }
        List<WebElement> listBasedOn = getDriver().findElements(By.xpath("//td[" + columnNumber + "]"));
        userList = new ArrayList<>();
        switch (basedON) {
            case "all" -> {
                List<WebElement> usersName = getDriver().findElements(By.xpath("//td[2]"));
                for (WebElement user : usersName) {
                    userList.add(user.getText());
                }
            }
            case "active" -> {
                for (int i = 0; i < listBasedOn.size(); i++) {
                    int j = i + 1;
                    if (listBasedOn.get(i).getText().equals("Active")) {
                        userList.add(getDriver().findElement(By.xpath("(//td[2])[" + j + "]")).getText());
                    }
                }
            }
            case "ProlaborateAdmin" -> {
                for (int i = 0; i < listBasedOn.size(); i++) {
                    int j = i + 1;
                    if (listBasedOn.get(i).getText().equals("Prolaborate Admin")) {
                        userList.add(getDriver().findElement(By.xpath("(//td[2])[" + j + "]")).getText());
                    }
                }
            }

            default -> throw new IllegalStateException("Unexpected value: " + basedON);
        }
        System.out.println(userList);
    }

    @And("Assign Access Control Profile {string}")
    public void assignAccessControlProfile(String acpName) {
        getDriver().findElement(By.xpath("//label[text()='Assign Access Control Profile']/following::ng-select//span[@class='ng-arrow-wrapper']")).click();
        getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='" + acpName + "']")).click();
    }

    @And("Note User Name, License Type, Status, Type for validating user list in Create user group page")
    public void noteUserNameLicenseTypeStatusTypeForValidatingUserListInCreateUserGroupPage() {
        sleep();
        userDetailsForValidating = new ArrayList<>();
        List<String> headers = new ArrayList<>();
        List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (WebElement tableHeader : tableHeaders) {
            headers.add(tableHeader.getText().trim());
        }
        System.out.println(headers);
        int statusIndex = headers.indexOf("Status")+1;
        System.out.println(statusIndex);
        List<WebElement> rows = getDriver().findElements(By.xpath("//table/tbody/tr"));
        if (ConfigReader.get("application").equalsIgnoreCase("prolaborate")) {
            for (WebElement row : rows) {
                String userName = row.findElement(By.xpath("./td[2]")).getText();
                String type = row.findElement(By.xpath("./td[4]")).getText();
                String status = row.findElement(By.xpath("./td["+statusIndex+"]")).getText().toLowerCase();
                if (type.startsWith("Active")) {
                    type = "AD";
                } else {
                    type = "N/A";
                }
                String formattedDetails = userName + (type.equals("N/A") ? "" : " " + type) + " [ " + status + " ]";
                if (status.equals("active")) {
                    userDetailsForValidating.add(formattedDetails);
                }
            }
            for (String details : userDetailsForValidating) {
                System.out.println(details);
            }
        } else {
            int licenseTypeIndex = headers.indexOf("License Type")+1;
            for (WebElement row : rows) {
                String userName = row.findElement(By.xpath("./td[2]")).getText();
                String type = row.findElement(By.xpath("./td[4]")).getText();
                String status = row.findElement(By.xpath("./td["+statusIndex+"]")).getText().toLowerCase();
                String licenseType = row.findElement(By.xpath("./td["+licenseTypeIndex+"]")).getText().trim();
                if (type.startsWith("Active")) {
                    type = "AD";
                } else {
                    type = "N/A";
                }
                String formattedDetails = userName + (type.equals("N/A") ? "" : " " + type) + " [ " + status + " ]" +" [ " +licenseType+ " ]";
                if (status.equals("active")) {
                    userDetailsForValidating.add(formattedDetails);
                }
            }
            for (String details : userDetailsForValidating) {
                System.out.println(details);
            }
        }

    }

    @And("User click bulk select check box")
    public void userClickBulkSelectCheckBox() {
        sleep();
        getDriver().findElement(By.tagName("p-tableheadercheckbox")).click();
    }

    @And("Select User Group Membership {string}")
    public void selectUserGroupMembership(String group) {
        waitForAppReady();
        By dropdownLocator = By.xpath("//label[text()='User Group Membership']/following::span[@class='ng-arrow-wrapper'][1]");// User Group Membership Dropdown
        waitForClickable(dropdownLocator).click();
        waitUntilVisible(By.xpath("//span[text()='" + group + "']")).click();
        getDriver().findElement(dropdownLocator).click();
    }

    @And("Select Default Dashboard {string}")
    public void selectDefaultDashboard(String dashboard) {
        waitForAppReady();

        CommonUiSteps commonUiSteps = new CommonUiSteps();
        commonUiSteps.userOpenDropdown(Dropdown.DEFAULT_DASHBOARD);
        waitUntilVisible(By.xpath("//ng-dropdown-panel//span[text()='" + dashboard + "']"));
        waitForClickable(By.xpath("//ng-dropdown-panel//span[text()='" + dashboard + "']")).click();// default dashboard select
    }
}
