package prolaborate.pages.components;

public enum Card {

    Create_Survey("Create Survey", "survey-manage-create-card"),
    Cloud_Readiness_Assessment("Cloud Readiness Assessment","survey-manage-cloud-readiness-card"),
    Lifecycle_Assessment("Lifecycle Assessment","survey-manage-lifecycle-card"),
    Application_Rationalization("Application Rationalization","survey-manage-application-card"),
    Stakeholder_Assessment("Stakeholder Assessment","survey-manage-stakeholder-card");

    private final String displayName;
    private final String dataTest;

    Card(String displayName, String dataTest) {
        this.displayName = displayName;
        this.dataTest = dataTest;
    }

    public String getDataTest() {
        return dataTest;
    }

    public static Card fromDisplayName(String name) {
        for (Card card : values()) {
            if (card.displayName.equalsIgnoreCase(name)) {
                return card;
            }
        }
        throw new IllegalArgumentException("Invalid card name: " + name);
    }
}