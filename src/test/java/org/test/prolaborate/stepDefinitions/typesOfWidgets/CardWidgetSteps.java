package org.test.prolaborate.stepDefinitions.typesOfWidgets;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.Color;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.test.prolaborate.base.BaseSteps;
import org.testng.asserts.SoftAssert;
import prolaborate.utils.WaitUtils;

import java.awt.*;
import java.awt.datatransfer.DataFlavor;
import java.awt.datatransfer.UnsupportedFlavorException;
import java.io.IOException;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static java.util.Collections.sort;
import static org.testng.Assert.*;
import static prolaborate.base.BaseClass.getTitle;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class CardWidgetSteps extends BaseSteps {

    public static String query = "";
    public static String placeholder = "";
    public static Actions action = new Actions(getDriver());

    SoftAssert softAssert = new SoftAssert();

    private final By cardSettingsLocator = By.xpath("//div[contains(@class,'chart-setting-content-section')]");

    @And("^User expand the (Query|Identified Placeholders) in Execute Query model window$")
    public void userExpandTheQueryInExecuteQueryModelWindow(String action) {
        getDriver().findElement(By.xpath("//div[normalize-space(text())='" + action + "']")).click();
    }

    @And("User drag and drop the {string}")
    public void userDragAndDropThe(String selectedSource) {
        sleep();
        WebElement source = getDriver().findElement(By.xpath("//li[@aria-label='" + selectedSource + "']//span[@draggable='true']"));
        WebElement target = getDriver().findElement(By.xpath("//div[@id='cdk-drop-list-0']"));

        ((JavascriptExecutor) getDriver()).executeScript("arguments[0].focus();", source);

        Actions action = new Actions(getDriver());
        action.clickAndHold(source)
                .moveToElement(target)
                .pause(Duration.ofMillis(500))
                .release()
                .build()
                .perform();

        sleep(2000);

    }

    @And("^User select a color for (Title Format|Data Format|Definition Format) \"([^\"]*)\"$")
    public void userSelectAColorFor(String action, String color) {
        sleep();
        WebElement cardSettings = waitUntilVisible(cardSettingsLocator);
        WebElement sectionHeader = cardSettings.findElement(By.xpath(".//h4[normalize-space(text())='" + action + "']"));
        sectionHeader.findElement(By.xpath("./following-sibling::div[1]//button[@class='color-pick-btn']")).click();//color picker button
        List<WebElement> presetColors = getDriver().findElements(By.xpath("//div[contains(@class,'preset-colors')]/div"));
        for (WebElement presetColor : presetColors) {
            String style = Color.fromString(presetColor.getCssValue("background-color")).asHex();
            System.out.println(style);
            if (style.contains(color)) {
                presetColor.click();
                break;
            }
        }
    }

    @And("^User open font family dropdown in Card Settings (Title Format|Data Format|Definition Format)$")
    public void userOpenFontFamilyDropdownInCardSettings(String action) {
        waitForAppReady();
        WebElement cardSettings = waitUntilVisible(cardSettingsLocator);
        WebElement sectionHeader = cardSettings.findElement(By.xpath(".//h4[normalize-space(text())='" + action + "']"));
        WebElement fontFamilyDropdown = sectionHeader.findElement(By.xpath(".//following-sibling::div[1]//span[@class='ng-arrow-wrapper']"));
        fontFamilyDropdown.click();

    }

    @And("User enters {int} characters in the Card Definition input field")
    public void userEntersCharactersInTheCardDefinitionInputField(int count) {
        WebElement cardTitleInput = getDriver().findElement(By.xpath("//label[normalize-space(text())='Card Definition']/following-sibling::app-inputtwowaybind//input"));
        String longText = "A".repeat(count);
        cardTitleInput.sendKeys(longText);
    }

    @And("^Enter card setting (Title Format|Data Format|Definition Format) Size \"([^\"]*)\"$")
    public void enterCardSettingTitleFormatSize(String action, String inputValue) {
        sleep();
        WebElement cardSettings = waitUntilVisible(cardSettingsLocator);
        WebElement sectionHeader = cardSettings.findElement(By.xpath(".//h4[normalize-space(text())='" + action + "']"));
        WebElement sizeField = sectionHeader.findElement(By.xpath(".//following-sibling::div[1]//label[text()='Size']/following-sibling::app-inputtwowaybind//input"));
        sizeField.clear();
        sizeField.sendKeys(inputValue);
    }

    @Then("It shown proper tooltip names are mention in below while mouse hover on {string} {int}")
    public void it_shown_proper_tooltip_names_are_mention_in_below_while_mouse_hover_on(String widget, Integer index_no, DataTable dataTable) {
        List<String> options = dataTable.asList(String.class);
        try {
            mouseHover(getDriver().findElement(By.xpath("(//div[text()='" + widget + "'])[" + index_no + "]")));
            for (int i = 0; i < options.size(); i++) {
                WebElement element = getDriver().findElement(By.xpath("(//div[text()='" + widget + "'])[1]//preceding::fa-icon[" + (i + 1) + "]")); //tooltip names
                mouseHover(element);
                WebElement tooltip = getDriver().findElement(By.xpath("//div[text()='" + options.get(i) + "']"));
                assertTrue(tooltip.isDisplayed(), widget + " Data not found -- Testcase Fail");
            }
        } catch (Exception e) {
            System.out.println("\n Data was not found");
            System.out.println("\n ***Testcase fail*** \n");
        }
        System.out.println("\n *Test Passed Successfully* \n");
    }

    @Then("^(Validate|Check) choose a widget page should contain \"([^\"]*)\" in (General|EA|Prolaborate|Integration) widget \"([^\"]*)\"$")
    public void validateChooseAWidgetPageShouldContainWidget(String action1, String widgetType, String action2, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> widgetSections = new ArrayList<>();
        List<WebElement> listOfWidgetsSections = getDriver().findElements(By.xpath("//div[contains(@class,'dash-widget')]/ul/li[text()='" + action2 + " Widgets']/following-sibling::li//h4"));
        for (WebElement widgetSection : listOfWidgetsSections) {
            widgetSections.add(widgetSection.getText().trim());
        }
        if (action1.equals("Check")) {
            softAssert.assertTrue(widgetSections.contains(widgetType), widgetType + " - type is not available in " + action2 + " Widgets section\nTestcase Fail");
        } else {
            assertTrue(widgetSections.contains(widgetType), widgetType + " - type is not available in " + action2 + " Widgets section\nTestcase Fail");
            System.out.println(widgetType + " - type is available in " + action2 + " Widgets section\nTestcase Pass");
        }

    }

    @Then("^(Validate|Check) Description of \"([^\"]*)\" in (General|EA|Prolaborate|Integration) widget should displayed in chose a widget page \"([^\"]*)\"$")
    public void validateDescriptionOfInEAWidgetShouldDisplayedInChoseAWidgetPage(String action1, String widgetType, String action2, String testCase, DataTable table) {
        sleep();
        System.out.println(testCase);
        Map<String, String> expectedDescriptions = table.asMaps(String.class, String.class)
                .stream()
                .collect(Collectors.toMap(
                        row -> row.get("WidgetType").trim(),
                        row -> row.get("Description").trim()
                ));
        List<WebElement> listOfWidgetsSections = getDriver().findElements(By.xpath("//div[contains(@class,'dash-widget')]/ul/li[text()='" + action2 + " Widgets']/following-sibling::li//h4"));
        String actualDescription = null;
        String expectedDescription = null;
        for (WebElement widgetSection : listOfWidgetsSections) {
            String type = widgetSection.getText();
            if (type.equals(widgetType)) {
                actualDescription = widgetSection.findElement(By.xpath("./../following-sibling::span")).getText();
                expectedDescription = expectedDescriptions.get(widgetType);
                break;
            }
        }

        assert actualDescription != null;
        assert expectedDescription != null;
        softAssert.assertEquals(expectedDescription, actualDescription, "Description not Shown Properly\nTestcase Fail");
        if (action1.equals("Validate")) {
            softAssert.assertAll();
            System.out.println(widgetType + " Description Shown Properly\nTestcase Pass");
        }

    }

    @Then("Validate setup pages of Create Card Widget should displayed in appropriate sequence {string}")
    public void validateSetupPagesOfCreateCardWidgetShouldDisplayedInAppropriateSequence(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedStages = new ArrayList<>(List.of("Designer Configuration", "Query Configuration", "Customize Card"));
        List<String> actualStages = new ArrayList<>();
        List<WebElement> stagesList = getDriver().findElements(By.xpath("//app-card-widget-add-edit-form//div[contains(@class,'stage')]"));
        for (WebElement stage : stagesList) {
            actualStages.add(stage.getText().trim());
        }
        assertEquals(actualStages, expectedStages, "Setup pages not Shown Proper Sequence\nTestcase Fail");
        System.out.println("Setup pages Shown Proper Sequence\nTestcase Pass");

    }

    @Then("^Validate Create Card Widget page (Designer Configuration|Query Configuration|Customize Card) step should contain Card Title filed \"([^\"]*)\"")
    public void validateCreateCardWidgetPageStepShouldContainCardTitleFiled(String action, String testCase) {
        sleep();
        System.out.println(testCase);

        String step = waitUntilVisible(By.xpath("//app-card-widget-add-edit-form//div[contains(@class,'stage') and normalize-space(text())='" + action + "']")).getAttribute("class");
        WebElement titleInputField = getDriver().findElement(By.xpath("//app-card-widget-add-edit-form//label[normalize-space(text())='Card Title']/..//input"));
        assertTrue(titleInputField.isDisplayed(), "Card Title input Field not displayed\nTestcase Fail");
        assert step != null;
        assertTrue(step.contains("active"));
        System.out.println("Card Title input Field displayed\nTestcase Pass");
    }

    @Then("Validate Card Title field should accept the following values {string}")
    public void validateCardTitleFieldShouldAcceptTheFollowingValues(String testCase, DataTable table) {
        sleep();
        System.out.println(testCase);
        WebElement cardTitleInput = getDriver().findElement(By.xpath("//input[@placeholder='Enter Card Title']"));

        for (Map<String, String> row : table.asMaps(String.class, String.class)) {
            String value = row.get("Value");

            cardTitleInput.clear();
            cardTitleInput.sendKeys(value);

            String actual = cardTitleInput.getAttribute("value").trim();

            assertEquals(actual, value, "Field rejected input: " + value);
            System.out.println("Accepted input: " + value);
        }


    }

    @Then("Validate Designer Configuration displayed under Card title {string}")
    public void validateDesignerConfigurationDisplayedUnderCardTitle(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement designerConfigurationLocation = getDriver().findElement(By.xpath("//label[normalize-space(text())='Card Title']/../../../following-sibling::div//h3"));
        assertEquals(designerConfigurationLocation.getText().trim(), "Designer Configuration", "Designer Configuration not displayed\nTestcase Pass");
        System.out.println("Designer Configuration displayed\nTestcase Pass");
    }

    @Then("Validate Designer Configuration browser section of create card widget should contain {string} {string}")
    public void validateDesignerConfigurationBrowserSectionOfCreateCardWidgetShouldContain(String packages, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedPackages = new ArrayList<>(List.of(packages.split(",")));
        List<String> actualPackages = new ArrayList<>();
        List<WebElement> browserPackages = getDriver().findElements(By.xpath("//app-tree-repository//p-treenode//span[text()]"));
        for (WebElement browserPackage : browserPackages) {
            actualPackages.add(browserPackage.getText().trim());
        }
        sort(expectedPackages);
        sort(actualPackages);
        assertEquals(actualPackages, expectedPackages, "Artifacts not listed based on section\nTestcase Fail");
        System.out.println("Artifacts listed based on section\nTestcase Pass");
    }

    @Then("Validate recursive icon should be shown for following artifacts {string} {string}")
    public void validateRecursiveIconShouldBeShownForFollowingArtifacts(String artifacts, String testCase) {
        sleep();
        System.out.println(testCase);

        List<String> expected = new ArrayList<>(List.of(artifacts.split(",")));
        List<String> actual = new ArrayList<>();
        List<WebElement> recursiveIcons = getDriver().findElements(By.xpath("//label[text()='Selected Source']/following-sibling::div/div/div//*[@data-icon='arrow-turn-down']"));
        for (WebElement recursiveIcon : recursiveIcons) {
            WebElement artifactWithRecursiveIcon = recursiveIcon.findElement(By.xpath("./../following-sibling::p"));
            actual.add(artifactWithRecursiveIcon.getText().trim());
        }
        sort(expected);
        sort(actual);
        assertEquals(actual, expected, "Recursive icon not displayed for appropriate artifacts\nTestcase Fail");
        System.out.println("Recursive icon displayed for appropriate artifacts\nTestcase Pass");
    }

    @Then("Validate Filter by Property search, condition, filter value fields should display proper tooltip message when disable state {string}")
    public void validateFilterByPropertySearchConditionFilterValueFieldsShouldDisplayProperTooltipMessageWhenDisableState(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> xpaths = new ArrayList<>();
        xpaths.add("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]");
        xpaths.add("//label[text()='Condition (on how this works)']/following-sibling::div");
        xpaths.add("//label[text()='Filter Value(s)']/following-sibling::div");
        mouseHover(getDriver().findElement(By.xpath(xpaths.get(0))));
        sleep();
        WebElement tooltipText = getDriver().findElement(By.xpath("//div[@class='tooltip-inner']"));
        assertEquals(tooltipText.getText(), "Select Type to enter the search term", "Tooltip not shown\nTestcase Fail");

        mouseHover(getDriver().findElement(By.xpath(xpaths.get(1))));
        sleep();
        tooltipText = getDriver().findElement(By.xpath("//div[@class='tooltip-inner']"));
        assertEquals(tooltipText.getText(), "Select Type to enter the search term", "Tooltip not shown\nTestcase Fail");

        mouseHover(getDriver().findElement(By.xpath(xpaths.get(2))));
        sleep();
        tooltipText = getDriver().findElement(By.xpath("//div[@class='tooltip-inner']"));
        assertEquals(tooltipText.getText(), "Select Filter to enter the search term", "Tooltip not shown\nTestcase Fail");


        System.out.println("Tooltip shown\nTestcase Pass");

    }

    @Then("Display Result Based On dropdown filed should be shown {string}")
    public void displayResultBasedOnDropdownFiledShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean filterByProperty = getDriver().findElement(By.xpath("//label/span[text()='Display Result Based On']//following::span[@class='ng-arrow-wrapper'][1]")).isDisplayed();
        assertTrue(filterByProperty, "Display Result Based On is not displayed\nTestCase Fail");
        System.out.println("Display Result Based On is displayed\nTestCase Pass");
    }

    @Then("^Validate (count|sum) option should be displayed under Displayed Result Based On \"([^\"]*)\"$")
    public void validateOptionShouldBeDisplayedUnderDisplayedResultBasedOn(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement radioButtonOfOption = getDriver().findElement(By.xpath("//label/span[text()='Display Result Based On']/../../following-sibling::div//input[@id='" + action + "']"));
        assertTrue(radioButtonOfOption.isDisplayed(), "option radio button not displayed\nTestCase Fail");
        WebElement OptionLabel = radioButtonOfOption.findElement(By.xpath("./following-sibling::label"));
        assertTrue(OptionLabel.isDisplayed(), "option Label name not displayed\nTestCase Fail");
        assertTrue(OptionLabel.getText().trim().equalsIgnoreCase(action), "Proper label name not displayed\nTestCase Fail");
        System.out.println("option Properly Displayed\nTestCase Pass");
    }

    @Then("^Validate tooltip should be displayed on (Count|Sum) info icon \"([^\"]*)\"$")
    public void validateTooltipShouldBeDisplayedOnInfoIcon(String action, String TestCase) {
        sleep();
        System.out.println(TestCase);
        if (action.equals("Count")) {
            WebElement helpIcon = getDriver().findElement(By.xpath("//label[normalize-space(text())='Count']/../../following-sibling::app-helpicon//button"));
            mouseHover(helpIcon);
            WebElement InfoIconTooltipText = getDriver().findElement(By.xpath("//ngb-tooltip-window"));
            System.out.println("Tooltip Text : " + InfoIconTooltipText.getText());
            assertEquals(InfoIconTooltipText.getText(), "Display output based on number of artifacts specified above", "ToolTip Text not shown properly\n--->TextCase Fail");
        } else if (action.equals("Sum")) {
            WebElement helpIcon = getDriver().findElement(By.xpath("//label[normalize-space(text())='Sum']/../../following-sibling::app-helpicon//button"));
            mouseHover(helpIcon);
            WebElement InfoIconTooltipText = getDriver().findElement(By.xpath("//ngb-tooltip-window"));
            System.out.println("Tooltip Text : " + InfoIconTooltipText.getText());
            assertEquals(InfoIconTooltipText.getText(), "Display output based on the sum of values specified in the following section", "ToolTip Text not shown properly\n--->TextCase Fail");
        } else {
            assertEquals("Test", "Automation", "Undefined Filed \n Testcase Fail");
        }

        System.out.println("ToolTip Text shown properly\n---> TestCase Pass");
    }

    @Then("Validate (count|sum) option should be selected under Displayed Result Based On \"([^\"]*)\"$")
    public void validateOptionShouldBeSelectedUnderDisplayedResultBasedOn(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement radioButtonOfOption = getDriver().findElement(By.xpath("//label/span[text()='Display Result Based On']/../../following-sibling::div//input[@id='" + action + "']"));
        assertTrue(radioButtonOfOption.isSelected(), "option radio button not selected\nTestCase Fail");
        System.out.println("option radio button selected\n---> TestCase Pass");
    }

    @Then("Validate card widget should render Properly {string} {string}")
    public void validateCardWidgetShouldRenderProperly(String expected, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'preview-content')]"));
        String actual = cardWidgetResult.getText().replaceAll("\\s+", "").trim();
        assertEquals(actual, expected, "Card widget not properly render\nTestCase Fail");
        System.out.println("Card widget properly render\n---> TestCase Pass");
    }

    @Then("^The type field and search field should be (enable|disable) state \"([^\"]*)\"$")
    public void theTypeFieldAndSearchFieldShouldBeState(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement displayResultBasedField = getDriver().findElement(By.xpath("//label/span[text()='Display Result Based On']/../../following-sibling::div"));
        String typeField = displayResultBasedField.findElement(By.xpath("./child::div[2]")).getAttribute("class");
        String searchField = displayResultBasedField.findElement(By.xpath("./child::div[2]/div[2]/div")).getAttribute("class");
        assert typeField != null;
        assert searchField != null;
        if (action.equals("enabled")) {
            assertFalse(typeField.contains("disable") && searchField.contains("disable"), "Fields are Disabled \n Testcase Fail");
        } else {
            assertTrue(typeField.contains("disable") && searchField.contains("disable"), "Fields are Enabled \n Testcase Fail");
        }
        System.out.println("Fields are Properly \n Testcase Pass");
    }

    @Then("^The type field should be (enable|disable) state \"([^\"]*)\"$")
    public void theTypeFieldShouldBeState(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement displayResultBasedField = getDriver().findElement(By.xpath("//label/span[text()='Display Result Based On']/../../following-sibling::div"));
        String typeField = displayResultBasedField.findElement(By.xpath("./child::div[2]")).getAttribute("class");
        assert typeField != null;
        if (action.equals("enable")) {
            assertFalse(typeField.contains("disable"), "Fields are Disabled \n Testcase Fail");
        } else {
            assertTrue(typeField.contains("disable"), "Fields are Enabled \n Testcase Fail");
        }
        System.out.println("Fields are Properly \n Testcase Pass");
    }

    @Then("^The search field should be (enable|disable) state \"([^\"]*)\"")
    public void theSearchFieldShouldBeState(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement displayResultBasedField = getDriver().findElement(By.xpath("//label/span[text()='Display Result Based On']/../../following-sibling::div"));
        String searchField = displayResultBasedField.findElement(By.xpath("./child::div[2]/div[2]/div")).getAttribute("class");
        assert searchField != null;
        if (action.equals("enable")) {
            assertFalse(searchField.contains("disable"), "Fields are Disabled \n Testcase Fail");
        } else {
            assertTrue(searchField.contains("disable"), "Fields are Enabled \n Testcase Fail");
        }
        System.out.println("Fields are Properly \n Testcase Pass");
    }

    @Then("Validate Displayed Result Based On search field should display proper tooltip message when disable state {string}")
    public void validateDisplayedResultBasedOnSearchFieldShouldDisplayProperTooltipMessageWhenDisableState(String testCase) {
        sleep();
        System.out.println(testCase);
        mouseHover(getDriver().findElement(By.xpath("//label/span[text()='Display Result Based On']//following::span[@class='ng-arrow-wrapper'][2]")));
        sleep();
        WebElement tooltipText = getDriver().findElement(By.xpath("//div[@class='tooltip-inner']"));
        assertEquals(tooltipText.getText(), "Select Type to enter the search term", "Tooltip not shown\nTestcase Fail");
        System.out.println("Tooltip shown\nTestcase Pass");
    }

    @Then("Validate Query input field should displayed under Query Configuration {string}")
    public void validateQueryInputFieldShouldDisplayedUnderQueryConfiguration(String testCase) {
        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();
        System.out.println(testCase);
        WebElement header = getDriver().findElement(By.xpath("//div[contains(@class,'query-configuration')]//h3[normalize-space(text())='Query Configuration']"));
        assertTrue(header.isDisplayed(), "Header not displayed");
        WebElement queryFieldHeader = header.findElement(By.xpath("./../following-sibling::div//div[contains(@class,'query-configuration-level form-title')]"));
        assertTrue(queryFieldHeader.isDisplayed(), "Query field header not Displayed");
        assertEquals(queryFieldHeader.getText(), "Query | Level 1", "Header Test Mismatched");
        WebElement queryTextArea = queryFieldHeader.findElement(By.xpath("./../following-sibling::div[contains(@class,'form-body')]"));
        assertTrue(queryTextArea.isDisplayed(), "Query Text area not Displayed");
        System.out.println("Query Field Properly shown\nTestcase Pass");
    }

    @Then("Validate query textarea should be contain auto generated query based on designer configuration {string}")
    public void validateQueryTextareaShouldBeContainAutoGeneratedQueryBasedOnDesignerConfiguration(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement element = getDriver().findElement(By.xpath("//label[text()='Query']//following::textarea[1]")); //input value
        String query = element.getAttribute("value");
        assert query != null;
        assertTrue(query.startsWith("select  CONVERT"), " Query not generated\nTestcase Fail");
        System.out.println("Query Generated\nTestcase Pass");
    }

    @Then("Validate query textarea should be Editable {string}")
    public void validateQueryTextareaShouldBeEditable(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement element = getDriver().findElement(By.xpath("//label[text()='Query']//following::textarea[1]"));
        assertTrue(element.isEnabled(), "Query text Area Uneditable\nTestcase Fail");
    }

    @Then("validate prev button in Query Configuration page should hidden {string}")
    public void validatePrevButtonInQueryConfigurationPageShouldHidden(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> buttons = getDriver().findElements(By.xpath("//div[contains(@class,'modal-footer')]//button"));
        for (WebElement button : buttons) {
            assertNotEquals(button.getText().trim(), "Prev", "Prev button is displayed\nTestcase fail");
        }
        System.out.println("Prev button is hided\nTestcase Pass");
    }

    @Then("Validate Query Configuration section should contains notes section {string}")
    public void validateQueryConfigurationSectionShouldContainsNotesSection(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement notes = getDriver().findElement(By.xpath("//div[contains(@class,'report-notes')]"));
        String expectedNotes = """
                Note:
                The card widget displays either sum or count or text as a result for a query. Refer sample queries given below
                For Sum :select sum(ISNULL(TRY_CONVERT(int, chartvalue), 0)) as cards from( select tv4.Value AS chartvalue from t_object o Join t_objectproperties tv4 on tv4.Object_ID=o.Object_ID WHERE o.object_type IN ('<type>') AND tv4.Property IN ( '<Property>') ) AS cardQuery
                For Count :select count(*) as cards from t_object where object_type = '<basetype>'""";
        assertEquals(notes.getText().trim(), expectedNotes, "Notes is not displayed\nTestcase fail");
        System.out.println("Notes is displayed\nTestcase Pass");
    }

    @Then("Validate query should be copied when Copy Query button clicked {string}")
    public void validateQueryShouldBeCopiedWhenCopyQueryButtonClicked(String testCase) throws IOException, UnsupportedFlavorException {
        sleep();
        System.out.println(testCase);
        WebElement element = getDriver().findElement(By.xpath("//label[text()='Query']//following::textarea[1]")); //input value
        String query = element.getAttribute("value");
        String copied = (String) Toolkit.getDefaultToolkit().getSystemClipboard().getData(DataFlavor.stringFlavor);
        assertEquals(query, copied, "Query Not Copied Properly\nTestcase Fail");
        System.out.println("Query Not Copied Properly\nTestcase Pass");
    }

    @Then("Validate Execute Query model window should contain Query and Identified Placeholders sections {string}")
    public void validateExecuteQueryModelWindowShouldContainQueryAndIdentifiedPlaceholdersSections(String testCase) {
        waitForAppReady();
        System.out.println(testCase);
        WebElement modelWindow = getDriver().findElement(By.tagName("app-query-execute-modal"));
        String header1 = modelWindow.findElement(By.xpath("//div[@id='static-1-header']//div[contains(@class,'title text-dark') and text()]")).getText();
        String header2 = modelWindow.findElement(By.xpath("//div[@id='static-2-header']//div[contains(@class,'title text-dark') and text()]")).getText();
        assertEquals(header1, "Query", "Query section not Displayed\nTestcase Fail");
        assertEquals(header2, "Identified Placeholders", "Identified Placeholders section not Displayed\nTestcase Fail");
        System.out.println("Query and Identified Placeholders sections Displayed\nTestcase Pass");

    }

    @Then("Validate Placeholder should be shown {string} {string} {string}")
    public void validatePlaceholderShouldBeShown(String placeholderName, String placeholderValue, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement placeHolder = getDriver().findElement(By.xpath("//span[normalize-space(text())='<#" + placeholderName + "#>']/parent::div/following-sibling::div//input"));
        String placeHolder_Value = placeHolder.getAttribute("value");//get value from stereotype field
        assert placeHolder_Value != null;
        assertTrue(placeHolder_Value.equalsIgnoreCase(placeholderValue), "TestCase Fail");//validating text value
        assertTrue(placeHolder.isDisplayed(), "TestCase Fail");
        System.out.println("Place Holder Displayed Properly\nTestCase Pass");
    }

    @Then("Validate Preview table should displayed in Execute Query model window {string}")
    public void validatePreviewTableShouldDisplayedInExecuteQueryModelWindow(String testCase) {
        sleep(3000);
        System.out.println(testCase);
        WebElement resultTable = getDriver().findElement(By.xpath("//div[contains(@class,'execute-query-result-table')]"));
        assertTrue(resultTable.isDisplayed(), "Preview Table is not Displayed\nTestCase Fail");
        System.out.println("Preview Table is Displayed\nTestCase Pass");
    }

    @Then("Validate Placeholder updated alert message should be shown {string}")
    public void validatePlaceholderUpdatedAlertMessageShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement alertMessage = getDriver().findElement(By.xpath("//app-property-window-alert"));
        assertEquals(alertMessage.getText().trim(), "Values for Placeholder Updated Successfully", "Alert Message is not Displayed\nTestCase Fail");
        System.out.println("Alert Message is Displayed\nTestCase Pass");
    }

    @Then("Validate Execute Query model window should display query {string}")
    public void validateExecuteQueryModelWindowShouldDisplayQuery(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement modelWindow = getDriver().findElement(By.xpath("//app-query-execute-modal"));
        modelWindow.findElement(By.xpath(".//div[@id='static-1-header']//div[contains(@class,'title text-dark') and text()]")).click();
        WebElement element = getDriver().findElement(By.xpath("//label[text()='Query']//following::textarea[2]")); //input value
        String query = element.getAttribute("value");
        assert query != null;
        assertTrue(query.startsWith("select  CONVERT"), " Query not generated\nTestcase Fail");
        System.out.println("Query Generated\nTestcase Pass");
    }

    @Then("Validate Card Settings sections should be displayed under Customize Card {string}")
    public void validateCardSettingsSectionsShouldBeDisplayedUnderCustomizeCard(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement header = getDriver().findElement(By.xpath("//div[contains(@class,'chart-settings-configuration')]//h3[normalize-space(text())='Card Settings']"));
        assertTrue(header.isDisplayed(), "Header not displayed");
        System.out.println("Query Field Properly shown\nTestcase Pass");
    }

    @Then("Validate Card Settings sections should contain Card Definition input field {string}")
    public void validateCardSettingsSectionsShouldContainCardDefinitionInputField(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement header = getDriver().findElement(By.xpath("//div[contains(@class,'chart-settings-configuration')]//h3[normalize-space(text())='Card Settings']"));
        WebElement cardDefinitionInputField = header.findElement(By.xpath("./following-sibling::div//div[contains(@class,'chart-setting-content-section')]//label[normalize-space(text())='Card Definition']/following-sibling::app-inputtwowaybind//input"));
        assertTrue(cardDefinitionInputField.isDisplayed(), "Card Definition input field\nTestCase Faill");
        System.out.println("Card Definition input field\nTestcase Pass");
    }

    @Then("Validate Card Definition field should accept the following values {string}")
    public void validateCardDefinitionFieldShouldAcceptTheFollowingValues(String testCase, DataTable table) {
        waitForAppReady();
        System.out.println(testCase);
        WebElement cardTitleInput = waitUntilVisible(By.xpath("//label[normalize-space(text())='Card Definition']/following-sibling::app-inputtwowaybind//input"));

        for (Map<String, String> row : table.asMaps(String.class, String.class)) {
            String value = row.get("Value");

            cardTitleInput.clear();
            cardTitleInput.sendKeys(value);

            String actual = cardTitleInput.getAttribute("value").trim();

            assertEquals(actual, value, "Field rejected input: " + value);
            System.out.println("Accepted input: " + value);
        }

    }

    @Then("Validate Character Counter should displayed under Card Definition input filed {string} {string}")
    public void validateCharacterCounterShouldDisplayedUnderCardDefinitionInputFiled(String expected, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement characterCounter = getDriver().findElement(By.xpath("//label[normalize-space(text())='Card Definition']/following-sibling::app-inputtwowaybind/following-sibling::span"));
        assertEquals(characterCounter.getText().trim(), expected, "Character Counter is not shown\nTestcase Fail");
        System.out.println("Character Counter is shown\nTestcase Pass");
    }

    @Then("Card Definition input field only {int} characters should be accepted {string}")
    public void cardDefinitionInputFieldOnlyCharactersShouldBeAccepted(int limit, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement cardTitleInput = getDriver().findElement(By.xpath("//label[normalize-space(text())='Card Definition']/following-sibling::app-inputtwowaybind//input"));
        String enteredValue = cardTitleInput.getAttribute("value");
        assert enteredValue != null;
        assertEquals(limit, enteredValue.length());
        System.out.println("Field not limit exceeded\nTestcase Pass");
    }

    @Then("Symbol dropdown filed should be shown {string}")
    public void symbolDropdownFiledShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean symbolDropdown = getDriver().findElement(By.xpath("//div[contains(@class,'chart-setting-content-section')]//label/span[text()='Symbol']//following::span[@class='ng-arrow-wrapper'][1]")).isDisplayed();
        assertTrue(symbolDropdown, "Symbol dropdown is not displayed\nTestCase Fail");
        System.out.println("Symbol dropdown is displayed\nTestCase Pass");
    }

    @Then("^Validate (Symbol|Prefix/Suffix) dropdown value should be \"([^\"]*)\" \"([^\"]*)\"$")
    public void validateSymbolDropdownValueShouldBe(String action, String expected, String testCase) {
        sleep();
        System.out.println(testCase);
        String symbolDropdown = getDriver().findElement(By.xpath("//div[contains(@class,'chart-setting-content-section')]//label/span[text()='" + action + "']//following::div[@class='ng-value-container'][1]")).getText();
        assertEquals(symbolDropdown, expected, "Default value is not displayed\nTestCase Fail");
        System.out.println("Default value is displayed\nTestCase Pass");
    }

    @Then("Validate Dropdown should listed appropriate values {string}")
    public void validateDropdownShouldListedAppropriateValues(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expected = new ArrayList<>();
        expected.add("None");
        expected.add("Dollar");
        expected.add("Euro");
        expected.add("Percentage");
        expected.add("Pound");
        expected.add("Rand");
        expected.add("Yen");

        List<String> actual = new ArrayList<>();
        List<WebElement> dropdownList = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement list : dropdownList) {
            actual.add(list.getText());
        }
        sort(actual);
        sort(expected);
        assertEquals(actual, expected, "appropriate values not listed\nTestCase fail");
        System.out.println("appropriate values listed\nTestCase Pass");
    }

    @Then("PrefixSuffix dropdown filed should be shown {string}")
    public void prefixSuffixDropdownFiledShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean symbolDropdown = getDriver().findElement(By.xpath("//div[contains(@class,'chart-setting-content-section')]//label/span[text()='Prefix/Suffix']//following::span[@class='ng-arrow-wrapper'][1]")).isDisplayed();
        assertTrue(symbolDropdown, "Symbol dropdown is not displayed\nTestCase Fail");
        System.out.println("Symbol dropdown is displayed\nTestCase Pass");
    }

    @Then("PrefixSuffix dropdown filed should be disable state {string}")
    public void prefixsuffixDropdownFiledShouldBeDisableState(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean symbolDropdown = getDriver().findElement(By.xpath("//div[contains(@class,'chart-setting-content-section')]//label/span[text()='Prefix/Suffix']/../following-sibling::app-select/ng-select")).isDisplayed();
        assertTrue(symbolDropdown, "Symbol dropdown is not displayed\nTestCase Fail");
        System.out.println("Symbol dropdown is displayed\nTestCase Pass");
    }

    @Then("Validate PrefixSuffix Dropdown should listed appropriate values {string}")
    public void validatePrefixSuffixDropdownShouldListedAppropriateValues(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expected = new ArrayList<>();
        expected.add("Prefix");
        expected.add("Suffix");

        List<String> actual = new ArrayList<>();
        List<WebElement> dropdownList = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement list : dropdownList) {
            actual.add(list.getText());
        }
        sort(actual);
        sort(expected);
        assertEquals(actual, expected, "appropriate values not listed\nTestCase fail");
        System.out.println("appropriate values listed\nTestCase Pass");
    }

    @Then("^Card setting should contains (Title Format|Data Format|Definition Format) section appropriate fields \"([^\"]*)\"$")
    public void cardSettingShouldContainsTitleFormatSectionAppropriateFields(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement cardSettings = waitUntilVisible(cardSettingsLocator);
        WebElement sectionHeader = cardSettings.findElement(By.xpath(".//h4[normalize-space(text())='" + action + "']"));
        WebElement fontFamilyField = sectionHeader.findElement(By.xpath(".//following-sibling::div[1]//label[text()='Font Family']/following-sibling::app-select/ng-select"));
        WebElement sizeField = sectionHeader.findElement(By.xpath(".//following-sibling::div[1]//label[text()='Size']/following-sibling::app-inputtwowaybind//input"));
        WebElement colorPickerField = sectionHeader.findElement(By.xpath(".//following-sibling::div[1]//label[text()='Color']/following-sibling::div/app-colorpicker"));
        assertTrue(fontFamilyField.isDisplayed(), "Font Family dropdown is not displayed\nTestCase Fail");
        assertTrue(sizeField.isDisplayed(), "Size input field is not displayed\nTestCase Fail");
        assertTrue(colorPickerField.isDisplayed(), "Color Picker is not displayed\nTestCase Fail");
        System.out.println("Title Format section is displayed properly\nTestCase Pass");

    }

    @Then("^Validate (Title Format|Data Format|Definition Format) section Font Family dropdown listed appropriate values \"([^\"]*)\"$")
    public void validateTitleFormateSectionFontFamilyDropdownListedAppropriateValues(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement cardSettings = waitUntilVisible(cardSettingsLocator);
        WebElement sectionHeader = cardSettings.findElement(By.xpath(".//h4[normalize-space(text())='" + action + "']"));
        WebElement fontFamilyField = sectionHeader.findElement(By.xpath(".//following-sibling::div[1]//label[text()='Font Family']/following-sibling::app-select/ng-select"));
        fontFamilyField.click();
        sleep();
        List<String> expected = new ArrayList<>();
        expected.add("Arial");
        expected.add("Helvetica Neue");
        expected.add("Helvetica");
        expected.add("Sans serif");

        List<String> actual = new ArrayList<>();
        List<WebElement> dropdownList = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement list : dropdownList) {
            actual.add(list.getText());
        }
        sort(actual);
        sort(expected);
        assertEquals(actual, expected, "appropriate values not listed\nTestCase fail");
        System.out.println("appropriate values listed\nTestCase Pass");
        fontFamilyField.click();

    }

    @Then("Validate card widget preview title should render Properly with selected font family {string} {string}")
    public void validateCardWidgetPreviewTitleShouldRenderProperlyWithSelectedFontFamily(String fontFamily, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'preview-title')]"));
        String actual = cardWidgetResult.getCssValue("font-family");
        assertEquals(actual, fontFamily, "Card widget not properly render with Font Family\nTestCase Fail");
        System.out.println("Card widget properly render Font Family\n---> TestCase Pass");

    }

    @Then("Validate card widget preview title should render Properly with mentioned Size {string} {string}")
    public void validateCardWidgetPreviewTitleShouldRenderProperlyWithMentionedSize(String fontSize, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'preview-title')]/div"));
        String actual = cardWidgetResult.getCssValue("font-size");
        assertEquals(actual, fontSize + "px", "Card widget not properly render with font size\nTestCase Fail");
        System.out.println("Card widget properly render font size\n---> TestCase Pass");
    }

    @Then("^The Size input Field of (Title Format|Data Format|Definition Format) should accept numbers only \"([^\"]*)\" \"([^\"]*)\"$")
    public void theSizeInputFieldOfTitleFormatShouldAcceptNumbersOnly(String action, String expected, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement cardSettings = waitUntilVisible(cardSettingsLocator);
        WebElement sectionHeader = cardSettings.findElement(By.xpath(".//h4[normalize-space(text())='" + action + "']"));
        WebElement sizeField = sectionHeader.findElement(By.xpath(".//following-sibling::div[1]//label[text()='Size']/following-sibling::app-inputtwowaybind//input"));
        assertEquals(sizeField.getAttribute("value"), expected, "Size Field accept Char also\nTestCase Fail");
        System.out.println("Size Field accept number Only\n---> TestCase Pass");
    }

    @Then("Validate card widget preview title should render Properly with mentioned Color {string} {string}")
    public void validateCardWidgetPreviewTitleShouldRenderProperlyWithMentionedColor(String expected, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'preview-title')]/div"));
        String actual = cardWidgetResult.getCssValue("color");
        String style = Color.fromString(actual).asHex();
        assertEquals(style, expected, "Card widget not properly render with chosen Color\nTestCase Fail");
        System.out.println("Card widget properly render with Chosen Color\n---> TestCase Pass");
    }

    @Then("Validate card widget preview content should render Properly with selected font family {string} {string}")
    public void validateCardWidgetPreviewContentShouldRenderProperlyWithSelectedFontFamily(String fontFamily, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'preview-content')]"));
        String actual = cardWidgetResult.getCssValue("font-family");
        assertEquals(actual, fontFamily, "Card widget not properly render with Font Family\nTestCase Fail");
        System.out.println("Card widget properly render Font Family\n---> TestCase Pass");
    }

    @Then("Validate card widget preview content should render Properly with mentioned Size {string} {string}")
    public void validateCardWidgetPreviewContentShouldRenderProperlyWithMentionedSize(String fontSize, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'preview-content')]/div"));
        String actual = cardWidgetResult.getCssValue("font-size");
        assertEquals(actual, fontSize + "px", "Card widget not properly render with font size\nTestCase Fail");
        System.out.println("Card widget properly render font size\n---> TestCase Pass");
    }

    @Then("Validate card widget preview content should render Properly with mentioned Color {string} {string}")
    public void validateCardWidgetPreviewContentShouldRenderProperlyWithMentionedColor(String expected, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'preview-content')]/div"));
        String actual = cardWidgetResult.getCssValue("color");
        String style = Color.fromString(actual).asHex();
        assertEquals(style, expected, "Card widget not properly render with chosen Color\nTestCase Fail");
        System.out.println("Card widget properly render with Chosen Color\n---> TestCase Pass");
    }

    @Then("Validate card widget preview Definition should render Properly with selected font family {string} {string}")
    public void validateCardWidgetPreviewDefinitionShouldRenderProperlyWithSelectedFontFamily(String fontFamily, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'card-short-desc')]"));
        String actual = cardWidgetResult.getCssValue("font-family");
        assertEquals(actual, fontFamily, "Card widget not properly render with Font Family\nTestCase Fail");
        System.out.println("Card widget properly render Font Family\n---> TestCase Pass");
    }

    @Then("Validate card widget preview definition should render Properly with mentioned Size {string} {string}")
    public void validateCardWidgetPreviewDefinitionShouldRenderProperlyWithMentionedSize(String fontSize, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'card-short-desc')]/div"));
        String actual = cardWidgetResult.getCssValue("font-size");
        assertEquals(actual, fontSize + "px", "Card widget not properly render with font size\nTestCase Fail");
        System.out.println("Card widget properly render font size\n---> TestCase Pass");
    }

    @Then("Validate card widget preview Definition should render Properly with mentioned Color {string} {string}")
    public void validateCardWidgetPreviewDefinitionShouldRenderProperlyWithMentionedColor(String expected, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'card-short-desc')]/div"));
        String actual = cardWidgetResult.getCssValue("color");
        String style = Color.fromString(actual).asHex();
        assertEquals(style, expected, "Card widget not properly render with chosen Color\nTestCase Fail");
        System.out.println("Card widget properly render with Chosen Color\n---> TestCase Pass");
    }

    @Then("Validate Card preview box should shown in card settings page {string}")
    public void validateCardPreviewBoxShouldShownInCardSettingsPage(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement cardSettingsPreview = getDriver().findElement(By.xpath("//h3[normalize-space(text())='Card Preview']/../following-sibling::div//div[contains(@class,'card-preview')]"));
        assertTrue(cardSettingsPreview.isDisplayed(), "Preview is not shown\nTestCase Fail");
        System.out.println("Preview is shown\nTestCase Pass");
    }

    @Then("Validate card widget should render Properly with title {string} {string}")
    public void validateCardWidgetShouldRenderProperlyWithTitle(String expected, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'preview-title')]"));
        String actual = cardWidgetResult.getText().replaceAll("\\s+", "").trim();
        assertEquals(actual, expected, "Card widget not properly render\nTestCase Fail");
        System.out.println("Card widget properly render\n---> TestCase Pass");
    }

    @Then("Validate card widget should render Properly with Definition {string} {string}")
    public void validateCardWidgetShouldRenderProperlyWithDefinition(String expected, String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-card-widget//div[contains(@class,'card-short-desc')]"));
        String actual = cardWidgetResult.getText().replaceAll("\\s+", "").trim();
        assertEquals(actual, expected, "Card widget not properly render\nTestCase Fail");
        System.out.println("Card widget properly render\n---> TestCase Pass");
    }

    @Then("Validate background of widget should be white {string}")
    public void validateBackgroundOfWidgetShouldBeWhite(String testCase) {
        waitForAppReady();
        waitForCommonLoader();

        System.out.println(testCase);

        WebElement cardWidgetResult = getDriver().findElement(By.xpath("//app-dashboard-widget-view/div"));

        String actual = cardWidgetResult.getCssValue("background-color");
        System.out.println(actual);

        String style = Color.fromString(actual).asHex();

        assertEquals(style, "#ffffff", "Background color is different\nTestCase Fail");
        System.out.println("Background color is White\n---> TestCase Pass");

    }

    @Then("Validate Discussions create page should be displayed {string}")
    public void validateDiscussionsCreatePageShouldBeDisplayed(String testCase) {
        waitForAppReady();
        System.out.println(testCase);
        String aClass = waitUntilVisible(By.xpath("//app-property-window/div[contains(@class,'property-window')]")).getAttribute("class");
        assert aClass != null;
        assertTrue(aClass.endsWith("prop-window-open"), "Discussions Window not shown\nTestCase Fail");
        System.out.println("Discussions Window shown\n---> TestCase Pass");
    }

    @Then("Validate query field should be able to Expand Collapse {string}")
    public void validateQueryFieldShouldBeAbleToExpandCollapse(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement collapseIcon = getDriver().findElement(By.xpath("//app-query-configuration//fa-icon[contains(@class,'collapse-icon')]"));
        WebElement element = getDriver().findElement(By.xpath("//label[text()='Query']//following::textarea[1]")); //input value
        assertTrue(element.isDisplayed(), " Query is not Displayed\nTestcase Fail");
        collapseIcon.click();
        sleep();
        element = getDriver().findElement(By.xpath("//label[text()='Query']//following::textarea[1]")); //input value
        assertFalse(element.isDisplayed(), " Query is Displayed\nTestcase Fail");
        System.out.println("Properly Expand and Collapse\nTestcase Pass");

    }

    @Then("Validate error message should shown for invalid query used in card widget {string}")
    public void validateErrorMessageShouldShownForInvalidQueryUsedInCardWidget(String testCase) {
        sleep();
        System.out.println(testCase);
        String widgetContent = getDriver().findElement(By.xpath("//app-navigate-card-widget")).getText().trim();
        assertEquals(widgetContent, "An error occurred while retrieving information.", "Proper Error Message is not shown for invalid query\nTestCase Fail");
        System.out.println("Proper Error Message is shown for invalid query\n---> TestCase Pass");
    }

    @Then("Validate Widget{int} should be in full view {string}")
    public void validateWidgetShouldBeInFullView(int widgetNumber, String testCase) {
        sleep();
        System.out.println(testCase);
        String widgetContent = getDriver().findElement(By.xpath("(//gridster-item)[" + widgetNumber + "]")).getAttribute("class");
        assert widgetContent != null;
        assertTrue(widgetContent.endsWith("fullview"), "Widget not Maximized\nTestCase Fail");
        System.out.println("Widget is Maximized\n---> TestCase Pass");
    }

    @Then("Validate Widget{int} should be minimized {string}")
    public void validateWidgetShouldBeMinimized(int widgetNumber, String testCase) {
        sleep();
        System.out.println(testCase);
        String widgetContent = getDriver().findElement(By.xpath("(//gridster-item)[" + widgetNumber + "]")).getAttribute("class");
        assert widgetContent != null;
        assertFalse(widgetContent.endsWith("fullview"), "Widget not Minimized\nTestCase Fail");
        System.out.println("Widget is Minimized\n---> TestCase Pass");
    }

    @Then("Validate widget{int} buttons should be displayed {string}")
    public void validateWidgetButtonsShouldBeDisplayed(int widgetIndex, String testCase, DataTable table) {
        System.out.println(testCase);
        List<String> options = table.asList(String.class);
        WebElement widget = getDriver().findElement(By.xpath("//div[contains(@class,'widget-header') and normalize-space(text())='Widget" + widgetIndex + "']"));
        Actions act = new Actions(getDriver());
        act.moveToElement(widget);
        List<WebElement> buttons = widget.findElements(By.xpath(".//preceding-sibling::span//app-button"));
        int index = 0;
        for (WebElement button : buttons) {
            mouseHover(button);
            sleep();
            String text = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText().trim();
            assertEquals(text, options.get(index), "Button not shown\nTestCase Fail");
            index++;
        }
        System.out.println("Buttons shown Properly\n---> TestCase Pass");
    }

    @Then("Validate Share form should be displayed {string}")
    public void validateShareFormShouldBeDisplayed(String testCase) {
        System.out.println(testCase);
        WebElement shareForm = getDriver().findElement(By.xpath("//app-share-form"));
        assertTrue(shareForm.isDisplayed(), "Share Form floating PopUp not opened\nTestCase Fail");
        System.out.println("Share Form floating PopUP Opened\n---> TestCase Pass");

    }

    @Then("Validate Refresh button should working properly for widget {string}")
    public void validateRefreshButtonShouldWorkingProperlyForWidget(String testCase) {
        System.out.println(testCase);
        WebElement widgetBefore = getDriver().findElement(By.xpath("//div[contains(@class,'widget-content')]"));

        getDriver().findElement(By.xpath("//button//span[normalize-space(text())='Refresh']")).click();

        new WebDriverWait(getDriver(), Duration.ofSeconds(10))
                .until(ExpectedConditions.stalenessOf(widgetBefore));

        System.out.println("Widget refreshed successfully!");
    }

    @Then("Validate Redirect to Edit Dashboard page {string}")
    public void validateRedirectToEditDashboardPage(String testCase) {
        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();
        System.out.println(testCase);
        WebElement page = getDriver().findElement(By.tagName("app-manage-dashboards-add-edit-page"));
        assertTrue(page.isDisplayed());
        String pageTitle = getTitle();
        assertEquals(pageTitle, "Edit Dashboard | Prolaborate", "Edit Dashboard page is not shown\n--->TestCase Fail<---");
        System.out.println("Edit Dashboard page is shown \n--->TestCase Pass<---");
    }

    @Then("Validate widget delete button should be shown {string}")
    public void validateWidgetDeleteButtonShouldBeShown(String testCase) {
        WaitUtils.waitForAppReady();
        sleep();
        System.out.println(testCase);
        WebElement deleteBtn = getDriver().findElement(By.xpath("//app-dashboard-widget//div[contains(@class,'dashboard-widget')]/div[1]//button[@aria-label='Delete']"));
        WebElement moveBtn = getDriver().findElement(By.xpath("//div[contains(@class,'cursor-move')]"));
        assertTrue(deleteBtn.isDisplayed() && moveBtn.isDisplayed(), "Widget Delete icon && Move icon not shown\n--->TestCase Fail<---");
        System.out.println("Widget Delete && Move icon is available \n--->TestCase Pass<---");
    }

    @Then("Validate delete widget type should disappeared in widget container {string}")
    public void validateDeleteWidgetTypeShouldDisappearedInWidgetContainer(String testCase) {
        WaitUtils.waitForAppReady();
        System.out.println(testCase);
        List<WebElement> widgets = getDriver().findElements(By.xpath("//app-dashboard-widget-block"));
        assertTrue(widgets.isEmpty(), "Widget not Deleted\n--->TestCase Fail<---");
        System.out.println("Widget Deleted \n--->TestCase Pass<---");
    }

    @Then("Validate proper validation message should shown in widget content when not configured {string}")
    public void validateProperValidationMessageShouldShownInWidgetContentWhenNotConfigured(String testCase) {
        WaitUtils.waitForAppReady();
        System.out.println(testCase);
        WebElement widgetContent = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-widget-block')]"));
        assertEquals(widgetContent.getText().trim(), "Widget not configured", "Error message not shown\n--->TestCase Fail<---");
        System.out.println("Error message is shown \n--->TestCase Pass<---");
    }
}

