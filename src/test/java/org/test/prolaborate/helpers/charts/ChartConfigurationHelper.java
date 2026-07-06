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

    public void configureSingleLevelChart (@NonNull Map<String, String> inputMap, String Chart_Type, int level) {
        waitForAppReady();
        waitForCommonLoader();

        //Select Source package or Element
        String rootPackage = inputMap.get("RootPackage");
        if (rootPackage != null && !rootPackage.isEmpty()) {
            String[] modelLevels = rootPackage.split(">");
            for (String modelLevel : modelLevels) {
                String rootNodes = modelLevel.trim();
                // last one: click only
                widgetConfigurationSteps.user_expand_the(rootNodes);
            }
            widgetConfigurationSteps.user_select_from_source_selection(inputMap.get("Source Name"));
        }

        //Select Type
        String filterType = inputMap.get("Specify Type");
        if (filterType != null && !filterType.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Type", 1, level);
            String[] types = filterType.split(",");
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

        //Select Stereotype
        String filterStereoType = inputMap.get("Specify Stereotype");
        if (filterStereoType != null && !filterStereoType.isEmpty()) {
            if (Chart_Type.equals("Lifecycle Road Map")) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Stereotype*", 1, level);
            } else {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Stereotype", 1, level);
            }

            String[] stereotypes = filterStereoType.split(",");
            for (String s : stereotypes) {
                String stereotypesName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",stereotypesName);
            }
            if (!Chart_Type.equals("Lifecycle Road Map")) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Stereotype", 1, level);
            }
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

        if (Chart_Type.equals("Pie") || Chart_Type.equals("Donut")) {
            //Select Build Chart based on
            String buildChartBasedOn = inputMap.get("Build Chart based on");
            if (buildChartBasedOn != null && !buildChartBasedOn.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Build Chart based on *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",buildChartBasedOn);
            }

            String buildChartBasedOnSearch = inputMap.get("Build Chart based on Search");
            if (buildChartBasedOnSearch != null && !buildChartBasedOnSearch.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Build Chart based on *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",buildChartBasedOnSearch);
            }
        }

        if (Chart_Type.equals("Bar") || Chart_Type.equals("Stacked Bar")) {

            //Select Y-Axis
            String y_Axis_PropertyType = inputMap.get("Y-Axis Property Type");
            if (y_Axis_PropertyType != null && !y_Axis_PropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Y-Axis *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",y_Axis_PropertyType);
            }

            String y_Axis_PropertyName = inputMap.get("Y-Axis Property Name");
            if (y_Axis_PropertyName != null && !y_Axis_PropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Y-Axis *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",y_Axis_PropertyName);
            }

            String Group_values_in_Yaxis_Property_Type = inputMap.get("Group values in Y-axis Property Type");
            if (Group_values_in_Yaxis_Property_Type != null && !Group_values_in_Yaxis_Property_Type.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Group values in Y-axis [optional]", 1, level);
                commonUiSteps.userSelectFromDropdown("select",Group_values_in_Yaxis_Property_Type);
            }

            String Group_values_in_Yaxis_PropertyName = inputMap.get("Group values in Y-axis Property Name");
            if (Group_values_in_Yaxis_PropertyName != null && !Group_values_in_Yaxis_PropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Group values in Y-axis [optional]", 2, level);
                commonUiSteps.userSelectFromDropdown("select",Group_values_in_Yaxis_PropertyName);
            }

            String groupValuesBy = inputMap.get("Group values By");
            if (groupValuesBy != null && !groupValuesBy.isEmpty()) {
                getDriver().findElement(By.id(groupValuesBy.toLowerCase())).click();
            }

            //Select X-Axis
            String X_Axis_By = inputMap.get("X-Axis By");
            if (X_Axis_By != null && !X_Axis_By.isEmpty()) {
                getDriver().findElement(By.id(X_Axis_By.toLowerCase())).click();
            }

            String x_Axis_PropertyType = inputMap.get("X-Axis Property Type");
            if (x_Axis_PropertyType != null && !x_Axis_PropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("X-Axis", 1, level);
                commonUiSteps.userSelectFromDropdown("select",x_Axis_PropertyType);
            }

            String x_Axis_PropertyName = inputMap.get("X-Axis Property Name");
            if (x_Axis_PropertyName != null && !x_Axis_PropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("X-Axis", 2, level);
                commonUiSteps.userSelectFromDropdown("select",x_Axis_PropertyName);
            }

        }

        if (Chart_Type.equals("Column") || Chart_Type.equals("Stacked Column")) {

            //Select X-Axis
            String x_Axis_PropertyType = inputMap.get("X-Axis Property Type");
            if (x_Axis_PropertyType != null && !x_Axis_PropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("X-Axis *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",x_Axis_PropertyType);
            }

            String x_Axis_PropertyName = inputMap.get("X-Axis Property Name");
            if (x_Axis_PropertyName != null && !x_Axis_PropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("X-Axis *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",x_Axis_PropertyName);
            }

            String Group_values_in_Yaxis_Property_Type = inputMap.get("Group values in X-axis Property Type");
            if (Group_values_in_Yaxis_Property_Type != null && !Group_values_in_Yaxis_Property_Type.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Group values in X-axis [optional]", 1, level);
                commonUiSteps.userSelectFromDropdown("select",Group_values_in_Yaxis_Property_Type);
            }

            String Group_values_in_Yaxis_PropertyName = inputMap.get("Group values in X-axis Property Name");
            if (Group_values_in_Yaxis_PropertyName != null && !Group_values_in_Yaxis_PropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Group values in X-axis [optional]", 2, level);
                commonUiSteps.userSelectFromDropdown("select",Group_values_in_Yaxis_PropertyName);
            }

            String groupValuesBy = inputMap.get("Group values By");
            if (groupValuesBy != null && !groupValuesBy.isEmpty()) {
                getDriver().findElement(By.id(groupValuesBy.toLowerCase())).click();
            }

            //Select Y-Axis
            String Y_Axis_By = inputMap.get("Y-Axis By");
            if (Y_Axis_By != null && !Y_Axis_By.isEmpty()) {
                getDriver().findElement(By.id(Y_Axis_By.toLowerCase())).click();
            }

            String y_Axis_PropertyType = inputMap.get("Y-Axis Property Type");
            if (y_Axis_PropertyType != null && !y_Axis_PropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Y-Axis", 1, level);
                commonUiSteps.userSelectFromDropdown("select",y_Axis_PropertyType);
            }

            String y_Axis_PropertyName = inputMap.get("Y-Axis Property Name");
            if (y_Axis_PropertyName != null && !y_Axis_PropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Y-Axis", 2, level);
                commonUiSteps.userSelectFromDropdown("select",y_Axis_PropertyName);
            }

        }

        if (Chart_Type.equals("Bubble")) {

            //Select X-Axis
            String x_Axis_PropertyType = inputMap.get("X-Axis Property Type");
            if (x_Axis_PropertyType != null && !x_Axis_PropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("X-Axis *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",x_Axis_PropertyType);
            }

            String x_Axis_PropertyName = inputMap.get("X-Axis Property Name");
            if (x_Axis_PropertyName != null && !x_Axis_PropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("X-Axis *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",x_Axis_PropertyName);
            }

            //Select Y-Axis
            String y_Axis_PropertyType = inputMap.get("Y-Axis Property Type");
            if (y_Axis_PropertyType != null && !y_Axis_PropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Y-Axis *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",y_Axis_PropertyType);
            }

            String y_Axis_PropertyName = inputMap.get("Y-Axis Property Name");
            if (y_Axis_PropertyName != null && !y_Axis_PropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Y-Axis *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",y_Axis_PropertyName);
            }

            //Select Display Label
            String displayLabelPropertyType = inputMap.get("Display Label Property Type");
            if (displayLabelPropertyType != null && !displayLabelPropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Display Label", 1, level);
                commonUiSteps.userSelectFromDropdown("select",displayLabelPropertyType);
            }

            String displayLabelPropertyName = inputMap.get("Display Label Property Name");
            if (displayLabelPropertyName != null && !displayLabelPropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Display Label", 2, level);
                commonUiSteps.userSelectFromDropdown("select",displayLabelPropertyName);
            }

            String Size_of_Bubble_based_on_By = inputMap.get("Size of Bubble based on By");
            if (Size_of_Bubble_based_on_By != null && !Size_of_Bubble_based_on_By.isEmpty()) {
                getDriver().findElement(By.xpath("//*[translate(@id, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '" + Size_of_Bubble_based_on_By + "']")).click();
            }

            String sizeOfBubbleBasedOnPropertyType = inputMap.get("Size of Bubble based on Property Type");
            if (sizeOfBubbleBasedOnPropertyType != null && !sizeOfBubbleBasedOnPropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Size of Bubble based on", 1, level);
                commonUiSteps.userSelectFromDropdown("select",sizeOfBubbleBasedOnPropertyType);
            }

            String sizeOfBubbleBasedOnPropertyName = inputMap.get("Size of Bubble based on Property Name");
            if (sizeOfBubbleBasedOnPropertyName != null && !sizeOfBubbleBasedOnPropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Size of Bubble based on", 2, level);
                commonUiSteps.userSelectFromDropdown("select",sizeOfBubbleBasedOnPropertyName);
            }


        }

        if (Chart_Type.equals("Road Map")) {
            //Select DATE FORMAT
            String dateFormat = inputMap.get("Date Format");
            if (dateFormat != null && !dateFormat.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("DATE FORMAT *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",dateFormat);
            }

            //Select Start Date
            String startDatePropertyType = inputMap.get("Start Date Property Type");
            if (startDatePropertyType != null && !startDatePropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("START DATE *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",startDatePropertyType);
            }
            //Select Start Date
            String startDatePropertyName = inputMap.get("Start Date Property Name");
            if (startDatePropertyName != null && !startDatePropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("START DATE *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",startDatePropertyName);
            }

            //Select End Date
            String endDatePropertyType = inputMap.get("End Date Property Type");
            if (endDatePropertyType != null && !endDatePropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("END DATE *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",endDatePropertyType);
            }
            //Select End Date
            String endDatePropertyName = inputMap.get("End Date Property Name");
            if (endDatePropertyName != null && !endDatePropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("END DATE *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",endDatePropertyName);
            }

            //Select Color-code Roadmap items based on
            String colorCodeRoadmapItemsBasedOnPropertyType = inputMap.get("Color-code Roadmap items based on Property Type");
            if (colorCodeRoadmapItemsBasedOnPropertyType != null && !colorCodeRoadmapItemsBasedOnPropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Color-code Roadmap items based on", 1, level);
                commonUiSteps.userSelectFromDropdown("select",colorCodeRoadmapItemsBasedOnPropertyType);
            }

            String colorCodeRoadmapItemsBasedOnPropertyName = inputMap.get("Color-code Roadmap items based on Property Name");
            if (colorCodeRoadmapItemsBasedOnPropertyName != null && !colorCodeRoadmapItemsBasedOnPropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Color-code Roadmap items based on", 2, level);
                commonUiSteps.userSelectFromDropdown("select",colorCodeRoadmapItemsBasedOnPropertyName);
            }

            //Select Group Roadmap Items By
            String groupRoadmapItemsByPropertyType = inputMap.get("Group Roadmap Items By Property Type");
            if (groupRoadmapItemsByPropertyType != null && !groupRoadmapItemsByPropertyType.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Group Roadmap Items By", 1, level);
                commonUiSteps.userSelectFromDropdown("select",groupRoadmapItemsByPropertyType);
            }

            String groupRoadmapItemsByPropertyName = inputMap.get("Group Roadmap Items By Property Name");
            if (groupRoadmapItemsByPropertyName != null && !groupRoadmapItemsByPropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Group Roadmap Items By", 2, level);
                commonUiSteps.userSelectFromDropdown("select",groupRoadmapItemsByPropertyName);
            }
        }

    }

    public void configureLevel1(@NonNull Map<String, String> inputMap, int level) {
        //Select Source package or Element
        String rootPackage = inputMap.get("RootPackage");

        if (rootPackage == null || rootPackage.isEmpty()) return;

        for (String node : rootPackage.split(">")) {
            // last one: click only
            widgetConfigurationSteps.user_expand_the(node.trim());
        }
            widgetConfigurationSteps.user_select_from_source_selection(inputMap.get("Source Name"));


        //Select Filter by Type
        String filterByType = inputMap.get("Filter by Type");
        if (filterByType != null && !filterByType.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter byTType", 1, level);
            String[] types = filterByType.split(",");
            for (String s : types) {
                String typeName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",typeName);
            }
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter byTType", 1, level);
        }

        //Select Filter by Stereotype
        String fqNameToggle = inputMap.get("Fully Qualified Name");
        if (fqNameToggle != null && !fqNameToggle.isEmpty()) {
            if (fqNameToggle.equals("true")) {
                widgetConfigurationSteps.userFullyQualifiedNameLevel("ON", level);
            }
        }

        //Select Filter by Stereotype
        String filterByStereotype = inputMap.get("Filter by Stereotype");
        if (filterByStereotype != null && !filterByStereotype.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter bySStereotype", 1, level);
            String[] stereotypes = filterByStereotype.split(",");
            for (String s : stereotypes) {
                String stereotypesName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",stereotypesName);
            }
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter bySStereotype", 1, level);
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

        //Group Level By section
        String groupLevelBy = inputMap.get("Group Level by");
        if (groupLevelBy != null && !groupLevelBy.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Group Level by", 1, level);
            commonUiSteps.userSelectFromDropdown("select",groupLevelBy);
        }

        String groupLevelPropertyName = inputMap.get("Group Level Search");
        if (groupLevelPropertyName != null && !groupLevelPropertyName.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Group Level by", 2, level);
            commonUiSteps.userSelectFromDropdown("select",groupLevelPropertyName);
        }

        //Color-code pie based on section
        String colorCodeBy = inputMap.get("Color-code pie based on");
        if (colorCodeBy != null && !colorCodeBy.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Color-code pie based on", 1, level);
            commonUiSteps.userSelectFromDropdown("select",colorCodeBy);
        }

        String colorCodeByPropertyName = inputMap.get("Color-code pie based on Type Name");
        if (colorCodeByPropertyName != null && !colorCodeByPropertyName.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Color-code pie based on", 2, level);
            commonUiSteps.userSelectFromDropdown("select",colorCodeByPropertyName);
        }

        //Display Label  section
        String displayLabelBy = inputMap.get("Display Label Section");
        String displayLabelByPropertyName = inputMap.get("Display Label Field");
        if (!displayLabelBy.equals("Basic Properties") && !displayLabelByPropertyName.equals("Name")) {
            if (!displayLabelBy.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Display Label *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",displayLabelBy);
            }

            if (!displayLabelByPropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Display Label *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",displayLabelByPropertyName);
            }
        }
    }

    public void configureLevel2(@NonNull Map<String, String> inputMap, int level) {
        getDriver().findElement(By.xpath("//span[contains(text(),'Add Level "+level+"')]")).click();
        sleep();
        //Choose connector direction
        String connectorDirection = inputMap.get("Choose connector direction");
        if (connectorDirection != null && !connectorDirection.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Choose connector direction", 1, level);
            commonUiSteps.userSelectFromDropdown("select",connectorDirection);
        }

        //Choose connector Type
        String connectorType = inputMap.get("Choose connector Type");
        if (connectorType != null && !connectorType.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Choose connectorTType", 1, level);
            String[] connectorTypes = connectorType.split(",");
            for (String s : connectorTypes) {
                String connectorTypeName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",connectorTypeName);
            }
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Choose connectorTType", 1, level);
        }

        //Select Filter by Stereotype
        String fqNameToggle = inputMap.get("Fully Qualified Name");
        if (fqNameToggle != null && !fqNameToggle.isEmpty()) {
            if (fqNameToggle.equals("true")) {
                widgetConfigurationSteps.userFullyQualifiedNameLevel("ON", level);
            }
        }

        //Choose connector Stereotype
        String connectorStereotypeType = inputMap.get("Choose connector Stereotype");
        if (connectorStereotypeType != null && !connectorStereotypeType.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Choose connectorSStereotype", 1, level);
            String[] connectorStereotypeTypes = connectorStereotypeType.split(",");
            for (String s : connectorStereotypeTypes) {
                String connectorStereotypeTypeName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",connectorStereotypeTypeName);
            }
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Choose connectorSStereotype", 1, level);
        }


        //Select Filter by Type
        String filterType = inputMap.get("Filter by Type");
        if (filterType != null && !filterType.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter byTType", 1, level);
            String[] types = filterType.split(",");
            for (String s : types) {
                String typeName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",typeName);
            }
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter byTType", 1, level);
        }

        //Select Filter by Stereotype
        String filterStereoType = inputMap.get("Filter by Stereotype");
        if (filterStereoType != null && !filterStereoType.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter bySStereotype", 1, level);
            String[] stereotypes = filterStereoType.split(",");
            for (String s : stereotypes) {
                String stereotypesName = s.trim();
                commonUiSteps.userSelectFromDropdown("select",stereotypesName);
            }
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Filter bySStereotype", 1, level);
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

        //Color-code pie based on section
        String colorCodeBy = inputMap.get("Color-code pie based on");
        if (colorCodeBy != null && !colorCodeBy.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Color-code pie based on", 1, level);
            commonUiSteps.userSelectFromDropdown("select",colorCodeBy);
        }

        String colorCodeByPropertyName = inputMap.get("Color-code pie based on Type Name");
        if (colorCodeByPropertyName != null && !colorCodeByPropertyName.isEmpty()) {
            widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Color-code pie based on", 2, level);
            commonUiSteps.userSelectFromDropdown("select",colorCodeByPropertyName);
        }

        //Display Label  section
        String displayLabelBy = inputMap.get("Display Label Section");
        String displayLabelByPropertyName = inputMap.get("Display Label Field");
        if (!displayLabelBy.equals("Basic Properties") && !displayLabelByPropertyName.equals("Name")) {
            if (!displayLabelBy.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Display Label *", 1, level);
                commonUiSteps.userSelectFromDropdown("select",displayLabelBy);
            }

            if (!displayLabelByPropertyName.isEmpty()) {
                widgetConfigurationSteps.userOpenDropdownInDesignerConfigurationLevel("Display Label *", 2, level);
                commonUiSteps.userSelectFromDropdown("select",displayLabelByPropertyName);
            }
        }

    }


}


