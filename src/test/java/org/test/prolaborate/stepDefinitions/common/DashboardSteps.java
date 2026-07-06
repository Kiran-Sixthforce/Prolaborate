package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class DashboardSteps extends BaseSteps {
    public static Map<String, List<String>> repositoryDashboards = new HashMap<>();

    @And("^Note the (all|active) Dashboards name in Dashboards page of \"([^\"]*)\"$")
    public void noteTheDashboardsNameInDashboardsPageOf(String basedON, String repositoryName) {
        List<String> dashboardNames = new ArrayList<>();
        sleep();
        int columnNumber = -1;
        List<WebElement> dashboardTableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (int i = 0; i < dashboardTableHeaders.size(); i++) {
            if (dashboardTableHeaders.get(i).getText().equalsIgnoreCase("Status")) {
                columnNumber = i + 1; // XPath is 1-based index
                break;
            }
        }
        System.out.println(columnNumber);
        List<WebElement> dashboardStatausList = getDriver().findElements(By.xpath("//td[" + columnNumber + "]"));
        switch (basedON) {
            case "all" -> {
                List<WebElement> usersName = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));
                for (WebElement user : usersName) {
                    dashboardNames.add(user.getText());
                }
            }
            case "active" -> {
                for (int i = 0; i < dashboardStatausList.size(); i++) {
                    int j = i + 1;
                    if (dashboardStatausList.get(i).getText().equals("Active")) {
                        dashboardNames.add(getDriver().findElement(By.xpath("(//td[2]//a//span[text()])[" + j + "]")).getText());
                    }
                }
            }

        }
        repositoryDashboards.put(repositoryName, dashboardNames);
        for (Map.Entry<String, List<String>> entry : repositoryDashboards.entrySet()) {
            System.out.println("Repository: " + entry.getKey());
            System.out.println("Dashboards: " + entry.getValue());
        }
    }

}
