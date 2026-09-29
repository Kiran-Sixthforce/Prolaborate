package prolaborate.core.driver;

import org.openqa.selenium.WebDriver;

import java.util.Objects;
import java.util.Optional;

public final class DriverManager {

    private static final ThreadLocal<DriverSession> SESSION = ThreadLocal.withInitial(DriverSession::new);

    private DriverManager() {
    }

    public static void setPrimaryDriver(WebDriver driver) {
        if (driver == null) {
            throw new IllegalArgumentException("WebDriver cannot be null");
        }

        DriverSession session = SESSION.get();
        session.primaryDriver = driver;
        session.activeDriver = driver;
    }

    public static void setIncognitoDriver(WebDriver driver) {
        if (driver == null) {
            throw new IllegalArgumentException("WebDriver cannot be null");
        }

        DriverSession session = SESSION.get();
        session.incognitoDriver = driver;
        session.activeDriver = driver;
    }

    public static WebDriver getDriver() {
        DriverSession session = SESSION.get();
        return Objects.requireNonNull(session.activeDriver, "WebDriver is not set for this thread");
    }

    public static void switchTo(String type) {
        DriverSession session = SESSION.get();

        if ("incognito".equalsIgnoreCase(type)) {
            session.activeDriver = Objects.requireNonNull(
                    session.incognitoDriver,
                    "Incognito driver has not been initialized"
            );
            return;
        }

        session.activeDriver = Objects.requireNonNull(
                session.primaryDriver,
                "Primary driver has not been initialized"
        );
    }

    public static void quitAllDrivers() {
        DriverSession session = SESSION.get();

        Optional.ofNullable(session.primaryDriver).ifPresent(WebDriver::quit);
        if (session.incognitoDriver != null && session.incognitoDriver != session.primaryDriver) {
            session.incognitoDriver.quit();
        }

        SESSION.remove();
    }

    private static final class DriverSession {
        private WebDriver primaryDriver;
        private WebDriver incognitoDriver;
        private WebDriver activeDriver;
    }
}
