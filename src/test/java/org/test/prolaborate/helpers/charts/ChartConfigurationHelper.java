package org.test.prolaborate.helpers.charts;

import org.jspecify.annotations.NonNull;
import org.openqa.selenium.By;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.CommonUiSteps;
import org.test.prolaborate.stepDefinitions.common.WidgetConfigurationSteps;

import java.util.Map;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class ChartConfigurationHelper extends BaseSteps {

    private final CommonUiSteps commonUiSteps;
    private final WidgetConfigurationSteps widgetConfigurationSteps;

    public ChartConfigurationHelper() {
        this.commonUiSteps = new CommonUiSteps();
        this.widgetConfigurationSteps = new WidgetConfigurationSteps();
    }

    // ===================================================================================
    // MAIN CONFIGURATION METHODS
    // ===================================================================================

    public void configureSingleLevelChart(@NonNull Map<String, String> inputMap, String Chart_Type, int level) {
        waitForAppReady();
        waitForCommonLoader();

        // 1. Common Configuration (Applies to all Single Level Charts)
        selectSourcePackage(inputMap);
        selectMultipleFromDropdown(inputMap, "Specify Type", "Type", level);
        toggleFullyQualifiedName(inputMap, level);

        // Handle Lifecycle Road Map stereotype quirk
        String stereotypeLabel = "Lifecycle Road Map".equals(Chart_Type) ? "Stereotype*" : "Stereotype";
        selectMultipleFromDropdown(inputMap, "Specify Stereotype", stereotypeLabel, level);

        configureFilterByProperty(inputMap, level);

        // 2. Chart-Specific Configurations
        switch (Chart_Type) {
            case "Pie":
            case "Donut":
                selectSingleFromDropdown(inputMap, "Build Chart based on", "Build Chart based on *", 1, level);
                selectSingleFromDropdown(inputMap, "Build Chart based on Search", "Build Chart based on *", 2, level);
                break;

            case "Bar":
            case "Stacked Bar":
                configureAxis(inputMap, "Y-Axis *", "Y-Axis", level);
                configureAxis(inputMap, "Group values in Y-axis [optional]", "Group values in Y-axis", level);
                selectRadioButton(inputMap, "Group values By");
                selectRadioButton(inputMap, "X-Axis By");
                configureAxis(inputMap, "X-Axis", "X-Axis", level);
                break;

            case "Column":
            case "Stacked Column":
                configureAxis(inputMap, "X-Axis *", "X-Axis", level);
                configureAxis(inputMap, "Group values in X-axis [optional]", "Group values in X-axis", level);
                selectRadioButton(inputMap, "Group values By");
                selectRadioButton(inputMap, "Y-Axis By");
                configureAxis(inputMap, "Y-Axis", "Y-Axis", level);
                break;

            case "Bubble":
                configureAxis(inputMap, "X-Axis *", "X-Axis", level);
                configureAxis(inputMap, "Y-Axis *", "Y-Axis", level);
                configureAxis(inputMap, "Display Label", "Display Label", level);
                selectRadioButton(inputMap, "Size of Bubble based on By");
                configureAxis(inputMap, "Size of Bubble based on", "Size of Bubble based on", level);
                break;

            case "Road Map":
                selectSingleFromDropdown(inputMap, "Date Format", "DATE FORMAT *", 1, level);
                configureAxis(inputMap, "START DATE *", "Start Date", level);
                configureAxis(inputMap, "END DATE *", "End Date", level);
                configureAxis(inputMap, "Color-code Roadmap items based on", "Color-code Roadmap items based on", level);
                configureAxis(inputMap, "Group Roadmap Items By", "Group Roadmap Items By", level);
                break;
        }
    }

    public void configureLevel1(@NonNull Map<String, String> inputMap, int level) {
        selectSourcePackage(inputMap);
        selectMultipleFromDropdown(inputMap, "Filter by Type", "Filter byTType", level);
        toggleFullyQualifiedName(inputMap, level);
        selectMultipleFromDropdown(inputMap, "Filter by Stereotype", "Filter bySStereotype", level);

        configureFilterByProperty(inputMap, level);

        configureAxis(inputMap, "Group Level by", "Group Level", level); // Reusing Axis logic for grouping
        configureAxis(inputMap, "Color-code pie based on", "Color-code pie based on Type Name", level);
        configureDisplayLabel(inputMap, level);
    }

    public void configureLevel2(@NonNull Map<String, String> inputMap, int level) {
        clickAddLevel(level);
        sleep();

        selectSingleFromDropdown(inputMap, "Choose connector direction", "Choose connector direction", 1, level);
        selectMultipleFromDropdown(inputMap, "Choose connector Type", "Choose connectorTType", level);
        toggleFullyQualifiedName(inputMap, level);
        selectMultipleFromDropdown(inputMap, "Choose connector Stereotype", "Choose connectorSStereotype", level);

        selectMultipleFromDropdown(inputMap, "Filter by Type", "Filter byTType", level);
        selectMultipleFromDropdown(inputMap, "Filter by Stereotype", "Filter bySStereotype", level);

        configureFilterByProperty(inputMap, level);
        configureAxis(inputMap, "Color-code pie based on", "Color-code pie based on Type Name", level);
        configureDisplayLabel(inputMap, level);
    }

    // ===================================================================================
    // PRIVATE HELPER METHODS (The Engine)
    // ===================================================================================

    private void selectSourcePackage(Map<String, String> inputMap) {
        String rootPackage = inputMap.get("RootPackage");
        if (rootPackage == null || rootPackage.isEmpty()) return;

        String[] nodes = rootPackage.split(">");
        for (String node : nodes) {
            widgetConfigurationSteps.user_expand_the(node.trim());
        }
        widgetConfigurationSteps.user_select_from_source_selection(inputMap.get("Source Name"));
    }

    private void configureFilterByProperty(Map<String, String> inputMap, int level) {
        selectSingleFromDropdown(inputMap, "Filter by Property Type", "Filter by Property", 1, level);
        selectSingleFromDropdown(inputMap, "Property Search", "Filter by Property", 2, level);
        selectSingleFromDropdown(inputMap, "Condition", "Filter by Property", 3, level);

        String filterValues = inputMap.get("Filter Value(s)");
        if (filterValues != null && !filterValues.isEmpty()) {
            for (String value : filterValues.split(",")) {
                widgetConfigurationSteps.userEnterFilterValueForFilterByProperty(1, value.trim());
            }
        }
    }

    private void configureAxis(Map<String, String> inputMap, String uiLabel, String mapPrefix, int level) {
        // Handles repetitive Property Type / Property Name pairs (X-Axis, Y-Axis, Groups, etc.)
        selectSingleFromDropdown(inputMap, mapPrefix + " Property Type", uiLabel, 1, level);
        selectSingleFromDropdown(inputMap, mapPrefix + " Property Name", uiLabel, 2, level);

        // Handles alternate naming fallback (e.g., "Group Level Search" instead of "Property Name")
        if (inputMap.get(mapPrefix + " Property Name") == null) {
            selectSingleFromDropdown(inputMap, mapPrefix + " Search", uiLabel, 2, level);
        }
    }

    private void configureDisplayLabel(Map<String, String> inputMap, int level) {
        String displayLabelBy = inputMap.get("Display Label Section");
        String displayLabelByPropertyName = inputMap.get("Display Label Field");

        if (displayLabelBy == null || displayLabelByPropertyName == null) return;

        if (!displayLabelBy.equals("Basic Properties") && !displayLabelByPropertyName.equals("Name")) {
            selectSingleFromDropdown(inputMap, "Display Label Section", "Display Label *", 1, level);
            selectSingleFromDropdown(inputMap, "Display Label Field", "Display Label *", 2, level);
        }
    }

    private void toggleFullyQualifiedName(Map<String, String> inputMap, int level) {
        String fqNameToggle = inputMap.get("Fully Qualified Name");
        if ("true".equalsIgnoreCase(fqNameToggle)) {
            widgetConfigurationSteps.userFullyQualifiedNameLevel("ON", level);
        }
    }

    // --- Core Generic UI Handlers ---

    private void selectSingleFromDropdown(Map<String, String> inputMap, String mapKey, String uiLabel, int index, int level) {
        String value = inputMap.get(mapKey);
        if (value != null && !value.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel(uiLabel, index, level);
            commonUiSteps.userSelectFromDropdown("select", value);
        }
    }

    private void selectMultipleFromDropdown(Map<String, String> inputMap, String mapKey, String uiLabel, int level) {
        String values = inputMap.get(mapKey);
        if (values != null && !values.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel(uiLabel, 1, level);
            for (String val : values.split(",")) {
                commonUiSteps.userSelectFromDropdown("select", val.trim());
            }
            // Close the dropdown after multiple selections
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel(uiLabel, 1, level);
        }
    }

    private void selectRadioButton(Map<String, String> inputMap, String mapKey) {
        String radioId = inputMap.get(mapKey);
        if (radioId != null && !radioId.isEmpty()) {
            // Uses your case-insensitive XPath approach to keep compatibility with your UI
            String xpath = "//*[translate(@id, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '" + radioId.toLowerCase() + "']";
            getDriver().findElement(By.xpath(xpath)).click();
        }
    }

    private void clickAddLevel(int level) {
        getDriver().findElement(By.xpath("//span[contains(text(),'Add Level " + level + "')]")).click();
    }
}