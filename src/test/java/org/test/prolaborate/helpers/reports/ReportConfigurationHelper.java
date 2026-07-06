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

    public void configure(Map<String, String> inputMap, int level) {
        //Select Source package or Element
        String rootPackage = inputMap.get("RootPackage");

        if (rootPackage == null || rootPackage.isEmpty()) return;

        for (String node : rootPackage.split(">")) {
            // last one: click only
            widgetConfigurationSteps.user_expand_the(node.trim());
        }
        widgetConfigurationSteps.user_select_from_source_selection(inputMap.get("Source Name"));


        //Select Filter by Type
        String filterByType = inputMap.get("Type");
        if (filterByType != null && !filterByType.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Type", 1, level);
            String[] types = filterByType.split(",");
            for (String s : types) {
                String typeName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",typeName);
            }
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Type", 1, level);
        }

        //Select Filter by Stereotype
        String fqNameToggle = inputMap.get("Fully Qualified Name");
        if (fqNameToggle != null && !fqNameToggle.isEmpty()) {
            if (fqNameToggle.equals("true")) {
                widgetConfigurationSteps.userFullyQualifiedNameLevel("ON", level);
            }
        }

        //Select Filter by Stereotype
        String filterByStereotype = inputMap.get("Stereotype");
        if (filterByStereotype != null && !filterByStereotype.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Stereotype", 1, level);
            String[] stereotypes = filterByStereotype.split(",");
            for (String s : stereotypes) {
                String stereotypesName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",stereotypesName);
            }
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Stereotype", 1, level);
        }

        //Select Filter by Property
        String filterByPropertyType = inputMap.get("Filter by Property Type");
        if (filterByPropertyType != null && !filterByPropertyType.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter by Property", 1, level);
            commonUiSteps.userSelectFromDropdown("select",filterByPropertyType);
        }

        String filterByPropertyName = inputMap.get("Property Search");
        if (filterByPropertyName != null && !filterByPropertyName.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter by Property", 2, level);
            commonUiSteps.userSelectFromDropdown("select",filterByPropertyName);
        }

        String filterByCondition = inputMap.get("Condition");
        if (filterByCondition != null && !filterByCondition.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter by Property", 3, level);
            commonUiSteps.userSelectFromDropdown("select",filterByCondition);
        }

        String filterValues = inputMap.get("Filter Value(s)");
        if (filterValues != null && !filterValues.isEmpty()) {
            String[] values = filterValues.split(",");
            for (String s : values) {
                String value = s.trim();
                widgetConfigurationSteps.userEnterFilterValueForFilterByProperty(1, value);
            }
        }

    }
}
