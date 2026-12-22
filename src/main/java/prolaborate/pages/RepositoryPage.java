package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.List;
import java.util.Objects;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class RepositoryPage extends  BasePage{

    private final WebDriverWait wait;

    public RepositoryPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    private boolean isRepositoryAlreadyOpen(String repoName) {
        List<WebElement> header = getDriver().findElements(By.cssSelector("span.repo-browser-header-name"));

        return !header.isEmpty() && header.get(0).getText().equals(repoName);
    }

    private void openRepositoryFromList(String repoName) {

        waitForCommonLoader();
        waitUntilVisible(By.cssSelector("a[aria-label='Repository List Link']"));
        List<WebElement> repoListLink = getDriver().findElements(By.cssSelector("a[aria-label='Repository List Link']"));

        if (!repoListLink.isEmpty()) {
            repoListLink.get(0).click();
        }

        wait.until(ExpectedConditions.visibilityOfElementLocated(By.cssSelector("tbody.p-datatable-tbody tr")));

        wait.until(ExpectedConditions.elementToBeClickable(By.xpath("//span[normalize-space()='" + repoName + "']"))).click();
    }

    public void openRepository(String repoName) {

        if (isRepositoryAlreadyOpen(repoName)) {
            System.out.println("Proper Repository Already Opened");
            return;
        }

        openRepositoryFromList(repoName);
//        By browserSidePanel = By.xpath("//div[contains(@class,'browser-bar')]");
//        WebElement panel = waitUntilVisible(browserSidePanel);
//        boolean contains = Objects.requireNonNull(panel.getAttribute("class")).contains("open");
//        if (!contains){
//            panel.findElement(By.xpath(".//button[@aria-label='Toggle Repository Browser']")).click();
//        }
//        waitUntil(() -> getDriver().findElement(By.cssSelector("span.repo-browser-header-name")).getText().equals(repoName));
//        wait.until(ExpectedConditions.textToBePresentInElementLocated(By.cssSelector("span.repo-browser-header-name"), repoName));
            waitForLoaderWithin(By.xpath("//app-repository-browser"));
        System.out.println("Proper Repository Opened");
    }

    public List<String> getRepositoryUserEmailsFromTable() {
        List<String> usersMail = new java.util.ArrayList<>();
        for (WebElement webElement : driver.findElements(By.xpath("//td[3]//span[text()]"))) {
            usersMail.add(webElement.getText());
        }
        return usersMail;
    }
}
