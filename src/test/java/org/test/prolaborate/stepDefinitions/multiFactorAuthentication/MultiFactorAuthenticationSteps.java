package org.test.prolaborate.stepDefinitions.multiFactorAuthentication;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.*;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.MFASteps;
import prolaborate.utils.ConfigReader;
import prolaborate.utils.*;

import java.awt.*;
import java.awt.datatransfer.DataFlavor;
import java.awt.datatransfer.UnsupportedFlavorException;
import java.io.IOException;
import java.util.*;
import java.util.List;

import static java.util.Arrays.asList;
import static org.testng.Assert.*;
import static prolaborate.base.BaseClass.getTitle;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class MultiFactorAuthenticationSteps extends BaseSteps {

    List<Boolean> assertResults = new ArrayList<>();


    @Then("Security field should be available")
    public void securityFieldShouldBeAvailable() {
        waitForAppReady();

        waitUntilVisible(By.xpath("//h3[text()='Security']"));
        boolean securityFieldHeader = getDriver().findElement(By.xpath("//h3[text()='Security']")).isDisplayed();
        System.out.println("Security field header is shown : " + securityFieldHeader);

        assertTrue(securityFieldHeader, "Security field header is Unavailable\n--->TestCase Fail<---");
    }

    @Then("MFA toggle button label name should be available")
    public void mfaToggleButtonLabelNameShouldBeAvailable() {
        
        boolean toggleButtonLabelName = getDriver().findElement(By.xpath("//h3[text()='Security']/following-sibling::div//label[text()=' Mandate MFA for all users ']")).isDisplayed();
        System.out.println("MFA toggle button Label Name is shown : " + toggleButtonLabelName);
        assertTrue(toggleButtonLabelName, "MFA toggle button Label Name is Unavailable\n--->TestCase Fail<---");
    }

    @Then("MFA toggle help tooltip text should be displayed properly")
    public void mfaToggleHelpTooltipTextShouldBeDisplayedProperly() {

        WebElement helpIcon = getDriver().findElement(By.xpath("//label[normalize-space()='Mandate MFA for all users']/app-helpicon"));

        mouseHover(helpIcon);

        WebElement tooltip = waitUntilVisible(By.xpath("//ngb-tooltip-window"));

        String actualTooltip = tooltip.getText().trim();
        String expectedTooltip = "Enable this option to mandate Multi-Factor Authentication for all users";

        System.out.println("Expected : " + expectedTooltip);
        System.out.println("Actual   : " + actualTooltip);

        assertEquals(actualTooltip, expectedTooltip, "MFA toggle help icon tooltip text mismatch");
    }

    @Then("Toggle switch should be available for {string}")
    public void toggleSwitchShouldBeAvailableFor(String toggle) {
        
        String[] text = toggle.split("-");
        boolean toggleSwitch = getDriver().findElement(By.id(text[1])).isDisplayed();
        System.out.println("Toggle Switch of " + text[0] + " is available : " + toggleSwitch);
        assertTrue(toggleSwitch, "Toggle Switch is Unavailable\n--->TestCase Fail<---");
    }

    @Then("MFA toggle button should be OFF by default")
    public void mfaToggleButtonShouldBeOFFByDefault() {
        
        boolean toggleButtonOfMFA = getDriver().findElement(By.id("isMFAMust")).isSelected();
        System.out.println("MFA toggle button is ON/OFF : " + toggleButtonOfMFA);
        assertFalse(toggleButtonOfMFA, "MFA toggle button is ON by default\n--->TestCase Fail<---");
    }

    @Then("^MFA Enforced toggle button should be (On|Off)")
    public void mfaEnforcedToggleButtonShouldBe(String expectedState) {
        waitForAppReady();
        waitForCommonLoader();

        boolean isMFAEnabled = getDriver()
                .findElement(By.xpath("//*[@id='isMFAMust' or @id='isMFAEnabled']"))
                .isSelected();

        boolean expected = expectedState.equalsIgnoreCase("On");

        System.out.println("Expected MFA state: " + expectedState);
        System.out.println("Actual MFA state: " + (isMFAEnabled ? "On" : "Off"));

        assertEquals(isMFAEnabled, expected,
                String.format(
                        "Expected MFA Enforced toggle to be '%s' state, but found '%s'.",
                        expectedState,
                        isMFAEnabled ? "On" : "Off"));
    }

    @Then("^MFA Enforced toggle state label should be (Yes|No)")
    public void mfaEnforcedToggleStateLabelShouldBe(String expectedStateLabel) {
        waitForAppReady();
        waitForCommonLoader();

        String actualStateLabel = getDriver()
                .findElement(By.xpath("//label[text()='MFA Enforced']/following-sibling::div//span"))
                .getText()
                .trim();

        System.out.println("Expected MFA Enforced Toggle State Label : " + expectedStateLabel);
        System.out.println("Actual MFA Enforced Toggle State Label   : " + actualStateLabel);

        assertEquals(actualStateLabel, expectedStateLabel,
                String.format("Expected MFA Enforced Toggle State Label to be '%s', but found '%s'.",
                        expectedStateLabel, actualStateLabel));
    }

    @Then("^(MFA Enforced|MFA Configured) column should be shown \"([^\"]*)\" for users")
    public void mfaColumnShouldBeShownForUsers(String columnName, String expectedState, DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();

        int mfaEnforcedIndex = TableUtil.getColumnIndex(columnName);

        List<String> users = dataTable.asList();

        for (String user : users) {

            String actualState = getDriver()
                    .findElement(By.xpath("//span[text()='" + user + "']//following::td[" + mfaEnforcedIndex + "]"))
                    .getText()
                    .trim();

            System.out.println("User: " + user +
                    " | Expected: " + expectedState +
                    " | Actual: " + actualState);

            assertEquals(actualState, expectedState,
                    "Incorrect MFA Enforced value for user: " + user);
        }
    }

    @Then("^MFA Configured toggle state label should be (Yes|No)")
    public void mfaConfiguredToggleStateShouldBe(String expectedStateLabel) {
        waitForAppReady();
        waitForCommonLoader();

        String actualStateLabel = getDriver()
                .findElement(By.xpath("//label[text()='MFA Configured']/following-sibling::div//label"))
                .getText()
                .trim();

        System.out.println("Expected MFA Configured Toggle State Label : " + expectedStateLabel);
        System.out.println("Actual MFA Configured Toggle State Label   : " + actualStateLabel);

        assertEquals(actualStateLabel, expectedStateLabel,
                String.format("Expected MFA Configured Toggle State Label to be '%s', but found '%s'.",
                        expectedStateLabel, actualStateLabel));
    }

    @Then("^(MFA Configured|MFA Enforced) column should be shown Not Applicable for Active Directory and Identity Provider")
    public void mfaColumnShouldBeShownNotApplicableFor(String columnName) {

        waitForCommonLoader();

        List<String> allowedUserTypes = Arrays.asList(
                "Identity Provider",
                "Active Directory"
        );

        int typeColumn = TableUtil.getColumnIndex("Type");
        int mfaEnforcedColumn = TableUtil.getColumnIndex(columnName);

        List<WebElement> rows = getDriver().findElements(
                By.xpath("//tbody//tr")
        );

        for (int i = 0; i < rows.size(); i++) {

            rows = getDriver().findElements(By.xpath("//tbody//tr"));

            WebElement row = rows.get(i);

            String userType = row.findElement(
                    By.xpath(".//td[" + typeColumn + "]//span[text()]")
            ).getText().trim();

            if (!allowedUserTypes.contains(userType)) {
                continue;
            }

            String mfaEnforcedState = row.findElement(
                    By.xpath(".//td[" + mfaEnforcedColumn + "]//span[text()]")
            ).getText().trim();

            System.out.println("User Type : " + userType);
            System.out.println("MFA Enforced : " + mfaEnforcedState);

            assertEquals(
                    mfaEnforcedState,
                    "N/A",
                    "MFA is Applicable for user type : " + userType
            );
        }
    }

    @Then("^(MFA Configured|MFA Enforced) should be (Yes|No) for all system users in User List table")
    public void mfaEnforcedShouldBeForAllSystemUsersInUserListTable(String columnName, String expected) {
        waitForCommonLoader();

        List<String> allowedUserTypes = Arrays.asList(
                "Prolaborate Admin",
                "Registered User"
        );

        int typeColumn = TableUtil.getColumnIndex("Type");
        int mfaEnforcedColumn = TableUtil.getColumnIndex(columnName);

        List<WebElement> rows = getDriver().findElements(
                By.xpath("//tbody//tr")
        );

        for (int i = 0; i < rows.size(); i++) {

            rows = getDriver().findElements(By.xpath("//tbody//tr"));

            WebElement row = rows.get(i);

            String userType = row.findElement(
                    By.xpath(".//td[" + typeColumn + "]//span[text()]")
            ).getText().trim();

            if (!allowedUserTypes.contains(userType)) {
                continue;
            }

            String mfaEnforcedState = row.findElement(
                    By.xpath(".//td[" + mfaEnforcedColumn + "]//span[text()]")
            ).getText().trim();

            System.out.println("User Type : " + userType);
            System.out.println("MFA Enforced : " + mfaEnforcedState);

            assertEquals(
                    mfaEnforcedState,
                    expected,
                    "MFA Enforced is OFF for user type : " + userType
            );
        }
    }

    @Then("User should navigate to repositories or home page without MFA setup page")
    public void userShouldNavigateToRepositoriesOrHomePageWithoutMFASetupPage() {
        waitForAppReady();

        waitUntilVisible(By.xpath("//h3[normalize-space()='Repositories']"));
        String currentPage = getTitle();

        assertEquals(currentPage, "Repositories | Prolaborate", "MFA is enabled\n--->TestCase Fail<---");
        

    }

    @Then("MFA enforced column should be available in users table")
    public void mfaEnforcedColumnShouldBeAvailableInUsersTable() {
        waitForAppReady();
        waitForCommonLoader();

        int mfaEnforced = TableUtil.getColumnIndex("MFA Enforced");
        assertTrue(mfaEnforced != 0);
    }

    @Then("All system users MFA Enforced options should be Yes state in userManagement edit user page")
    public void allSystemUsersMFAEnforcedOptionsShouldBeYesStateInUserManagementEditUserPage() {
        waitForCommonLoader();

        List<String> allowedUserTypes = Arrays.asList(
                "Prolaborate Admin",
                "Registered User"
        );

        int actionsColumn = TableUtil.getColumnIndex("Actions");
        int typeColumn = TableUtil.getColumnIndex("Type");

        List<WebElement> rows = getDriver().findElements(
                By.xpath("//tbody//tr")
        );

        for (int i = 0; i < rows.size(); i++) {
            rows = getDriver().findElements(By.xpath("//tbody//tr"));

            String userType = rows.get(i)
                    .findElement(By.xpath(".//td[" + typeColumn + "]//span[text()]"))
                    .getText()
                    .trim();

            if (!allowedUserTypes.contains(userType)) {
                continue;
            }

            rows.get(i)
                    .findElement(By.xpath(".//td[" + actionsColumn + "]//span[text()='Edit']"))
                    .click();

            waitForCommonLoader();

            String toggleState = getDriver().findElement(
                    By.xpath("//input[@id='isMFAEnabled']/../parent::app-switch/parent::div/following-sibling::span")
            ).getText().trim();

            System.out.println("User Type : " + userType);
            System.out.println("MFA State : " + toggleState);

            assertEquals(
                    toggleState,
                    "Yes",
                    "MFA Enforced is OFF for user type : " + userType
            );

            getDriver().findElement(By.xpath("//span[text()='Cancel']")).click();

            waitForCommonLoader();
        }
    }

    @Then("All system users MFA Enforced options should be editable in userManagement")
    public void allSystemUsersMFAEnforcedOptionsShouldBeEditableInUserManagement() {
        waitForCommonLoader();

        List<String> allowedUserTypes = Arrays.asList(
                "Prolaborate Admin",
                "Registered User"
        );

        int actionsColumn = TableUtil.getColumnIndex("Actions");
        int typeColumn = TableUtil.getColumnIndex("Type");

        List<WebElement> rows = getDriver().findElements(
                By.xpath("//tbody//tr")
        );

        for (int i = 0; i < rows.size(); i++) {

            rows = getDriver().findElements(By.xpath("//tbody//tr"));

            WebElement row = rows.get(i);

            String userType = row.findElement(
                    By.xpath(".//td[" + typeColumn + "]//span[normalize-space()]")
            ).getText().trim();

            if (!allowedUserTypes.contains(userType)) {
                continue;
            }

            row.findElement(
                    By.xpath(".//td[" + actionsColumn + "]//span[normalize-space()='Edit']")
            ).click();

            waitForCommonLoader();

            WebElement mfaToggle = getDriver().findElement(By.id("isMFAEnabled"));

            boolean initialState = mfaToggle.isSelected();

            mfaToggle.click();

            waitForCommonLoader();

            boolean currentState = mfaToggle.isSelected();

            String toggleText = getDriver().findElement(
                    By.xpath("//input[@id='isMFAEnabled']/../parent::app-switch/parent::div/following-sibling::span")
            ).getText().trim();

            System.out.println("User Type : " + userType);
            System.out.println("Before : " + initialState);
            System.out.println("After  : " + currentState);
            System.out.println("Text   : " + toggleText);

            assertNotEquals(
                    currentState,
                    initialState,
                    "MFA toggle is not editable for user type : " + userType
            );

            getDriver().findElement(
                    By.xpath("//span[normalize-space()='Save']")
            ).click();

            waitForCommonLoader();
        }
    }

    @And("User change all system user MFA Enforced status")
    public void userChangeAllSystemUserMFAEnforcedStatus() {
        waitForCommonLoader();
        int actionsColumnIndex = TableUtil.getColumnIndex("Actions");
        List<String> systemUsersType = new ArrayList<>(asList("Prolaborate Admin", "Registered User"));
        List<WebElement> userTypesNames = getDriver().findElements(By.xpath("//td[4]//app-datatables-cell-content/app-show-more//span[1]"));
        for (int i = 0; i < userTypesNames.size(); i++) {
            String typeName = userTypesNames.get(i).getText();
            if (systemUsersType.contains(typeName)) {
                int j = i + 1;
                getDriver().findElement(By.xpath("(//td[" + actionsColumnIndex + "]//span[text()='Edit'])[" + j + "]")).click();
                waitForCommonLoader();
                getDriver().findElement(By.id("isMFAEnabled")).click();
                getDriver().findElement(By.xpath("//span[text()='Save']")).click();
            }
            waitForCommonLoader();
            userTypesNames = getDriver().findElements(By.xpath("//td[4]//app-datatables-cell-content/app-show-more//span[1]"));
        }
    }

    @Then("MFA dropdown button should be clickable")
    public void mfaDropdownButtonShouldBeClickable() {
        waitForCommonLoader();
        getDriver().findElement(By.xpath("//a[@aria-label='Dropdown menu']//span[normalize-space(text())='MFA']")).click();
        boolean mfaDropdown = getDriver().findElement(By.xpath("//div[contains(@class, 'dropdown') and @data-popper-placement]")).isDisplayed();
        System.out.println("MFA dropdown button is clickable : " + mfaDropdown);
        assertTrue(mfaDropdown, "MFA dropdown button is not clickable\n--->TestCase Fail<---");
        
    }

    @Then("MFA configuration reset button should be visible")
    public void mfaConfigurationResetButtonShouldBeVisible() {
        waitForAppReady();
        waitForCommonLoader();

        boolean resetButtonOfMfaConfigure = getDriver().findElements(By.xpath("//span[text()='Reset']/parent::button")).size() == 1;

        assertTrue(resetButtonOfMfaConfigure, "MFA Configure Reset button is not Visible\n--->TestCase Fail<---");
    }

    @Then("MFA configuration reset button should be appeared in enable state")
    public void mfaConfigurationResetButtonShouldBeAppearedInEnableState() {
        waitForCommonLoader();

        String aClassOfResetButton = getDriver().findElement(By.xpath("//span[text()='Reset']/parent::button")).getAttribute("class");
        assert aClassOfResetButton != null;
        boolean resetButtonOfMfaConfigure = aClassOfResetButton.contains("disable");
        System.out.println("MFA Configure Reset button is disabled : " + resetButtonOfMfaConfigure);
        assertFalse(resetButtonOfMfaConfigure, "MFA Configure Reset button is Disabled\n--->TestCase Fail<---");

    }

    @Then("MFA Reset option should be shown in more only MFA configured users")
    public void mfaResetOptionShouldBeShownInMoreOnlyMFAConfiguredUsers() {
        sleep();
        
        getDriver().findElement(By.xpath("//span[text()='Super Admin']//following::span[text()='More'][1]")).click();//super admin more option
        boolean mfaResetForSuperAdmin;
        try {
            mfaResetForSuperAdmin = getDriver().findElement(By.linkText("MFA Reset")).isDisplayed();
        } catch (Exception e) {
            mfaResetForSuperAdmin = false;
        }
        getDriver().findElement(By.xpath("//span[text()='Super Admin']//following::span[text()='More'][1]")).click();//super admin more option
        getDriver().findElement(By.xpath("//span[text()='" + ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname") + "']//following::span[text()='More'][1]")).click();//registered user more option
        boolean mfaResetForRegisteredUser;
        try {
            mfaResetForRegisteredUser = getDriver().findElement(By.linkText("MFA Reset")).isDisplayed();
        } catch (Exception e) {
            mfaResetForRegisteredUser = false;
        }
        boolean mfaResetOption = mfaResetForSuperAdmin && !mfaResetForRegisteredUser;
        System.out.println("MFA Reset option is shown only MFA configured users : " + mfaResetOption);
        assertTrue(mfaResetOption, "MFA Reset option is shown all users\n--->TestCase Fail<---");
        
    }

    @Then("MFA dropdown button should be appeared")
    public void mfaDropdownButtonShouldBeAppeared() {
        
        sleep();
        boolean mfaDropdownButton = getDriver().findElement(By.linkText("MFA")).isDisplayed();
        System.out.println("MFA Drop-down button is appeared  : " + mfaDropdownButton);
        assertTrue(mfaDropdownButton, "MFA Drop-down button is not appeared\n--->TestCase Fail<---");
        
    }

    @Then("MFA Enforced toggle button label Name should be available")
    public void mfaEnforcedToggleButtonLabelNameShouldBeAvailable() {
        
        boolean isMFAEnforcedLabel = getDriver().findElement(By.xpath("(//label[@for='isMFAEnabled'])[1]")).isDisplayed();
        System.out.println("MFA Enforced Toggle Button Label Name is available  : " + isMFAEnforcedLabel);
        assertTrue(isMFAEnforcedLabel, "MFA Enforced Toggle Button Label Name is Unavailable\n--->TestCase Fail<---");
        
    }

    @Then("Set Password window should be shown")
    public void setPasswordWindowShouldBeShown() {
        waitForAppReady();

        boolean setPassword = Objects.requireNonNull(getDriver().getPageSource()).contains("Set Password");
        assertTrue(setPassword, "Set Password Page is not Shown\n--->TestCase Fail<---");

    }

    @Then("OTP Authenticator set up now window should be shown")
    public void otpAuthenticatorSetUpNowWindowShouldBeShown() {
        waitForAppReady();
        waitForCommonLoader();

        boolean page = getTitle().equals("ConfigureMFA | Prolaborate");
        boolean otpAuthenticatorWindow = getDriver().findElement(By.xpath("//h3[normalize-space()='OTP Authenticator']")).isDisplayed();
        assertTrue(otpAuthenticatorWindow && page, "OTP Authenticator set up now button window not shown\n--->TestCase Fail<---");
    }

    @Then("SetUp now button should be shown in OTP Authenticator window")
    public void setupNowButtonShouldBeShownInOTPAuthenticatorWindow() {
        waitForAppReady();
        waitForCommonLoader();

        boolean otpAuthenticatorWindow = getDriver().findElement(By.xpath("//a[contains(text(),'Set up Now')]")).isDisplayed();
        assertTrue(otpAuthenticatorWindow, "OTP Authenticator set up now button not shown\n--->TestCase Fail<---");
        System.out.println("OTP Authenticator set up now button shown \n--->TestCase Pass<---");
    }

    @Then("Set up now button should be clickable")
    public void setUpNowButtonShouldBeClickable() {
        waitForAppReady();
        waitForCommonLoader();

        By setUpNowLink = By.xpath("//a[contains(text(),'Set up Now')]");
        waitForClickable(setUpNowLink);
    }

    @Then("User should be navigated to set up otp authenticator window")
    public void userShouldBeNavigatedToSetUpOtpAuthenticatorWindow() {
        waitForAppReady();
        waitForCommonLoader();

        boolean setUpOtpAuthenticatorWindow = getDriver().findElement(By.xpath("//h4[text()='Set up OTP Authenticator']")).isDisplayed();
        assertTrue(setUpOtpAuthenticatorWindow, "set up OTP Authenticator window is not shown\n--->TestCase Fail<---");
        System.out.println("set up OTP Authenticator window is shown \n--->TestCase Pass<---");
    }

    @Then("^(qrCode|ManualEntryCode) should be shown in set up authenticator window")
    public void shouldBeShownInSetUpAuthenticatorWindow(String verifyItem) {
        waitForAppReady();
        waitForCommonLoader();

        if (verifyItem.equals("qrCode")) {
            boolean qrCode = getDriver().findElement(By.xpath("//div[@class='qrCode-img']//img")).isDisplayed();
            assertTrue(qrCode, "QR Code is not shown\n--->TestCase Fail<---");
            System.out.println("QR Code is shown \n--->TestCase Pass<---");
        } else {
            boolean qrCode = getDriver().findElement(By.xpath("//span[contains(@class,'mfaKey')]")).isDisplayed();
            assertTrue(qrCode, "Manual entry Key is not shown\n--->TestCase Fail<---");
            System.out.println("Manual entry Key is shown \n--->TestCase Pass<---");
        }
    }

    @Then("Manual entry code a copy must have been taken")
    public void manualEntryCodeACopyMustHaveBeenTaken() throws IOException, UnsupportedFlavorException {
        sleep();
        String manualEntryKey = (String) Toolkit.getDefaultToolkit().getSystemClipboard().getData(DataFlavor.stringFlavor); // extracting the text that was copied to the clipboard
        System.out.println("Manual Entry Key: " + manualEntryKey);
        assertFalse(manualEntryKey.isBlank(), "Manual entry Key is not shown\n--->TestCase Fail<---");
        System.out.println("Manual entry Key is shown \n--->TestCase Pass<---");
    }

    @Then("Verify button should be available in set up otp authenticator page")
    public void verifyButtonShouldBeAvailableInSetUpOtpAuthenticatorPage() {
        waitForAppReady();

        boolean verifyButton = getDriver().findElement(By.xpath("//a[text()='Verify']")).isDisplayed();
        assertTrue(verifyButton, "Verify button is Unavailable\n--->TestCase Fail<---");
    }

    @Then("User should be navigated to the OTP enter page")
    public void userShouldBeNavigatedToTheOTPEnterPage() {
        waitForAppReady();

        boolean otpEnterPage = getDriver().findElement(By.xpath("//h4[text()='Verify your device']")).isDisplayed();
        assertTrue(otpEnterPage, "User not redirect to OTP enter page\n--->TestCase Fail<---");
    }

    @Then("OTP enter field should be available in verify your device page")
    public void otpEnterFieldShouldBeAvailableInVerifyYourDevicePage() {
        waitForAppReady();

        boolean otpEnterPage = getDriver().findElement(By.xpath("//label[text()='Enter 6 digit code  *']/following-sibling::input")).isDisplayed();
        assertTrue(otpEnterPage, "OTP enter field is not available\n--->TestCase Fail<---");
    }

    @Then("Help icon tooltip text of {string} field should be shown properly")
    public void helpIconTooltipTextOfFieldShouldBeShownProperly(String fieldName) {
        waitForAppReady();
        waitForCommonLoader();

        Map<String, String> expectedTooltips = Map.of(
                "Enter TOTP", "Use Your Authenticator app to generate a 6 digit TOTP",
                "Enter 6 digit code", "Enter 6 digit verification code by your authenticator app",
                "Recovery Code", "Use the previously generated recovery code",
                "MFA Recovery Options", "MFA recovery options will help you restore your account if you lose your device"
        );

        WebElement helpIcon = getDriver().findElement(
                By.xpath("//label[normalize-space()='" + fieldName + "']/following-sibling::*//i[contains(@class,'question')]"));

        mouseHover(helpIcon);

        String actualTooltip = getDriver()
                .findElement(By.xpath("//div[@class='tooltip-inner']"))
                .getText()
                .trim();

        String expectedTooltip = expectedTooltips.get(fieldName);

        System.out.println("Field         : " + fieldName);
        System.out.println("Expected Text : " + expectedTooltip);
        System.out.println("Actual Text   : " + actualTooltip);

        assertEquals(actualTooltip, expectedTooltip,
                "Incorrect tooltip text for '" + fieldName + "'");
    }

    @Then("In verify your device page should be contain verify and back button")
    public void inVerifyYourDevicePageShouldBeContainVerifyAndBackButton() {
        
        boolean verifyButton = getDriver().findElement(By.xpath("//button[text()='Verify']")).isDisplayed();
        boolean backButton = getDriver().findElement(By.xpath("//a[text()='Back']")).isDisplayed();
        assertTrue(backButton && verifyButton, "verify your device Page is not contain Verify and Back button\n--->TestCase Fail<---");
        System.out.println("verify your device Page is contain Verify and Back button \n--->TestCase Pass<---");
    }

    @Then("OTP enter field validation message should be shown for {string}")
    public void otpEnterFieldValidationMessageShouldBeShownFor(String fieldCondition) {
        
        String validationSummary = getDriver().findElement(By.id("lblValidationSummary")).getText();
        System.out.println("Validation summary: " + validationSummary);
        boolean validationText;
        if (fieldCondition.equals("emptyField")) {
            validationText = validationSummary.equalsIgnoreCase("Please Enter 6 digit verification code.");
        } else {
            validationText = validationSummary.equalsIgnoreCase("Incorrect Code. 4 attempts remaining.");
        }
        assertTrue(validationText, "Validation message is not shown properly\n--->TestCase Fail<---");
        System.out.println("Validation Message is shown properly \n--->TestCase Pass<---");
    }

    @Then("MFA configured successfully page should be appeared")
    public void mfaConfiguredSuccessfullyPageShouldBeAppeared() {
        
        boolean successPage = getDriver().findElement(By.xpath("//h2[text()='MFA Configured Successfully!']")).isDisplayed();
        assertTrue(successPage, "MFA configured success page is not appeared\n--->TestCase Fail<---");
        System.out.println("MFA configured success page is appeared \n--->TestCase Pass<---");
    }

    @Then("MFA configured successfully page must have click here link text")
    public void mfaConfiguredSuccessfullyPageMustHaveClickHereLinkText() {
        
        boolean clickHereLink = getDriver().findElement(By.linkText("Click here")).isDisplayed();
        assertTrue(clickHereLink, "[ClickHere] Link text is Unavailable\n--->TestCase Fail<---");
        System.out.println("[ClickHere] Link Text is available \n--->TestCase Pass<---");
    }

    @Then("User should be navigate to the {string} page")
    public void userShouldBeNavigateToThePage(String expectedPage) {
        waitForAppReady();
        waitForCommonLoader();

        assertEquals(getTitle(), expectedPage, "Link is not properly redirecting\n--->TestCase Fail<---");
        System.out.println("Link is properly redirecting \n--->TestCase Pass<---");
    }

    @Then("OTP Authenticator set up now window should not contains Skip option")
    public void otpAuthenticatorSetUpNowWindowShouldNotContainsSkipOption() {
        
        String pageTitle = getTitle();
        boolean page = pageTitle.equals("ConfigureMFA | Prolaborate");
        boolean otpAuthenticatorWindow = getDriver().findElement(By.xpath("//h3[text()='OTP Authenticator  ']")).isDisplayed();
        boolean skipForNowButton;
        int size = getDriver().findElements(By.xpath("//a[text()='Skip for now']")).size();
        if (size == 1) {
            skipForNowButton = getDriver().findElement(By.xpath("//a[text()='Skip for now']")).isDisplayed();
        } else {
            skipForNowButton = false;
        }

        assertTrue(otpAuthenticatorWindow && page && !skipForNowButton, "Set up now window should contains Skip option\n--->TestCase Fail<---");
        System.out.println("Set up now window should not contains Skip option \n--->TestCase Pass<---");
    }

    @Then("Validate OTP field should not allow more than six digits")
    public void validateOTPFieldShouldNotAllowMoreThanSixDigits() {

        String otpValue = getDriver()
                .findElement(By.id("totp"))
                .getAttribute("value");
        System.out.println("OTP Value : " + otpValue);

        assert otpValue != null;
        assertEquals(otpValue.length(), 6,
                "OTP field allowed more than six digits.");
    }

    @Then("Validate OTP field should not allow alphabetic characters")
    public void validateOTPFieldShouldNotAllowAlphabeticCharacters() {

        String otpValue = getDriver()
                .findElement(By.id("totp"))
                .getAttribute("value");
        System.out.println("OTP Value : " + otpValue);

        assert otpValue != null;
        assertEquals(otpValue.length(), 0,
                "OTP field allowed alphabetic characters.");
    }

    @Then("Validate OTP field should shown properly entered OTP {string}")
    public void validateOTPFieldShouldShownProperlyEnteredOTP(String otp) {

        String otpField = getDriver().findElement(By.id("totp")).getAttribute("value");
        System.out.println("OTP : " + otpField);
        if (otp.equals("mfaOTP")) {
            assertEquals(otpField, MFASteps.mfaOTP, "OTP field is not shown properly entered otp\n--->TestCase Fail<---");
            System.out.println("OTP field is shown properly entered otp\n--->TestCase Pass<---");
        } else {
            assertEquals(otpField, otp, "OTP field is not shown properly entered otp\n--->TestCase Fail<---");
            System.out.println("OTP field is shown properly entered otp\n--->TestCase Pass<---");
        }

    }

    @Then("Authenticate MFA window should be shown")
    public void authenticateMFAWindowShouldBeShown() {
        sleep();
        
        String pageTitle = getTitle();
        System.out.println("Page Title: " + pageTitle);
        boolean page = pageTitle.equals("AuthenticateMFA | Prolaborate");
        boolean pageHeader = getDriver().findElement(By.xpath("//h4[text()='Authenticate MFA']")).isDisplayed();
        assertTrue(page & pageHeader, "TOTP enter page is not shown\n--->TestCase Fail<---");
        System.out.println("TOTP enter page is shown \n--->TestCase Pass<---");

    }

    @Then("User should be navigate to the home page of repository")
    public void userShouldBeNavigateToTheHomePageOfRepository() {
        waitForAppReady();
        waitForCommonLoader();

        boolean page = getDriver().findElement(By.tagName("app-repository-layout")).isDisplayed();
        assertTrue(page, "User is not allow to login with TOTP\n--->TestCase Fail<---");
    }

    @Then("Authenticate MFA window must have user name {string}")
    public void authenticateMFAWindowMustHaveUserName(String userNameExpect) {
        waitForAppReady();
        waitForCommonLoader();

        boolean userName = getDriver().findElement(By.xpath("//h4[text()='" + userNameExpect + "']")).isDisplayed();
        assertTrue(userName, "User name is not shown in Authenticate MFA window\n--->TestCase Fail<---");
    }

    @Then("Authenticate MFA window must have external TOTP field")
    public void authenticateMFAWindowMustHaveExternalTOTPField() {
        waitForAppReady();
        waitForCommonLoader();

        boolean labelName = getDriver().findElement(By.xpath("//label[text()='Enter TOTP *']")).isDisplayed();
        boolean totpField = getDriver().findElement(By.id("totp")).isDisplayed();
        assertTrue(totpField & labelName, "External TOTP field is not shown\n--->TestCase Fail<---");
    }

    @Then("Authenticate MFA window must have continue button")
    public void authenticateMFAWindowMustHaveContinueButton() {
        waitForCommonLoader();

        boolean continueButton = getDriver().findElement(By.xpath("//button[text()='Continue']")).isDisplayed();
        assertTrue(continueButton, "Authenticate MFA windows is not have a continue button\n--->TestCase Fail<---");
    }

    @Then("Authenticate MFA window must have recovery code link")
    public void authenticateMFAWindowMustHaveRecoveryCodeLink() {
        waitForAppReady();
        waitForCommonLoader();

        boolean recoveryCodeLink = getDriver().findElement(By.linkText("Use Recovery Code")).isDisplayed();
        assertTrue(recoveryCodeLink, "Authenticate MFA windows is not have a Recovery Code Link\n--->TestCase Fail<---");
    }

    @Then("Error message should be shown for already used recovery code")
    public void errorMessageShouldBeShownForAlreadyUsedRecoveryCode() {
        waitForCommonLoader();

        boolean validationMessage = getDriver().findElements(By.xpath("//div[contains(@class,'validation')]")).size() == 1;
        assertTrue(validationMessage, "User can able to login with already used recovery code\n--->TestCase Fail<---");
    }

    @Then("Error message should be shown for invalid recovery code")
    public void errorMessageShouldBeShownForInvalidRecoveryCode() {
        waitForAppReady();
        waitForCommonLoader();

        String validationMessage = getDriver().findElement(By.xpath("//div[contains(@class,'validation')]")).getText();
        boolean message = validationMessage.equals("Invalid Recovery Code.");
        assertTrue(message, "Proper Validation Message is not shown\n--->TestCase Fail<---");
    }

    @Then("OTP Authenticator set up now window should be shown with Skip option")
    public void otpAuthenticatorSetUpNowWindowShouldBeShownWithSkipOption() {
        waitForAppReady();
        waitForCommonLoader();

        boolean page = getTitle().equals("ConfigureMFA | Prolaborate");
        boolean otpAuthenticatorWindow = getDriver().findElement(By.xpath("//h3[normalize-space(text())='OTP Authenticator']")).isDisplayed();
        boolean skipForNowButton;
        int size = getDriver().findElements(By.xpath("//a[text()='Skip for now']")).size();
        if (size == 1) {
            skipForNowButton = getDriver().findElement(By.xpath("//a[text()='Skip for now']")).isDisplayed();
        } else {
            skipForNowButton = false;
        }

        assertTrue(otpAuthenticatorWindow && page && skipForNowButton, "OTP Authenticator Skip for now button window not shown\n--->TestCase Fail<---");
    }

    @Then("Remove MFA Configuration button should be in {string} state")
    public void removeMFAConfigurationButtonShouldBeInState(String buttonState) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement removeMFAButton = getDriver().findElement(By.xpath("//label[normalize-space()='Remove MFA Configuration']"));

        boolean isDisabled = removeMFAButton.getAttribute("class").contains("active");
        boolean expectedDisabled = buttonState.equalsIgnoreCase("Disable");

        assertEquals(isDisabled, expectedDisabled,
                String.format(
                        "Expected Remove MFA Configuration button to be %s but it was %s.",
                        expectedDisabled ? "disabled" : "enabled",
                        isDisabled ? "disabled" : "enabled"));

        System.out.printf("Remove MFA Configuration button is %s%n--->TestCase Pass<---%n", isDisabled ? "disabled" : "enabled");
    }

    @Then("Multi-Factor Authentication block should be in disable state")
    public void multiFactorAuthenticationBlockShouldBeInDisableState() {
        waitForAppReady();
        waitForCommonLoader();

        String multiFactorAuthenticationBlock = getDriver().findElement(By.xpath("//div[contains(@class,'mfa-section')]")).getAttribute("class");
        assertTrue(multiFactorAuthenticationBlock.contains("disable"), "Multi-Factor Authentication Block is enable state\n--->TestCase Fail<---");
    }

    @Then("Security option must be available in My profile page")
    public void securityOptionMustBeAvailableInMyProfilePage() {

        WebElement securityLink = getDriver().findElement(By.linkText("Security"));
        assertTrue(securityLink.isDisplayed(), "Security Link button Unavailable\n--->TestCase Fail<---");
    }

    @Then("Enter password field must be available in security page")
    public void enterPasswordFieldMustBeAvailableInSecurityPage() {

        boolean isDisplayed = getDriver()
                .findElement(By.id("password"))
                .isDisplayed();

        assertResults.add(isDisplayed);
        System.out.println("Enter Password field is shown: " + isDisplayed);
    }

    @Then("password field must be contain toggle eye icon")
    public void passwordFieldMustBeContainToggleEyeIcon() {
        boolean isPasswordFieldDisplayed = getDriver()
                .findElement(By.id("password"))
                .isDisplayed();

        boolean isEyeIconDisplayed = getDriver()
                .findElement(By.id("passwordIcon"))
                .isDisplayed();

        assertResults.add(isPasswordFieldDisplayed);
        assertResults.add(isEyeIconDisplayed);

        assertTrue(isPasswordFieldDisplayed, "Enter Password field is not displayed\n--->TestCase Fail<---");
        assertTrue(isEyeIconDisplayed, "Password Eye Icon is not displayed\n--->TestCase Fail<---");

        System.out.println("All features are available\n--->TestCase Pass<---");
    }

    @Then("Verify button must be available in security page {string}")
    public void verifyButtonMustBeAvailableInSecurityPage(String testCase) {
        System.out.println(testCase);
        WebElement verifyButton = getDriver().findElement(By.xpath("//button[text()='Verify']"));
        assertTrue(verifyButton.isDisplayed(), "Verify Button is not shown\n--->TestCase Fail<---");
        System.out.println("Verify Button is shown\n---> TestCase Pass<---");
    }

    @Then("Validate password EYE Icon working properly")
    public void validatePasswordEYEIconWorkingProperly() {

        WebElement passwordField = getDriver().findElement(By.id("password"));
        WebElement eyeIcon = getDriver().findElement(By.id("passwordIcon"));

        passwordField.clear();
        passwordField.sendKeys(ConfigReader.get("user.password"));

        // Initial state
        boolean isPasswordHidden = "password".equals(passwordField.getAttribute("type"));
        boolean isEyeOpen = !eyeIcon.getAttribute("class").contains("slash");

        // First click
        eyeIcon.click();

        boolean isPasswordVisible = "text".equals(passwordField.getAttribute("type"));
        boolean isEyeClosed = eyeIcon.getAttribute("class").contains("slash");

        // Second click
        eyeIcon.click();

        boolean isPasswordHiddenAgain = "password".equals(passwordField.getAttribute("type"));
        boolean isEyeOpenAgain = !eyeIcon.getAttribute("class").contains("slash");

        assertTrue(
                isPasswordHidden &&
                        isEyeOpen &&
                        isPasswordVisible &&
                        isEyeClosed &&
                        isPasswordHiddenAgain &&
                        isEyeOpenAgain,
                "Password eye icon is not working properly\n--->TestCase Fail<---");

        System.out.println("Password eye icon is working properly\n--->TestCase Pass<---");
    }

    @Then("Validation message should be shown for invalid password {string}")
    public void validationMessageShouldBeShownForInvalidPassword(String errorMessage) {
        sleep();
        
        String actualErrorMessage = getDriver().findElement(By.className("font-weight-bold")).getText();
        System.out.println("Error message - " + actualErrorMessage);
        assertEquals(actualErrorMessage, errorMessage, "Error message is not shown properly\n--->TestCase Fail<---");
        System.out.println("Error message is shown properly\n---> TestCase Pass<---");
    }

    @Then("Change password section must be available in change password page {string}")
    public void changePasswordSectionMustBeAvailableInChangePasswordPage(String testCase) {
        System.out.println(testCase);
        boolean changePasswordSectionHead = getDriver().findElement(By.xpath("//h3[text()='Change Password']")).isDisplayed();
        boolean changePasswordSection = getDriver().findElement(By.xpath("//form[@action='/Account/changepassword']")).isDisplayed();
        assertTrue(changePasswordSectionHead & changePasswordSection, "Change password section is Unavailable\n--->TestCase Fail<---");
        System.out.println("Change password section is available\n---> TestCase Pass<---");
    }

    @Then("Change password section should contains new password and confirm new password fields {string}")
    public void changePasswordSectionShouldContainsNewPasswordAndConfirmNewPasswordFields(String testCase) {
        System.out.println(testCase);
        boolean newPasswordLabel = getDriver().findElement(By.xpath("//label[text()='New Password *']")).isDisplayed();
        boolean confirmPasswordLabel = getDriver().findElement(By.xpath("//label[text()='Confirm New Password *']")).isDisplayed();
        boolean confirmPassword = getDriver().findElement(By.name("ConfirmPassword")).isDisplayed();
        boolean newPassword = getDriver().findElement(By.name("NewPassword")).isDisplayed();
        assertTrue(newPasswordLabel & confirmPasswordLabel & confirmPassword & newPassword, "Change password section is not contains New and Confirm password fields\n--->TestCase Fail<---");
        System.out.println("Change password section is contains New and Confirm password fields\n---> TestCase Pass<---");
    }

    @Then("Note text must be available for password change {string}")
    public void noteTextMustBeAvailableForPasswordChange(String testCase) {
        System.out.println(testCase);
//        String expectedText = "Note:To ensure the security of your account, your password must be at least 8 characters long and include at least one number, one letter, and one special character. The following special characters are allowed: !, @, #, $, %, &, *, (, ), _, ., ;, :, ^, +.";
        String expectedText = "Note:To keep your account secure, your password must be between 12 and 30 characters long and include at least one number, one letter, and one special character. The allowed special characters are: !, @, #, $, %, &, *, (, ), _, ., ;, :, ^, +.";
        String noteText = getDriver().findElement(By.xpath("//div[@class='col-6']/following-sibling::small")).getText();
        System.out.println("Note : - " + noteText);
        assertEquals(noteText, expectedText, "Note is not shown properly\n--->TestCase Fail<---");
        
    }

    @Then("Remove MFA Configuration and Configure MFA Option available In security Page")
    public void removeMFAConfigurationAndConfigureMFAOptionAvailableInSecurityPage() {
        
        boolean removeMFAConfiguration = getDriver().findElement(By.xpath("//label[text()[normalize-space()='Remove MFA Configuration']]")).isDisplayed();
        boolean configureMFA = getDriver().findElement(By.xpath("//label[text()[normalize-space()='Configure MFA']]")).isDisplayed();
        boolean recoveryOptionFieldText = getDriver().findElement(By.xpath("//small[text()='BACKUP VERIFICATION CODES']")).isDisplayed();
        assertTrue(removeMFAConfiguration & configureMFA & recoveryOptionFieldText, "Both options are Unavailable\n--->TestCase Fail<---");
        
    }

    @Then("Generate new Codes Button must be available {string}")
    public void generateNewCodesButtonMustBeAvailable(String testCase) {
        System.out.println(testCase);
        boolean generateNewCodesButton = getDriver().findElement(By.xpath("//button[text()='Generate new codes']")).isDisplayed();
        assertTrue(generateNewCodesButton, "Generate new codes button is Unavailable\n--->TestCase Fail<---");
        
    }

    @Then("Backup verification codes window should be appeared {string}")
    public void backupVerificationCodesWindowShouldBeAppeared(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean recoveryCodesWindow = getDriver().findElement(By.id("RecoveryCodes")).isDisplayed();
        assertTrue(recoveryCodesWindow, "Recovery Codes Window is not Appeared\n--->TestCase Fail<---");
        System.out.println("Recovery Codes Window is Appeared\n---> TestCase Pass<---");
    }

    @Then("Backup verification codes window must be contain description, Recovery codes, Notes, download and copy button {string}")
    public void backupVerificationCodesWindowMustBeContainDescriptionRecoveryCodesNotesDownloadAndCopyButton(String testCase) {
        System.out.println(testCase);
        String descriptionContent = "These codes can be used to access your prolaborate account if you have trouble signing in.";
        String note1Content = "1. Each code can be used only once.";
        String note2Content = "2. For security reasons these codes will not be displayed again.";
        String note3Content = "3. Do not share these codes with anyone.";
        boolean description;
        try {
            description = getDriver().findElement(By.xpath("//div[text()='" + descriptionContent + "']")).isDisplayed();
        } catch (Exception e) {
            description = false;
        }
        boolean notesHead;
        boolean note1;
        boolean note2;
        boolean note3;
        try {
            notesHead = getDriver().findElement(By.xpath("//b[text()='Note:']")).isDisplayed();
            note1 = getDriver().findElement(By.xpath("//p[text()='" + note1Content + "']")).isDisplayed();
            note2 = getDriver().findElement(By.xpath("//p[text()='" + note2Content + "']")).isDisplayed();
            note3 = getDriver().findElement(By.xpath("//p[text()='" + note3Content + "']")).isDisplayed();
        } catch (Exception e) {
            notesHead = false;
            note1 = false;
            note2 = false;
            note3 = false;
        }

        List<String> codes = new ArrayList<>();
        List<WebElement> recoveryCodes = getDriver().findElements(By.xpath("//ul[@class='recovery-codes']/li"));
        for (WebElement recoveryCode : recoveryCodes) {
            codes.add(recoveryCode.getText());
        }
        Set<String> s = new HashSet<>(codes);
        boolean numberOfCodes = recoveryCodes.size() == s.size();
        boolean downloadButton;
        boolean copyButton;
        try {
            downloadButton = getDriver().findElement(By.xpath("//button[text()='Download']")).isDisplayed();
            copyButton = getDriver().findElement(By.xpath("//button[text()='Copy']")).isDisplayed();
        } catch (Exception e) {
            downloadButton = false;
            copyButton = false;
        }
        boolean tipMessage;
        try {
            tipMessage = getDriver().findElement(By.xpath("//div[text()='You can close this pop-up after you download or copy the codes.']")).isDisplayed();
        } catch (Exception e) {
            tipMessage = false;
        }
        System.out.println("Description is available - " + description);
        System.out.println("Recovery Codes are available and Distinct - " + numberOfCodes);
        System.out.println("Notes are available - " + note1 + note2 + note3);
        System.out.println("Download and Copy are available - " + downloadButton + copyButton);
        System.out.println("help message is available - " + tipMessage);
        assertTrue(description & notesHead & note1 & note2 & note3 & numberOfCodes & tipMessage, "Description, Recovery Codes, Notes are Unavailable\n--->TestCase Fail<---");
        System.out.println("Description, Recovery Codes, Notes are Available\n---> TestCase Pass<---");
    }

    @Then("It shown download file {string}")
    public void itShownDownloadFile(String fileName) {
        
        sleep();
        boolean fileDownloaded = FileUtil.isFileDownloaded(fileName, 60);
        assertTrue(fileDownloaded, "File is not downloaded\n--->TestCase Fail<---");
        System.out.println("File is downloaded Successfully\n---> TestCase Pass<---");
    }

    @Then("Proper message should be shown for copied confirmation")
    public void properMessageShouldBeShownForCopiedConfirmation() {
        
        String tooltipMessage = getDriver().findElement(By.xpath("//div[@role='tooltip']")).getText();
        System.out.println(tooltipMessage);
        assertEquals(tooltipMessage, "Copied to clipboard", "Confirmation for copy is not shown\n--->TestCase Fail<---");
        System.out.println("Confirmation message is appeared\n---> TestCase Pass<---");
    }

    @Then("Backup verification codes window must be contain close button {string}")
    public void backupVerificationCodesWindowMustBeContainCloseButton(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean closeButton = getDriver().findElement(By.xpath("//h1[@id='RecoveryCodesLabel']/following-sibling::button[contains(@class,'close')]")).isDisplayed();
        System.out.println(getDriver().findElement(By.xpath("//h1[@id='RecoveryCodesLabel']")).getText());
        assertTrue(closeButton, "Close button is unavailable in Backup verification codes window \n--->TestCase Fail<---");
        System.out.println("Close button is Available in Backup verification codes window\n---> TestCase Pass<---");
    }

    @Then("Backup verification codes window should be disappear {string}")
    public void backupVerificationCodesWindowShouldBeDisappear(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean recoveryCodesWindow;
        try {
            recoveryCodesWindow = getDriver().findElement(By.id("RecoveryCodes")).isDisplayed();
        } catch (Exception e) {
            recoveryCodesWindow = false;
        }
        assertFalse(recoveryCodesWindow, "Recovery Codes Window is not closed\n--->TestCase Fail<---");
        System.out.println("Recovery Codes Window is Closed\n---> TestCase Pass<---");
    }

    @Then("It should be shown you last time you generated new code {string}")
    public void itShouldBeShownYouLastTimeYouGeneratedNewCode(String testCase) {
        System.out.println(testCase);
        String lastRecoveredDate = getDriver().findElement(By.id("lblLastRecoveredDate")).getText();
        assertEquals(lastRecoveredDate, "Generated just now", "Last time generated new code is not shown\n--->TestCase Fail<---");
        System.out.println("Last time generated new code is shown\n---> TestCase Pass<---");
    }

    @Then("New backup verification code should be shown {string}")
    public void newBackupVerificationCodeShouldBeShown(String testCase) {
        System.out.println(testCase);
        List<String> backupVarificationCode2 = new ArrayList<>();
        List<WebElement> verificationCodes = getDriver().findElements(By.xpath("//ul[@id='copyCode']/li"));
        for (WebElement verificationCode : verificationCodes) {
            backupVarificationCode2.add(verificationCode.getText());
        }
        System.out.println("Old backup - " + MFASteps.backupVarificationCode);
        System.out.println("New backup - " + backupVarificationCode2);
        for (String verificationCode : backupVarificationCode2) {
            boolean contains = MFASteps.backupVarificationCode.contains(verificationCode);
            assertFalse(contains, "New Back Verification Code is contains Old Back Verification Code\n--->TestCase Fail<---");
        }
        System.out.println("New Back Verification Code is not contains Old Back Verification Code\n---> TestCase Pass<---");
    }

    @Then("Multi-Factor Authentication section must be contain Reset button {string}")
    public void multiFactorAuthenticationSectionMustBeContainResetButton(String testCase) {
        System.out.println(testCase);
        boolean resetMfaButton = getDriver().findElement(By.id("btnResetMFA")).isDisplayed();
        assertTrue(resetMfaButton, "Rest Button is Unavailable\n--->TestCase Fail<---");
        System.out.println("Rest Button is Available\n---> TestCase Pass<---");
    }

    @Then("Tooltip message should be shown when mouseover the remove MFA configuration button")
    public void tooltipMessageShouldBeShownWhenMouseoverTheRemoveMFAConfigurationButton() {
        
        WebElement removeMfaConfigurationButton = getDriver().findElement(By.xpath("//label[text()[normalize-space()='Remove MFA Configuration']]"));
        mouseHover(removeMfaConfigurationButton);
        sleep();
        String tooltipMessage = getDriver().findElement(By.xpath("//div[@role='tooltip']")).getText();
        System.out.println(tooltipMessage);
        assertEquals(tooltipMessage, "MFA is Enforced. You can not Disable MFA", "Tootip Message is not shown\n--->TestCase Fail<---");
        System.out.println("Tootip Message is appeared\n---> TestCase Pass<---");
    }

    @Then("Change password security page must be contains button for back to my profile")
    public void changePasswordSecurityPageMustBeContainsButtonForBackToMyProfile() {
        
        WebElement goBackToMyProfile = getDriver().findElement(By.linkText("Go Back to My Profile"));
        assertTrue(goBackToMyProfile.isDisplayed(), "Back to profile button is not available\n--->TestCase Fail<---");
        System.out.println("Back to profile button is available\n---> TestCase Pass<---");
    }

    @Then("Security link should not be available")
    public void securityLinkShouldNotBeAvailable() {
        
        int securityFieldHeader = getDriver().findElements(By.xpath("//h3[text()='Security']")).size();
        System.out.println("Security field header is shown : " + securityFieldHeader);
        assertEquals(securityFieldHeader, 0, "Security field header is available\n--->TestCase Fail<---");
        System.out.println("Security field header is Unavailable\n--->TestCase Pass<---");
    }

    @Then("Edit page should not contains MFA Enforced toggle button")
    public void editPageShouldNotContainsMFAEnforcedToggleButton() {
        waitForAppReady();
        try {
            boolean mfaEnforcedLabel = getDriver().findElement(By.xpath("//label[text()='MFA Enforced']")).isDisplayed();
            boolean mfaEnabledToggle = getDriver().findElement(By.id("isMFAEnabled")).isDisplayed();
            assertFalse(mfaEnforcedLabel & mfaEnabledToggle, "Toggle button is available\n--->TestCase Fail<---");
            System.out.println("Toggle button is Unavailable \n--->TestCase Pass<---");
        } catch (Exception e) {
            System.out.println("Toggle button is Unavailable \n--->TestCase Pass<---");
        }
    }

    @Then("User should be navigate to Repositories page")
    public void userShouldBeNavigateToRepositoriesPage() {
        waitForAppReady();
        waitForCommonLoader();

        boolean page = getDriver().findElement(By.tagName("app-repository-management-page")).isDisplayed();
        assertTrue(page, "User is not redirected to appropriate page\n--->TestCase Fail<---");
    }
}