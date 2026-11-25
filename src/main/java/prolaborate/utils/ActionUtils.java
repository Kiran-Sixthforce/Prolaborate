package prolaborate.utils;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class ActionUtils {

    public static void mouseHover(WebElement element) {
        Actions act = new Actions(getDriver());
        act.moveToElement(element).build().perform();
    }

    public static void doubleClick(WebElement element) {
        Actions act = new Actions(getDriver());
        act.doubleClick(element).build().perform();
    }

    public static void leftClick(WebElement element) {
        Actions act = new Actions(getDriver());
        act.click(element).build().perform();
    }
    public static void enter() {
        Actions act = new Actions(getDriver());
        act.sendKeys(Keys.ENTER).build().perform();
    }

    public static void paste() {
        Actions actions = new Actions(getDriver());
        actions.keyDown(Keys.CONTROL)
                .sendKeys("v")
                .keyUp(Keys.CONTROL)
                .perform();
    }

    //following selectAll and copy methods added by saravanan

    public static void copy() {
        Actions actions = new Actions(getDriver());
        actions.keyDown(Keys.CONTROL)
                .sendKeys("c")
                .keyUp(Keys.CONTROL)
                .perform();
    }

    public static void selectAll() {
        Actions actions = new Actions(getDriver());
        actions.keyDown(Keys.CONTROL)
                .sendKeys("a")
                .keyUp(Keys.CONTROL)
                .perform();
    }

    public static void scroll(By locator) {
        scroll(getDriver().findElement(locator));
    }

    public static void scroll(WebElement element) {
        ((JavascriptExecutor) getDriver())
                .executeScript(
                        "arguments[0].scrollIntoView({" +
                                "block:'center'," +
                                "inline:'nearest'," +
                                "behavior:'instant'" +
                                "});",
                        element);
    }

    public static void scrollWithinContainer(WebElement container, WebElement target) {

        ((JavascriptExecutor) getDriver()).executeScript(
                "const container = arguments[0];" +
                        "const target = arguments[1];" +
                        "const c = container.getBoundingClientRect();" +
                        "const t = target.getBoundingClientRect();" +
                        "container.scrollTop += " +
                        "(t.top + t.height / 2) -" +
                        "(c.top + container.clientTop +" +
                        "container.clientHeight / 2);",
                container, target);
    }


    public static void mouseHoverUsingJS(WebElement element) {
        String js = "var ev = new MouseEvent('mouseover', {bubbles: true, cancelable: true}); " +
                "arguments[0].dispatchEvent(ev);";
        ((JavascriptExecutor) getDriver()).executeScript(js, element);
    }

    public static void dragAndDrop(By sourceLocator, By targetLocator, boolean waitForPlaceholder) {

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(10));

        WebElement source = wait.until(ExpectedConditions.visibilityOfElementLocated(sourceLocator));

        WebElement target = wait.until(ExpectedConditions.visibilityOfElementLocated(targetLocator));

        Actions action = new Actions(getDriver());

        action.clickAndHold(source)
                .moveToElement(target)
                .pause(Duration.ofMillis(700))
                .perform();

        // Wait until the dynamic drop placeholder is created
        if (waitForPlaceholder) {
            wait.until(driver ->
                    driver.findElements(
                            By.xpath(
                                    targetLocator.toString().replace(
                                            "By.xpath: ", ""
                                    ) + "/div[contains(@class,'dnd-placeholder-ref')]"
                            )
                    ).stream().anyMatch(WebElement::isDisplayed)
            );
        }

        new Actions(getDriver()).release().perform();

        sleep(2000);
    }
}
