package prolaborate.pages.components;

public enum Dropdown {
    SYMBOL("Symbol"),
    PREFIX_SUFFIX("Prefix/Suffix"),
    DEFAULT_DASHBOARD("Default Dashboard"),
    USER_GROUPS("User Groups *"),
    SELECT_PROFILE("Select Profile"),
    LEGEND_POSITION("Legend Position"),
    FONT_FAMILY("Font Family"),
    DISPLAY_DATE_FORMAT("Display Date Format"),
    POSITION("Position"),
    SHARE_LINK_TYPE("Share Link Type"),
    DASHBOARD_FILTER("Dashboard Filter"),
    WIDGET_FILTER("Widget Filter"),
    CHART_SETTINGS("Chart Settings"),
    SHARE("Share"),
    CHANGE_STATUS("Change Status"),
    MFA("MFA"),
    STEREOTYPE("Stereotype*"),
    PROPERTY("PROPERTY"),
    CONDITION("CONDITION"),
    VALUE("VALUE"),
    TEMPLATE("Template (recommended)"),
    EA_DATE_FORMAT("EA Date Format"),
    SELECT_USER_GROUPS("Select User Groups"),
    USER_GROUP_MEMBERSHIP("User Group Membership"),
    NUMBER_OF_ROWS_TO_SHOW_BY_DEFAULT("Number of rows to show by default"),
    CO_AUTHORS("Co-Authors");



    private final String uiValue;

    Dropdown(String uiValue) {
        this.uiValue = uiValue;
    }

    public String getUiValue() {
        return uiValue;
    }
}
