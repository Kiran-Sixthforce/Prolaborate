package org.test.prolaborate.base;

import org.openqa.selenium.WebDriver;
import prolaborate.core.driver.DriverManager;
import prolaborate.pages.*;
import prolaborate.pages.components.TopNavigationBar;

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

    protected AccessPermissionPage accessPermissionPage() {
        return pages().accessPermissionPage();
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

    protected MyProfilePage myProfilePage() {
        return pages().myProfilePage();
    }

    protected ArtifactPropertiesPage artifactPropertiesPage() {
        return pages().artifactPropertiesPage();
    }

    protected SurveyManagerPage surveyManagerPage() {
        return pages().surveyManagerPage();
    }

    protected MySurveysPage mySurveysPage() {
        return pages().mySurveysPage();
    }

    protected ManageSurveysPage manageSurveysPage() {
        return pages().manageSurveysPage();
    }

    protected CreateSurveyPage createSurveyPage() {
        return pages().createSurveyPage();
    }

    protected SurveyDetailPage surveyDetailPage() {
        return pages().surveyDetailPage();
    }

    protected SurveyResponsesPage surveyResponsesPage() {
        return pages().surveyResponsesPage();
    }

    protected SurveyRespondPage surveyRespondPage() {
        return pages().surveyRespondPage();
    }

    protected SurveyTemplatesPage surveyTemplatesPage() {
        return pages().surveyTemplatesPage();
    }

    protected ReviewPage reviewPage() { return pages().reviewPage(); }

}
