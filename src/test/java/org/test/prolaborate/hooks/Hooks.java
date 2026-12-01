package org.test.prolaborate.hooks;

import io.cucumber.java.After;
import io.cucumber.java.Before;
import io.cucumber.java.Scenario;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.base.BaseClass;
import prolaborate.core.db.DatabaseFactory;
import prolaborate.core.db.DatabaseService;
import prolaborate.utils.ConfigReader;
import prolaborate.utils.FeatureUtil;

import com.aventstack.extentreports.cucumber.adapter.ExtentCucumberAdapter;

import java.util.List;

import static prolaborate.utils.FileUtil.clearDownloadedFiles;

public class Hooks extends BaseSteps {

    private static final ThreadLocal<Scenario> SCENARIO = new ThreadLocal<>();
    // Thread-safe timestamp storage
    private static final ThreadLocal<String> CURRENT_DB_TIMESTAMP = new ThreadLocal<>();

    private static final ThreadLocal<String> EA_START_BINLOG_POSITION = new ThreadLocal<>();

    public static Scenario getScenario() {
        Scenario scenario = SCENARIO.get();
        if (scenario == null) {
            throw new IllegalStateException("Scenario is not set for this thread");
        }
        return scenario;
    }

    @Before
    public void OpenBrowser(Scenario scenario) throws Exception {

        SCENARIO.set(scenario);
        FeatureUtil.extractFeatureData(scenario);
        BaseClass.initialize();
        initPage();

        // 1. Get the Database Service from the Factory
        DatabaseService dbService = DatabaseFactory.getDatabaseService();

        // 2. Fetch the timestamp and save it securely for this thread
        String timestamp = dbService.getCurrentDbTimestamp();
        CURRENT_DB_TIMESTAMP.set(timestamp);

        String eaStartPosition = dbService.getEaBinlogPosition();
        EA_START_BINLOG_POSITION.set(eaStartPosition);

        System.out.println("EA DB Start Position : " + eaStartPosition);

        String tags = String.join(" ", scenario.getSourceTagNames());

        System.out.println("DB Timestamp : " + timestamp);
        System.out.println("Module Name : " + FeatureUtil.moduleName);
        System.out.println("Sub-Module Name : " + FeatureUtil.featureFile);

        // Directly update the Scenario header node in ExtentReports
        ExtentCucumberAdapter.getCurrentScenario().getModel().setName(
                "<b>" + tags + "</b> | " + scenario.getName()
        );
    }

    @After(order = 2)
    public void dbRestoring() throws Exception {

        if (!ConfigReader.getBoolean("db.restore.enabled")) {
            System.out.println("DB restore disabled via config.properties");
            return;
        }

        String timestamp = CURRENT_DB_TIMESTAMP.get();

        if (timestamp == null) {
            System.out.println("DB Timestamp is null. Skipping restore.");
            return;
        }

        DatabaseService dbService = DatabaseFactory.getDatabaseService();

        Exception restoreException = null;

        // 1. Restore EA database
        try {

            String eaEndPosition = dbService.getEaBinlogPosition();
            String eaStartPosition = EA_START_BINLOG_POSITION.get();

            System.out.println("EA DB Start Position : " + eaStartPosition);
            System.out.println("EA DB End Position   : " + eaEndPosition);

            if (eaStartPosition != null
                    && !eaStartPosition.isBlank()
                    && !eaStartPosition.equals(eaEndPosition)) {

                List<String> eaModifiedTables =
                        dbService.getEaModifiedTables(
                                eaStartPosition,
                                eaEndPosition
                        );

                System.out.println("EA Modified Tables - " + eaModifiedTables);

                dbService.eaSmartRestore(eaModifiedTables);

            } else {
                System.out.println("No EA database changes detected.");
            }

        } catch (Exception e) {

            restoreException = e;
            System.err.println("EA database restoration failed: " + e.getMessage());
        }

        // 2. Restore Prolaborate database
        try {

            List<String> modifiedTables =
                    dbService.getProlaborateModifiedTables(timestamp);

            System.out.println("Modified Tables - " + modifiedTables);

            dbService.prolaborateSmartRestore(modifiedTables);

        } catch (Exception e) {

            if (restoreException != null) {
                restoreException.addSuppressed(e);
            } else {
                restoreException = e;
            }

            System.err.println("Prolaborate database restoration failed: "
                    + e.getMessage());
        }

        if (restoreException != null) {
            throw restoreException;
        }
    }

//    @After(value = "@EA_DB_Update", order = 3)
//    public void eaDataBaseUpdate() throws Exception {
//        // Get the Database Service from the Factory
//        DatabaseService dbService = DatabaseFactory.getDatabaseService();
//        dbService.updateObjectProperty("14036", "demo", "2");
//        dbService.updateObjectProperty("13775", "demo", "4");
//        dbService.updateObjectProperty("12159", "demo", "2");
//        dbService.updateObjectProperty("12159", "adHoc", "false");
//        dbService.updateObjectProperty("12159", "script", "Ready");
//        dbService.updateObjectProperty("12159", "integer", "5");
//        dbService.updateObjectProperty("12159", "Date", "25-06-2026");
//    }

    @After(order = 0)
    public void closeBrowser() {
        try {
            BaseClass.quit();
            clearDownloadedFiles();
            clearPages();

        } finally {

            SCENARIO.remove();
            CURRENT_DB_TIMESTAMP.remove();
            EA_START_BINLOG_POSITION.remove();

            System.out.println("\n *Successfully closed the browser* \n");
        }
    }
}