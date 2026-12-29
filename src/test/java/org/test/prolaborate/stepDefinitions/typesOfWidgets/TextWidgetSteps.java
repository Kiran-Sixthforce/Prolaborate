package org.test.prolaborate.stepDefinitions.typesOfWidgets;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;

import java.util.Arrays;
import java.util.List;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertTrue;
import static prolaborate.utils.ActionUtils.*;
import static prolaborate.utils.WaitUtils.*;

public class TextWidgetSteps {

    @Then("Validate the entered content {string} in the {string} Format")
    public void validateEnteredContentInFormat(String expectedContent, String format) {

        waitForAppReady();
        waitForCommonLoader();

        validateTextWidgetFormat(expectedContent, format);
    }
    public void validateTextWidgetFormat(String expectedContent, String format) {

        WebElement widget = waitUntilVisible(
                By.cssSelector("div.widget-TEXT")
        );

        switch (format.trim().toLowerCase()) {

            case "bold":
                validateFormattedContent(
                        widget, "strong, b", expectedContent, "Bold"
                );
                break;

            case "italic":
                validateFormattedContent(
                        widget, "i, em", expectedContent, "Italic"
                );
                break;

            case "underline":
                validateFormattedContent(
                        widget, "u", expectedContent, "Underline"
                );
                break;

            case "list":
            case "list of contents":
                validateListContent(widget, expectedContent);
                break;

            case "superscript":
                validateScriptContent(
                        widget, "sup", expectedContent, "super"
                );
                break;

            case "subscript":
                validateScriptContent(
                        widget, "sub", expectedContent, "sub"
                );
                break;

            case "special characters":
            case "accented characters":
            case "text":
                validatePlainTextContent(widget, expectedContent, format);
                break;

            case "htmltext":
                validateHTMLContent(widget, expectedContent);
                break;

            default:
                throw new IllegalArgumentException(
                        "Unsupported Text Widget format: " + format
                );
        }
    }
    private void validateFormattedContent(
            WebElement widget,
            String selector,
            String expectedContent,
            String format) {

        List<WebElement> elements = widget.findElements(
                By.cssSelector(selector)
        );

        boolean isValid = elements.stream().anyMatch(element ->
                element.isDisplayed()
                        && element.getText().trim().equals(expectedContent)
                        && hasExpectedStyle(element, format)
        );

        assertTrue(isValid,
                "Expected content '" + expectedContent
                        + "' is not displayed in " + format + " format");
    }
    private boolean hasExpectedStyle(WebElement element, String format) {

        switch (format.toLowerCase()) {

            case "bold":
                String fontWeight = element.getCssValue("font-weight");

                try {
                    return fontWeight.equalsIgnoreCase("bold")
                            || Integer.parseInt(fontWeight) >= 600;
                } catch (NumberFormatException e) {
                    return false;
                }

            case "italic":
                return element.getCssValue("font-style")
                        .equalsIgnoreCase("italic");

            case "underline":
                return element.getCssValue("text-decoration-line")
                        .contains("underline");

            default:
                return false;
        }
    }
    private void validateListContent(WebElement widget, String expectedContent) {

        List<String> expectedItems = Arrays.stream(
                expectedContent.split(",")
        ).map(String::trim).toList();

        List<WebElement> lists = widget.findElements(
                By.cssSelector("ol, ul")
        );

        boolean isValid = lists.stream().anyMatch(list -> {

            if (!list.isDisplayed()) {
                return false;
            }

            List<WebElement> actualItems = list.findElements(
                    By.cssSelector(":scope > li")
            );

            List<String> actualTexts = actualItems.stream()
                    .map(item -> item.getText().trim())
                    .toList();

            return actualTexts.equals(expectedItems);
        });

        assertTrue(isValid,
                "List contents do not match expected values: " + expectedItems);
    }
    private void validateScriptContent(
            WebElement widget,
            String tagName,
            String expectedContent,
            String expectedAlignment) {

        List<WebElement> elements = widget.findElements(
                By.tagName(tagName)
        );

        boolean isValid = elements.stream().anyMatch(element ->
                element.isDisplayed()
                        && element.getText().trim().equals(expectedContent)
        );
        assertTrue(isValid,
                expectedAlignment + " content is not displayed correctly");
    }
    private void validatePlainTextContent(
            WebElement widget,
            String expectedContent,
            String format) {

        assertTrue(widget.isDisplayed(),
                format + " content is not displayed");

        assertEquals(
                widget.getText().trim(),
                expectedContent,
                format + " content does not match"
        );
    }
    private void validateHTMLContent(WebElement widget, String expectedContent) {

        String actualText = widget.getText();
        System.out.println(actualText);
        assertTrue(widget.isDisplayed(),
                "Text widget is not displayed");

        assertEquals(
                widget.getText().trim(),
                expectedContent,
                "Expected HTML content is not displayed as plain text."
        );

        assertTrue(widget.findElements(By.cssSelector("h1")).isEmpty(),
                "HTML content is rendered as an actual H1 heading instead of plain text.");
    }

    @And("User can copy paste the content")
    public void userCanCopyPasteTheContent() {
        WebElement textArea = waitUntilVisible(By.xpath("//div[@role='textbox']"));
        selectAll();
        copy();
        textArea.sendKeys(Keys.END);
        paste();
    }

    @And("User enter the {string} link in the Link tab")
    public void userEnterTheLinkInTheLinkTab(String url) {
        By linkURLLocator = By.xpath(
                "//input[@id = //label[normalize-space(.)='Link URL']/@for]"
        );

        WebElement linkURLField = waitUntilVisible(linkURLLocator);
        linkURLField.clear();
        linkURLField.sendKeys(url);
    }

    @Then("Validate text editor in full screen")
    public void validateTextEditorInFullScreen() {
        WebElement fullScreenWrapper =
                waitUntilVisible(By.cssSelector(".ck-fullscreen"));

        assertTrue(
                fullScreenWrapper.isDisplayed(),
                "Full-screen wrapper is not displayed"
        );
    }
}
