package prolaborate.utils;

import org.openqa.selenium.*;
import prolaborate.core.driver.DriverFactory;

import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;

public final class ClickUtils {

    private ClickUtils() {
    }

    public static void clickIfEnabled(WebElement el, String name) {

        scrollToCenter(el);

        if (isDisabled(el)) {
            throw new RuntimeException("Attempted to click disabled control: " + name);
        }

        try {
            el.click();

        } catch (ElementClickInterceptedException e) {

            System.out.println("Click intercepted for '" + name + "', using JavaScript click.");

            ((JavascriptExecutor) getDriver()).executeScript("arguments[0].click();", el);
        }
    }

    public static void clickFirstVisible(By locator, String name) {

        List<WebElement> elements = getDriver().findElements(locator);

        WebElement target = elements.stream()
                .filter(WebElement::isDisplayed)
                .findFirst()
                .orElseThrow(() ->
                        new RuntimeException("No visible element found for: " + name)
                );

        clickIfEnabled(target, name);
    }

    public static boolean isDisabled(WebElement el) {
        return !el.isEnabled()
                || el.getAttribute("disabled") != null
                || "true".equalsIgnoreCase(el.getAttribute("aria-disabled"));
    }

    public static void scrollToCenter(WebElement el) {
        ((JavascriptExecutor) getDriver())
                .executeScript("arguments[0].scrollIntoView({block:'center'});", el);
    }

    public static By buildLocator(String buttonName, String action) {

        if (action.contains("notification")) {
            return By.xpath(
                    "//a[@data-module='NotificationMenu' and @data-name=\"" + buttonName + "\"]");
        }

        if (action.equals("button")) {
            return By.xpath(
                    "//button[@aria-label='" + buttonName + "']" +
                            " | //button[.//span[normalize-space()='" + buttonName + "']]" +
                            " | //button[contains(@class,'p-button')]//span[contains(.,'" + buttonName + "')]" +
                            " | //button[normalize-space(text())='" + buttonName + "']" +
                            " | //a[contains(@class,'dropdown-item')]//span[normalize-space()='" + buttonName + "']" +
                            " | //a[contains(@class,'dropdown-toggle')]//span[normalize-space()='" + buttonName + "']" +
                            " | //a[@aria-label='" + buttonName + "']" +
                            " | //a[.//span[normalize-space()='" + buttonName + "']]" +
                            " | //a[.//fa-icon and .//span[normalize-space()='" + buttonName + "']]" +
                            " | //a[normalize-space(text())='" + buttonName + "']"
            );
        } else {
            return By.xpath(
                    "//button[@aria-label='" + buttonName + "']//fa-icon" +
                            " | //button[.//fa-icon and .//span[normalize-space()='" + buttonName + "']]"
            );
        }
    }
}
