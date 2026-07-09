package org.test.prolaborate.base;

import org.openqa.selenium.WebDriver;
import prolaborate.pages.*;
import prolaborate.pages.components.TopNavigationBar;

public final class PageObjectManager {

    private final WebDriver driver;

    private LoginPage loginPageInstance;
    private AccessPermissionPage accessPermissionPageInstance;
    private TopNavigationBar topNavigationBarInstance;
    private CreateDashboardPage createDashboardPageInstance;
    private RepositoryPage repositoryPageInstance;
    private MyProfilePage myProfilePageInstance;
    private ArtifactPropertiesPage artifactPropertiesPageInstance;

    public PageObjectManager(WebDriver driver) {
        this.driver = driver;
    }

    public LoginPage loginPage() {
        if (loginPageInstance == null) {
            loginPageInstance = new LoginPage(driver);
        }
        return loginPageInstance;
    }

    public AccessPermissionPage accessPermissionPage() {
        if (accessPermissionPageInstance == null) {
            accessPermissionPageInstance = new AccessPermissionPage(driver);
        }
        return accessPermissionPageInstance;
    }

    public ArtifactPropertiesPage artifactPropertiesPage() {
        if (artifactPropertiesPageInstance == null) {
            artifactPropertiesPageInstance = new ArtifactPropertiesPage(driver);
        }
        return artifactPropertiesPageInstance;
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

    public MyProfilePage myProfilePage() {
        if (myProfilePageInstance == null) {
            myProfilePageInstance = new MyProfilePage(driver);
        }
        return myProfilePageInstance;
    }

}
