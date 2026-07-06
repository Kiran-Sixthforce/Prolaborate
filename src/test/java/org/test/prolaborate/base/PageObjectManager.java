package org.test.prolaborate.base;

import org.openqa.selenium.WebDriver;
import prolaborate.pages.AccessControlProfilePage;
import prolaborate.pages.AccessPermissionPage;
import prolaborate.pages.AddRepositoryPage;
import prolaborate.pages.ArtifactsOverviewPage;
import prolaborate.pages.BurgerMenuPage;
import prolaborate.pages.CreateDashboardPage;
import prolaborate.pages.DashboardPage;
import prolaborate.pages.LicensesPage;
import prolaborate.pages.LoginPage;
import prolaborate.pages.MyProfilePage;
import prolaborate.pages.RepositoryPage;
import prolaborate.pages.SignUpSettingsPage;
import prolaborate.pages.UserGroupManagementPage;
import prolaborate.pages.components.TopNavigationBar;
import prolaborate.pages.userGroups.BaseUserGroupPage;
import prolaborate.pages.users.BaseAddUserPage;
import prolaborate.pages.users.PortalAddUserPage;
import prolaborate.pages.users.RepositoryAddUserPage;
import prolaborate.pages.users.UsersPage;

public final class PageObjectManager {

    private final WebDriver driver;

    private LoginPage loginPageInstance;
    private DashboardPage dashboardPageInstance;
    private BurgerMenuPage burgerMenuPageInstance;
    private BaseAddUserPage baseAddUserPageInstance;
    private PortalAddUserPage portalAddUserPageInstance;
    private RepositoryAddUserPage repositoryAddUserPageInstance;
    private AccessPermissionPage accessPermissionPageInstance;
    private ArtifactsOverviewPage artifactsOverviewPageInstance;
    private UsersPage usersPageInstance;
    private BaseUserGroupPage baseUserGroupPageInstance;
    private UserGroupManagementPage userGroupManagementPageInstance;
    private LicensesPage licensesPageInstance;
    private TopNavigationBar topNavigationBarInstance;
    private CreateDashboardPage createDashboardPageInstance;
    private RepositoryPage repositoryPageInstance;
    private AccessControlProfilePage accessControlProfilePageInstance;
    private AddRepositoryPage addRepositoryPageInstance;
    private MyProfilePage myProfilePageInstance;
    private SignUpSettingsPage signUpSettingsPageInstance;

    public PageObjectManager(WebDriver driver) {
        this.driver = driver;
    }

    public LoginPage loginPage() {
        if (loginPageInstance == null) {
            loginPageInstance = new LoginPage(driver);
        }
        return loginPageInstance;
    }

    public DashboardPage dashboardPage() {
        if (dashboardPageInstance == null) {
            dashboardPageInstance = new DashboardPage(driver);
        }
        return dashboardPageInstance;
    }

    public BurgerMenuPage burgerMenuPage() {
        if (burgerMenuPageInstance == null) {
            burgerMenuPageInstance = new BurgerMenuPage(driver);
        }
        return burgerMenuPageInstance;
    }

    public BaseAddUserPage baseAddUserPage() {
        if (baseAddUserPageInstance == null) {
            baseAddUserPageInstance = new BaseAddUserPage(driver);
        }
        return baseAddUserPageInstance;
    }

    public PortalAddUserPage portalAddUserPage() {
        if (portalAddUserPageInstance == null) {
            portalAddUserPageInstance = new PortalAddUserPage(driver);
        }
        return portalAddUserPageInstance;
    }

    public RepositoryAddUserPage repositoryAddUserPage() {
        if (repositoryAddUserPageInstance == null) {
            repositoryAddUserPageInstance = new RepositoryAddUserPage(driver);
        }
        return repositoryAddUserPageInstance;
    }

    public AccessPermissionPage accessPermissionPage() {
        if (accessPermissionPageInstance == null) {
            accessPermissionPageInstance = new AccessPermissionPage(driver);
        }
        return accessPermissionPageInstance;
    }

    public ArtifactsOverviewPage artifactsOverviewPage() {
        if (artifactsOverviewPageInstance == null) {
            artifactsOverviewPageInstance = new ArtifactsOverviewPage(driver);
        }
        return artifactsOverviewPageInstance;
    }

    public UsersPage usersPage() {
        if (usersPageInstance == null) {
            usersPageInstance = new UsersPage(driver);
        }
        return usersPageInstance;
    }

    public BaseUserGroupPage baseUserGroupPage() {
        if (baseUserGroupPageInstance == null) {
            baseUserGroupPageInstance = new BaseUserGroupPage(driver);
        }
        return baseUserGroupPageInstance;
    }

    public UserGroupManagementPage userGroupManagementPage() {
        if (userGroupManagementPageInstance == null) {
            userGroupManagementPageInstance = new UserGroupManagementPage(driver);
        }
        return userGroupManagementPageInstance;
    }

    public LicensesPage licensesPage() {
        if (licensesPageInstance == null) {
            licensesPageInstance = new LicensesPage(driver);
        }
        return licensesPageInstance;
    }

    public TopNavigationBar topNavigationBar() {
        if (topNavigationBarInstance == null) {
            topNavigationBarInstance = new TopNavigationBar(driver);
        }
        return topNavigationBarInstance;
    }

    public CreateDashboardPage createDashboardPage() {
        if (createDashboardPageInstance == null) {
            createDashboardPageInstance = new CreateDashboardPage(driver);
        }
        return createDashboardPageInstance;
    }

    public RepositoryPage repositoryPage() {
        if (repositoryPageInstance == null) {
            repositoryPageInstance = new RepositoryPage(driver);
        }
        return repositoryPageInstance;
    }

    public AccessControlProfilePage accessControlProfilePage() {
        if (accessControlProfilePageInstance == null) {
            accessControlProfilePageInstance = new AccessControlProfilePage(driver);
        }
        return accessControlProfilePageInstance;
    }

    public AddRepositoryPage addRepositoryPage() {
        if (addRepositoryPageInstance == null) {
            addRepositoryPageInstance = new AddRepositoryPage(driver);
        }
        return addRepositoryPageInstance;
    }

    public MyProfilePage myProfilePage() {
        if (myProfilePageInstance == null) {
            myProfilePageInstance = new MyProfilePage(driver);
        }
        return myProfilePageInstance;
    }

    public SignUpSettingsPage signUpSettingsPage() {
        if (signUpSettingsPageInstance == null) {
            signUpSettingsPageInstance = new SignUpSettingsPage(driver);
        }
        return signUpSettingsPageInstance;
    }
}
