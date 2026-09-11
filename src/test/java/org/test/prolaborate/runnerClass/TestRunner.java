package org.test.prolaborate.runnerClass;

import io.cucumber.testng.AbstractTestNGCucumberTests;
import io.cucumber.testng.CucumberOptions;

@CucumberOptions(
        features = "src/test/resources/featureFiles/surveyManager/SurveyParticipants.feature",

        glue = {"org.test.prolaborate.stepDefinitions",
                "org.test.prolaborate.hooks"},

        plugin = {"pretty",
                "com.aventstack.extentreports.cucumber.adapter.ExtentCucumberAdapter:"},
        dryRun = false,
        tags = "@TC-SURV-N308")
public class TestRunner extends AbstractTestNGCucumberTests {

}
