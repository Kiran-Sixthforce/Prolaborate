package prolaborate.pages.components;

public enum Dropdown {
    CONNECTOR_STEREOTYPE("Connector Stereotype *", null),
    APPLICATION("Application *", null),
    PROJECT("Project *", null),
    ITEM_TYPE("Item Type *", null),
    CUSTOM_PROPERTY_TYPE("Type *", null),
    SYMBOL("Symbol", null),
    PREFIX_SUFFIX("Prefix/Suffix", null),
    DEFAULT_DASHBOARD("Default Dashboard", null),
    USER_GROUPS("User Groups *", null),
    SELECT_PROFILE("Select Profile", null),
    LEGEND_POSITION("Legend Position", null),
    FONT_FAMILY("Font Family", null),
    DISPLAY_DATE_FORMAT("Display Date Format", null),
    POSITION("Position", null),
    SHARE_LINK_TYPE("Share Link Type", null),
    DASHBOARD_FILTER("Dashboard Filter", null),
    WIDGET_FILTER("Widget Filter", null),
    //Following line is added by saravanan
    TYPE("Type", null),
    CHART_SETTINGS("Chart Settings", null),
    SHARE("Share", null),
    CHANGE_STATUS("Change Status", null),
    MFA("MFA", null),
    STEREOTYPE("Stereotype*", null),
//    Following line is added by the Saravanan
    STEREOTYPE_DIAGRAM("Stereotype", null),
    CATEGORY("Category", null),//this add by saravanan for the category in the hyperlink
    PROPERTY("PROPERTY", null),
    CONDITION("CONDITION", null),
    VALUE("VALUE", null),
    TEMPLATE("Template (recommended)", null),
    EA_DATE_FORMAT("EA Date Format", null),
    SELECT_USER_GROUPS("Select User Groups", null),
    USER_GROUP_MEMBERSHIP("User Group Membership", null),
    NUMBER_OF_ROWS_TO_SHOW_BY_DEFAULT("Number of rows to show by default", null),
    CO_AUTHORS("Co-Authors", null),
    REVIEW_DIAGRAMS_AUTHOR("Review Diagrams Author", "review-diagrams-author-multiselect"),
    REVIEW_DIAGRAMS_TYPES("Review Diagrams Types", "review-diagrams-type-multiselect"),
    REVIEW_ITEMS_STATUS("Review Items Status", "review-items-status-dropdown"),
    REVIEW_ITEMS_STEREOTYPE("Review Items Stereotype", "review-items-stereotype-multiselect"),
    CHOOSE_FROM_EXISTING_MDG("Choose from existing MDG", "modlang-existing-dropdown"),
    ASSIGNED_USER_GROUPS("Assigned User Groups", "mdgprofile-usergroups-multiselect");


    private final String uiValue;
    private final String dataTest;

    Dropdown(String uiValue, String dataTest) {
        this.uiValue = uiValue;
        this.dataTest = dataTest;
    }

    public String getUiValue() {
        return uiValue;
    }

    public String getDataTest() {
        return dataTest;
    }

    public boolean hasDataTest() {
        return dataTest != null && !dataTest.isBlank();
    }
}
