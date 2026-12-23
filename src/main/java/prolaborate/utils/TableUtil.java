package prolaborate.utils;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import static prolaborate.core.driver.DriverManager.getDriver;

public class TableUtil {

//    public static int getColumnIndex(String columnName) {
//
//        List<String> headers = new ArrayList<>();
//
//        // Check whether a visible modal is available
//        List<WebElement> modals = getDriver().findElements(By.xpath("//ngb-modal-window"));
//
//        boolean isModalDisplayed = modals.stream().anyMatch(WebElement::isDisplayed);
//
//        // Use the visible modal as the search context; otherwise use the page
//        WebElement searchContext = isModalDisplayed
//                ? modals.stream()
//                .filter(WebElement::isDisplayed)
//                .findAny().orElseThrow()
//                : getDriver().findElement(By.tagName("body"));
//
//        // Wait until the table is visible
//        WaitUtils.waitUntilVisible(By.xpath(isModalDisplayed
//                        ? "//ngb-modal-window//table"
//
//                        : "//table"));
//        List<WebElement> tableHeaders = searchContext.findElements(By.xpath(".//table//th"));
//
//        for (WebElement header : tableHeaders) {
//            headers.add(header.getText().trim());
//        }
//
//        int index = headers.indexOf(columnName);
//
//        if (index == -1) {
//            throw new RuntimeException("Column not found: " + columnName);
//        }
//
//        return index + 1; // for XPath (1-indexed)
//    }

    public static int getColumnIndex(String columnName) {

        List<String> headers = new ArrayList<>();

        // Check whether a visible modal is available
        List<WebElement> modals = getDriver().findElements(By.xpath("//ngb-modal-window"));

        boolean isModalDisplayed = modals.stream().anyMatch(WebElement::isDisplayed);

        // Wait until the table is visible
        WaitUtils.waitUntilVisible(By.xpath(isModalDisplayed
                ? "//ngb-modal-window//table"

                : "//table"));
        // Use the visible modal as the search context; otherwise use the page
        WebElement searchContext = isModalDisplayed
                ? modals.stream()
                .filter(WebElement::isDisplayed)
                .findAny().orElseThrow()
                : getDriver().findElement(By.tagName("body"));


        List<WebElement> tableHeaders = searchContext.findElements(By.xpath(".//table//th"));

        for (WebElement header : tableHeaders) {
            headers.add(header.getText().trim());
        }

        int index = headers.indexOf(columnName);

        if (index == -1) {
            throw new RuntimeException("Column not found: " + columnName);
        }

        return index + 1; // for XPath (1-indexed)
    }

    public static List<String> getColumnValues(String tableName, int columnNo) {

        List<WebElement> cells = getDriver().findElements(
                By.xpath("//tbody/tr/td[" + columnNo + "]"));

        return cells.stream()
                .map(e -> e.getText().trim())
                .collect(Collectors.toList());
    }

    public static String getTableColumnValue(String rowIdentifier, String columnName) {

        int columnIndex = TableUtil.getColumnIndex(columnName);

        return getDriver()
                .findElement(By.xpath(
                        "//tr[.//span[normalize-space(text())='" + rowIdentifier + "']]" +
                                "/td[" + columnIndex + "]"
                ))
                .getText()
                .trim();
    }
}
