package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;

public class MyProfilePage extends BasePage {

    private static final By MY_PROFILE_REPO_GROUP_SECTION = By.xpath("//h3[text()='Repository and User Group Membership']");
    private static final By MY_PROFILE_REPOSITORIES = By.xpath("./following-sibling::h5");

    public MyProfilePage(WebDriver driver) {
        super(driver);
    }

    public List<String> getAssociatedRepositoryNames() {
        List<String> repositoriesShown = new ArrayList<>();
        WebElement table = driver.findElement(MY_PROFILE_REPO_GROUP_SECTION);
        List<WebElement> associatedRepositories = table.findElements(MY_PROFILE_REPOSITORIES);
        for (WebElement repository : associatedRepositories) {
            repositoriesShown.add(repository.getText());
        }
        return repositoriesShown;
    }

    public List<String> getAssociatedGroupsForRepository(String repositoryName) {
        List<String> names = new ArrayList<>();
        WebElement table = driver.findElement(MY_PROFILE_REPO_GROUP_SECTION);
        List<WebElement> associatedGroups = table.findElements(By.xpath("//h5/span[normalize-space(text())='" + repositoryName + "']/../following-sibling::table[1]//tr/td[2]//tr/td"));
        for (WebElement group : associatedGroups) {
            names.add(group.getText());
        }
        return names;
    }
}
