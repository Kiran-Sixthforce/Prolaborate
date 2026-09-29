package prolaborate.utils;

import org.jspecify.annotations.Nullable;
import org.openqa.selenium.*;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.FluentWait;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;
import java.util.List;
import java.util.function.BooleanSupplier;

import static prolaborate.core.driver.DriverManager.getDriver;

public final class WaitUtils {

    private WaitUtils() {

    }

    public static void sleep(int ms) {
        try {
            Thread.sleep(ms);
        } catch (Exception ignored) {
        }
    }

    public static @Nullable String sleep() {
        sleep(1300);
        return null;
    }

    public static void waitForAppReady() {

        WebDriver driver = getDriver();

        Duration defaultImplicit = driver.manage().timeouts().getImplicitWaitTimeout();
        driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(0));

        try {
            new FluentWait<>(driver)
                    .withTimeout(Duration.ofSeconds(30))
                    .pollingEvery(Duration.ofMillis(300))
                    .ignoring(NoSuchElementException.class)
                    .ignoring(StaleElementReferenceException.class)
                    .until(d -> {
                        JavascriptExecutor js = (JavascriptExecutor) d;
                        // 1. Page ready (basic)
                        boolean pageReady = "complete".equals(
                                js.executeScript("return document.readyState")
                        );

                        // 2. Body loader
                        String bodyClass = d.findElement(By.tagName("body")).getAttribute("class");
                        boolean bodyReady = bodyClass == null || !bodyClass.contains("loader");

                        // 3. Loader visibility (FIXED)
                        boolean loadersGone = d.findElements(By.xpath(
                                "//*[contains(@class,'block-ui-wrapper')]"
                                        + " | //div[contains(@class,'p-progress-spinner')]"
                                        + " | //div[contains(@class,'overlay')]"
                        )).stream().noneMatch(WebElement::isDisplayed);

                        // 4. DOM stability check (IMPORTANT 🔥)
                        Long domCount1 = (Long) js.executeScript("return document.getElementsByTagName('*').length");
                        try {
                            Thread.sleep(100);
                        } catch (InterruptedException ignored) {
                        }
                        Long domCount2 = (Long) js.executeScript("return document.getElementsByTagName('*').length");

                        assert domCount1 != null;
                        boolean domStable = domCount1.equals(domCount2);

                        return bodyReady && loadersGone && pageReady && domStable;
                    });

        } finally {
            driver.manage().timeouts().implicitlyWait(defaultImplicit);
        }
    }

    public static void waitForCommonLoader() {

        WebDriver driver = getDriver();
        String loaderXPath =
                "//*[contains(@class,'block-ui-wrapper') and contains(@style,'display: block')]" +
                        " | //*[contains(text(),'Loading Data')]" +  // Added your custom text
                        " | //*[contains(text(),'Generating Chart')]" + // Added your custom text
                        " | //div[contains(@class,'p-progress-spinner')]" +
                        " | //div[contains(@class,'p-progressbar')]" +
                        " | //i[contains(@class,'fa-spinner')]" +
                        " | //i[contains(@class,'fa-circle-notch')]" +
                        " | //div[contains(@class,'loader')]" +
                        " | //div[contains(@class,'loading')]" +
                        " | //div[contains(@class,'overlay') and not(contains(@style,'none'))]";

        Duration defaultImplicit = driver.manage().timeouts().getImplicitWaitTimeout();
        driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(0));

        try {
            Thread.sleep(500);
            new FluentWait<>(driver)
                    .withTimeout(Duration.ofSeconds(30))
                    .pollingEvery(Duration.ofMillis(300))
                    .ignoring(NoSuchElementException.class)
                    .ignoring(StaleElementReferenceException.class)
                    .until(d -> {
                        List<WebElement> loaders = d.findElements(By.xpath(loaderXPath));

                        if (loaders.isEmpty() || loaders.stream().noneMatch(WebElement::isDisplayed)) {
                            String state = ((JavascriptExecutor) d)
                                    .executeScript("return document.readyState")
                                    .toString();
                            return state.equals("complete");
                        }
                        return false;
                    });

        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new TimeoutException("Interrupted while waiting for common loader to disappear", e);
        } catch (TimeoutException e) {
            throw new TimeoutException("Universal loader did not disappear within 30 seconds. XPath: " + loaderXPath, e);
        } finally {
            driver.manage().timeouts().implicitlyWait(defaultImplicit);
        }
    }

    public static void waitForChartFullyLoaded() {

        WebDriver driver = getDriver();

        // Step 1: wait for loaders
        waitForCommonLoader();

        // Step 2: wait for chart container
        By chartContainer = By.xpath("//*[contains(@class,'highcharts-container')]");
        new WebDriverWait(driver, Duration.ofSeconds(20))
                .until(ExpectedConditions.visibilityOfElementLocated(chartContainer));

        // Step 3: wait for chart series (actual rendering)
        By chartSeries = By.xpath("//*[contains(@class,'highcharts-series')]//*[name()='path']");

        new WebDriverWait(driver, Duration.ofSeconds(20))
                .until(driver1 -> !driver1.findElements(chartSeries).isEmpty());

        // Step 4: stabilization check (IMPORTANT)
        new WebDriverWait(driver, Duration.ofSeconds(10))
                .until(d -> {
                    int size1 = d.findElements(chartSeries).size();
                    try {
                        Thread.sleep(200);
                    } catch (InterruptedException ignored) {
                    }
                    int size2 = d.findElements(chartSeries).size();
                    return size1 == size2;
                });
    }

    public static void waitForLoaderToDisappear(By locator) {

        WebDriver driver = getDriver();
        Duration defaultImplicit = driver.manage().timeouts().getImplicitWaitTimeout();
        driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(0));

        try {
            new FluentWait<>(driver)
                    .withTimeout(Duration.ofSeconds(15))
                    .pollingEvery(Duration.ofMillis(200))
                    .ignoring(NoSuchElementException.class)
                    .until(d -> {
                        List<WebElement> elements = d.findElements(locator);
                        return elements.isEmpty()
                                || elements.stream().noneMatch(WebElement::isDisplayed);
                    });
        } catch (TimeoutException e) {
            throw new TimeoutException("Thread interrupted while waiting for loader to disappear. Locator: " + locator, e);
        } finally {
            driver.manage().timeouts().implicitlyWait(defaultImplicit);
        }
    }

    public static void waitForInvisibility(By locator) {
        WebDriver driver = getDriver();
        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(10));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(locator));
    }

    public static void waitForRepositoryPage() {

        WebDriver driver = getDriver();

        By header = By.xpath("//h3[contains(normalize-space(),'Repositories')]");
        By repoLink = By.cssSelector("a[aria-label='Repository List Link']");
        By tableRows = By.cssSelector("tbody.p-datatable-tbody tr");

        new FluentWait<>(driver)
                .withTimeout(Duration.ofSeconds(30))
                .pollingEvery(Duration.ofMillis(300))
                .ignoring(NoSuchElementException.class)
                .until(d -> {

                    boolean headerVisible = d.findElements(header).stream().anyMatch(WebElement::isDisplayed);

                    boolean repoListVisible = !d.findElements(repoLink).isEmpty();

                    boolean tableVisible = !d.findElements(tableRows).isEmpty();

                    return headerVisible && (repoListVisible || tableVisible);
                });
    }

    public static WebElement waitForClickable(By locator) {
        WebDriver driver = getDriver();
        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(20));
        return wait.until(ExpectedConditions.elementToBeClickable(locator));
    }

    public static WebElement waitForClickable(WebElement element) {
        WebDriver driver = getDriver();
        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(20));
        return wait.until(ExpectedConditions.elementToBeClickable(element));
    }

    public static WebElement waitUntilVisible(By locator) {
        WebDriver driver = getDriver();
        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(10));
        return wait.until(ExpectedConditions.visibilityOfElementLocated(locator));
    }

    public static boolean isDisplayed(By locator) {
        return getDriver().findElements(locator).stream().anyMatch(WebElement::isDisplayed);
    }

    public static void waitUntil(BooleanSupplier condition) {
        new WebDriverWait(getDriver(), Duration.ofSeconds(10))
                .until(driver -> condition.getAsBoolean());
    }

    public static void safeClick(WebElement element) {
        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(20));

        waitForAppReady();

        wait.until(d -> {
            try {
                ((JavascriptExecutor) d)
                        .executeScript("arguments[0].scrollIntoView({block:'center'});", element);

                element.click();
                return true;
            } catch (ElementClickInterceptedException | StaleElementReferenceException e) {
                return false;
            }
        });
    }
}
