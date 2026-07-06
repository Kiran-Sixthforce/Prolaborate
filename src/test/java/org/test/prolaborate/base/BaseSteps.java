package org.test.prolaborate.base;

import org.openqa.selenium.WebDriver;
import prolaborate.core.driver.DriverManager;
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

@SuppressWarnings("unused")
public class BaseSteps {

    private static final ThreadLocal<PageObjectManager> PAGE_OBJECTS = new ThreadLocal<>();

    public void initPage() {
        WebDriver driver = DriverManager.getDriver();
        PAGE_OBJECTS.set(new PageObjectManager(driver));
    }

    public void clearPages() {
        PAGE_OBJECTS.remove();
    }

    private PageObjectManager pages() {
        PageObjectManager pageObjectManager = PAGE_OBJECTS.get();
        if (pageObjectManager == null) {
            throw new IllegalStateException("Page objects are not initialized for this thread");
        }
        return pageObjectManager;
    }

    protected LoginPage loginPage() {
        return pages().loginPage();
    }

    protected DashboardPage dashboardPage() {
        return pages().dashboardPage();
    }

    protected BurgerMenuPage burgerMenuPage() {
        return pages().burgerMenuPage();
    }

    protected BaseAddUserPage baseAddUserPage() {
        return pages().baseAddUserPage();
    }

    protected PortalAddUserPage portalAddUserPage() {
        return pages().portalAddUserPage();
    }

    protected RepositoryAddUserPage repositoryAddUserPage() {
        return pages().repositoryAddUserPage();
    }

    protected AccessPermissionPage accessPermissionPage() {
        return pages().accessPermissionPage();
    }

    protected ArtifactsOverviewPage artifactsOverviewPage() {
        return pages().artifactsOverviewPage();
    }

    protected UsersPage usersPage() {
        return pages().usersPage();
    }

    protected BaseUserGroupPage baseUserGroupPage() {
        return pages().baseUserGroupPage();
    }

    protected UserGroupManagementPage userGroupManagementPage() {
        return pages().userGroupManagementPage();
    }

    protected LicensesPage licensesPage() {
        return pages().licensesPage();
    }

    protected TopNavigationBar topNavigationBar() {
        return pages().topNavigationBar();
    }

    protected CreateDashboardPage createDashboardPage() {
        return pages().createDashboardPage();
    }

    protected RepositoryPage repositoryPage() {
        return pages().repositoryPage();
    }

    protected AccessControlProfilePage accessControlProfilePage() {
        return pages().accessControlProfilePage();
    }

    protected AddRepositoryPage addRepositoryPage() {
        return pages().addRepositoryPage();
    }

    protected MyProfilePage myProfilePage() {
        return pages().myProfilePage();
    }

    protected SignUpSettingsPage signUpSettingsPage() {
        return pages().signUpSettingsPage();
    }

}
