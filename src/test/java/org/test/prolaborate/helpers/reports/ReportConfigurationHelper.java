package org.test.prolaborate.helpers.reports;

import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.CommonUiSteps;
import org.test.prolaborate.stepDefinitions.common.WidgetConfigurationSteps;

import java.util.Map;

public class ReportConfigurationHelper extends BaseSteps {

    private final CommonUiSteps commonUiSteps;
    private final WidgetConfigurationSteps widgetConfigurationSteps;

    public ReportConfigurationHelper() {
        this.commonUiSteps = new CommonUiSteps();
        this.widgetConfigurationSteps = new WidgetConfigurationSteps();
    }

    // ===================================================================================
    // MAIN CONFIGURATION METHOD
    // ===================================================================================

    public void configure(Map<String, String> inputMap, int level) {
        selectSourcePackage(inputMap);
        selectMultipleFromDropdown(inputMap, "Type", "Type", level);
        toggleFullyQualifiedName(inputMap, level);
        selectMultipleFromDropdown(inputMap, "Stereotype", "Stereotype", level);
        configureFilterByProperty(inputMap, level);
    }

    // ===================================================================================
    // PRIVATE HELPER METHODS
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

    private void toggleFullyQualifiedName(Map<String, String> inputMap, int level) {
        String fqNameToggle = inputMap.get("Fully Qualified Name");
        if ("true".equalsIgnoreCase(fqNameToggle)) {
            widgetConfigurationSteps.userFullyQualifiedNameLevel("ON", level);
        }
    }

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
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel(uiLabel, 1, level);
        }
    }
}