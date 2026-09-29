package prolaborate.utils;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;

import static prolaborate.core.driver.DriverManager.getDriver;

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

    public static void scroll(By locator) {
        scroll(getDriver().findElement(locator));
    }

    public static void scroll(WebElement element) {
        ((JavascriptExecutor) getDriver())
                .executeScript(
                        "arguments[0].scrollIntoView({block:'center', inline:'nearest'});",
                        element);
    }

    public static void mouseHoverUsingJS(WebElement element) {
        String js = "var ev = new MouseEvent('mouseover', {bubbles: true, cancelable: true}); " +
                "arguments[0].dispatchEvent(ev);";
        ((JavascriptExecutor) getDriver()).executeScript(js, element);
    }

}
