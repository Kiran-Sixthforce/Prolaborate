package prolaborate.utils;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;

public class TableUtil {

    public static int getColumnIndex(String columnName) {

        List<String> headers = new ArrayList<>();
        WaitUtils.waitUntilVisible(By.xpath("//table"));
        List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th"));

        for (WebElement header : tableHeaders) {
            headers.add(header.getText().trim());
        }

        int index = headers.indexOf(columnName);

        if (index == -1) {
            throw new RuntimeException("Column not found: " + columnName);
        }

        return index + 1; // for XPath (1-indexed)
    }
}
