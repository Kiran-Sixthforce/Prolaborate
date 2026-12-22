package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.When;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.test.prolaborate.base.BaseSteps;

import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.*;

public class RepositorySteps extends BaseSteps {
    public static List<String> repositoryName = null;

    @When("User open repository")
    public void user_open_repository() {
        waitForRepositoryPage();
        repositoryPage().openRepository("Test Repository");
    }

    @And("User open {string} Repository in Repositories page")
    public void userOpenRepositoryInRepositoriesPage(String repositoryName) {

        waitForRepositoryPage();
        repositoryPage().openRepository(repositoryName);

//        waitForAppReady();
//        waitForCommonLoader();
//        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(30));
//        WebElement element = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath("//table//tbody//tr[1]")));
//        wait.until(driver -> !element.getAttribute("class").contains("disable"));
//        getDriver().findElement(By.xpath("//td[1]//a//span[text()='" + repositoryName + "']")).click();
//        System.out.println("Repository opened");
    }

    @And("^Note (all|active) the repositories names$")
    public void noteAllTheRepositoriesNames(String basedON) {
        sleep();
        int columnNumber = -1;
        List<WebElement> repositoryTableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (int i = 0; i < repositoryTableHeaders.size(); i++) {
            if (repositoryTableHeaders.get(i).getText().equalsIgnoreCase("Status")) {
                columnNumber = i + 1; // XPath is 1-based index
                break;
            }
        }
        List<WebElement> repositoryStatausList = getDriver().findElements(By.xpath("//td[" + columnNumber + "]"));
        repositoryName = new ArrayList<>();
        switch (basedON) {
            case "all" -> {
                List<WebElement> repositories = getDriver().findElements(By.xpath("//td[1]//a//span[text()]"));
                for (WebElement repository : repositories) {
                    repositoryName.add(repository.getText());
                }
            }
            case "active" -> {
                for (int i = 0; i < repositoryStatausList.size(); i++) {
                    int j = i + 1;
                    if (repositoryStatausList.get(i).getText().equals("Active")) {
                        repositoryName.add(getDriver().findElement(By.xpath("(//td[1])[" + j + "]")).getText().trim());
                    }
                }
            }

        }
        System.out.println(repositoryName);

    }

    @And("Create Repository with:")
    public void createRepositoryWith(@NonNull DataTable table) {
        sleep();
        Map<String, String> inputMap = table.asMap(String.class, String.class);

        String repository_name = inputMap.get("Repository Name");
        if (repository_name != null && !repository_name.isEmpty()) {
            WebElement inputField = getDriver().findElement(By.xpath("//label[text()='Repository Name *']//following::input[1]"));
            inputField.clear();
            inputField.sendKeys(repository_name);
        }

        String status = inputMap.get("Status");
        if (status != null && !status.isEmpty()) {
            if (status.equalsIgnoreCase("Active")) {
                boolean enableRequiredAuthentication = getDriver().findElement(By.id("activeRepository")).isSelected();
                if (!enableRequiredAuthentication) {
                    getDriver().findElement(By.id("activeRepository")).click();
                }

            }
            if (status.equalsIgnoreCase("Inactive")) {
                boolean enableRequiredAuthentication = getDriver().findElement(By.id("activeRepository")).isSelected();
                if (enableRequiredAuthentication) {
                    getDriver().findElement(By.id("activeRepository")).click();
                }

            }
        }


        String Model_name = inputMap.get("Model Name");
        if (Model_name != null && !Model_name.isEmpty()) {
            WebElement inputField = getDriver().findElement(By.xpath("//label[text()='Model Name *']//following::input[1]"));
            inputField.clear();
            inputField.sendKeys(Model_name);
        }

        String Protocol_type = inputMap.get("Protocol");
        if (Protocol_type != null && !Protocol_type.isEmpty()) {
            WebElement dropdown = getDriver().findElement(By.xpath("//label[contains(text(),'Protocol')]/following-sibling::app-select/ng-select"));
            dropdown.click();
            getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='"+Protocol_type+"://']")).click();
        }

        String server = inputMap.get("Server");
        if (server != null && !server.isEmpty()) {
            WebElement inputField = getDriver().findElement(By.xpath("//label[text()='Server *']//following::input[1]"));
            inputField.clear();
            inputField.sendKeys(server);
        }

        String port = inputMap.get("Port");
        if (port != null && !port.isEmpty()) {
            WebElement inputField = getDriver().findElement(By.xpath("//label[text()='Port *']//following::input[1]"));
            inputField.clear();
            inputField.sendKeys(port);
        }

        String model_security = inputMap.get("Model Security");
        if (model_security != null && !model_security.isEmpty()) {
            if (model_security.equals("Enabled")) {
                scroll(By.id("enableRequiredAuthendication"));
                boolean enableRequiredAuthentication = getDriver().findElement(By.id("enableRequiredAuthendication")).isSelected();
                if (!enableRequiredAuthentication) {
                    getDriver().findElement(By.id("enableRequiredAuthendication")).click();
                }

            }
            if (model_security.equals("Disabled")) {
                boolean enableRequiredAuthentication = getDriver().findElement(By.id("enableRequiredAuthendication")).isSelected();
                if (enableRequiredAuthentication) {
                    getDriver().findElement(By.id("enableRequiredAuthendication")).click();
                }

            }
        }

        String userID = inputMap.get("UserID");
        if (userID != null && !userID.isEmpty()) {
            WebElement inputField = getDriver().findElement(By.xpath("//label[text()='UserID *']//following::input[1]"));
            inputField.clear();
            inputField.sendKeys(userID);
        }

        String password = inputMap.get("Password");
        if (password != null && !password.isEmpty()) {
            WebElement inputField = getDriver().findElement(By.xpath("//label[text()='Password ']//following::input[1]"));
            inputField.clear();
            inputField.sendKeys(password);
        }

    }
}
