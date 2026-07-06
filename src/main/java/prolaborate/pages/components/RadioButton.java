package prolaborate.pages.components;

public enum RadioButton {
    CUSTOMIZED_ACCESS("Customized Access","Customized"),
    SINGLE_ACCESS("Single Access","Single"),
    SUM("Sum","sum"),
    COUNT("Count","count");

    private final String displayName;
    private final String id;

    RadioButton(String displayName, String id) {
        this.displayName = displayName;
        this.id = id;
    }

    public String getId() {
        return id;
    }

    public static RadioButton fromDisplayName(String name) {
        for (RadioButton radioButton : values()) {
            if (radioButton.displayName.equalsIgnoreCase(name)) {
                return radioButton;
            }
        }
        throw new IllegalArgumentException("Invalid Radio Button name: " + name);
    }
}
