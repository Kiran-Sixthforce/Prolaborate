package prolaborate.pages.components;

import lombok.Getter;

public enum RadioButton {

    INCOMING("Incoming", "sourcetotarget", null),
    OUTGOING("Outgoing", "targettosource", null),
    CUSTOMIZED_ACCESS("Customized Access", "Customized", null),
    SINGLE_ACCESS("Single Access", "Single", null),
    SUM("Sum", "sum", null),
    COUNT("Count", "count", null),
    UPLOAD_MDG("Upload MDG", null, "modlang-file-radio"),
    SHOW_ALL_STEREOTYPES("Show all Stereotypes", null, "modlang-taggedvalues-all-radio"),
    SHOW_UNRECOGNIZED_STEREOTYPES("Show only for unrecognized Stereotypes", null, "modlang-taggedvalues-unrecognized-radio");

    private final String displayName;

    @Getter
    private final String id;

    @Getter
    private final String dataTest;

    RadioButton(String displayName, String id, String dataTest) {
        this.displayName = displayName;
        this.id = id;
        this.dataTest = dataTest;
    }

    public static RadioButton fromDisplayName(String name) {
        for (RadioButton radioButton : values()) {
            if (radioButton.displayName.equalsIgnoreCase(name)) {
                return radioButton;
            }
        }
        throw new IllegalArgumentException("Invalid radioButton name: " + name);
    }

    public boolean hasId() {
        return id != null && !id.isBlank();
    }

    public boolean hasDataTest() {
        return dataTest != null && !dataTest.isBlank();
    }
}