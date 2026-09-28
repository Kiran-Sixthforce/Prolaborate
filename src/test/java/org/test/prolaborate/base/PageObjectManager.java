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
    private SurveyManagerPage surveyManagerPageInstance;
    private MySurveysPage mySurveysPageInstance;
    private ManageSurveysPage manageSurveysPageInstance;
    private CreateSurveyPage createSurveyPageInstance;
    private SurveyDetailPage surveyDetailPageInstance;
    private SurveyResponsesPage surveyResponsesPageInstance;
    private SurveyRespondPage surveyRespondPageInstance;
    private SurveyTemplatesPage surveyTemplatesPageInstance;
    private ReviewPage reviewPageInstance;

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

    public SurveyManagerPage surveyManagerPage() {
        if (surveyManagerPageInstance == null) {
            surveyManagerPageInstance = new SurveyManagerPage(driver);
        }
        return surveyManagerPageInstance;
    }

    public MySurveysPage mySurveysPage() {
        if (mySurveysPageInstance == null) {
            mySurveysPageInstance = new MySurveysPage(driver);
        }
        return mySurveysPageInstance;
    }

    public ManageSurveysPage manageSurveysPage() {
        if (manageSurveysPageInstance == null) {
            manageSurveysPageInstance = new ManageSurveysPage(driver);
        }
        return manageSurveysPageInstance;
    }

    public CreateSurveyPage createSurveyPage() {
        if (createSurveyPageInstance == null) {
            createSurveyPageInstance = new CreateSurveyPage(driver);
        }
        return createSurveyPageInstance;
    }

    public SurveyDetailPage surveyDetailPage() {
        if (surveyDetailPageInstance == null) {
            surveyDetailPageInstance = new SurveyDetailPage(driver);
        }
        return surveyDetailPageInstance;
    }

    public SurveyResponsesPage surveyResponsesPage() {
        if (surveyResponsesPageInstance == null) {
            surveyResponsesPageInstance = new SurveyResponsesPage(driver);
        }
        return surveyResponsesPageInstance;
    }

    public SurveyRespondPage surveyRespondPage() {
        if (surveyRespondPageInstance == null) {
            surveyRespondPageInstance = new SurveyRespondPage(driver);
        }
        return surveyRespondPageInstance;
    }

    public SurveyTemplatesPage surveyTemplatesPage() {
        if (surveyTemplatesPageInstance == null) {
            surveyTemplatesPageInstance = new SurveyTemplatesPage(driver);
        }
        return surveyTemplatesPageInstance;
    }

    public ReviewPage reviewPage() {
        if (reviewPageInstance == null) {
            reviewPageInstance = new ReviewPage(driver);
        }
        return reviewPageInstance;
    }

}
