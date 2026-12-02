# Database Smart Restore -- Technical Documentation

> **Audience:** QA Automation Engineers and Developers\
> **Scope:** Prolaborate database restore + Enterprise Architect (EA)
> database smart restore\
> **Implementation reference:**
> `prolaborate.core.db.MySqlDatabaseUtils`\
> **Purpose:** Explain the restore lifecycle, implementation decisions,
> operational requirements, troubleshooting, and safe extension points.

------------------------------------------------------------------------

## 1. Why the framework needs database restoration

Automation scenarios create, update, and delete application data. If one
scenario leaves those changes in the database, a later scenario may
start with unexpected data and become order-dependent or fail for
reasons unrelated to the feature being tested.

The restore mechanism returns test data to a known baseline after a
scenario. The framework uses two different strategies because the two
databases have different restore requirements:

-   **Prolaborate database:** detect changed tables, then replace the
    table contents using INSERT statements from a baseline SQL dump.
-   **EA database:** inspect MySQL row-based binary logs, identify
    affected rows by primary key, and restore only those rows from a
    separate baseline database.

The intention is to avoid restoring every table after every scenario.

## 2. High-level architecture

``` mermaid
flowchart TD
    A["Cucumber scenario starts"] --> B["Before hook captures restore boundary"]
    B --> C["Automation scenario executes"]
    C --> D["After hook checks db.restore.enabled"]
    D -->|False| E["Skip automatic restore"]
    D -->|True| F["Database service selected"]
    F --> G["Prolaborate restore"]
    F --> H["EA restore"]
    G --> I["Detect changed tables using UPDATE_TIME"]
    I --> J["Load baseline SQL INSERT statements"]
    J --> K["Delete and repopulate changed tables"]
    H --> L["Capture end binlog position"]
    L --> M["Decode binlog range with mysqlbinlog"]
    M --> N["Parse table, operation and primary key"]
    N --> O["Read original row from ea_db_baseline"]
    O --> P["Update, delete inserted row, or reinsert deleted row"]
    K --> Q["Commit / rollback"]
    P --> Q
    Q --> R["Scenario cleanup completes"]
```

The diagram describes the responsibilities of the restore components.
The exact hook-to-method wiring must match the current checked-in
`Hooks.java` and `DatabaseService.java`.

### Main classes

  -----------------------------------------------------------------------
  Class                               Responsibility
  ----------------------------------- -----------------------------------
  `Hooks.java`                        Defines the Cucumber scenario
                                      lifecycle and triggers database
                                      work from hooks

  `DatabaseService.java`              Contract between the hooks and
                                      database implementation

  `DatabaseFactory.java`              Selects the MySQL or SQL Server
                                      implementation using `db.type`

  `MySqlDatabaseUtils.java`           Contains the MySQL Prolaborate and
                                      EA restore implementations

  `MsSqlDatabaseUtils.java`           SQL Server implementation; its
                                      detailed restore behavior is
                                      separate from this MySQL
                                      implementation

  `ConfigReader.java`                 Reads database and restore
                                      configuration
  -----------------------------------------------------------------------

### Database provider selection

The factory snapshot available for this documentation reads `db.type`:

-   `mssql` selects `MsSqlDatabaseUtils`.
-   Any other value, including a missing value, selects
    `MySqlDatabaseUtils`.

The factory caches the selected `DatabaseService` instance. It does not
create a new implementation on every call.

``` java
if (dbType != null && dbType.trim().equalsIgnoreCase("mssql")) {
    instance = new MsSqlDatabaseUtils();
} else {
    instance = new MySqlDatabaseUtils();
}
```

**Important:** The uploaded `DatabaseService.java` and `Hooks.java`
snapshots are older generic-interface versions, while the uploaded
`MySqlDatabaseUtils.java` contains the newer split Prolaborate/EA
methods (`getProlaborateModifiedTables`, `prolaborateSmartRestore`,
`getEaBinlogPosition`, `getEaModifiedTables`, and `eaSmartRestore`).
Before merging this document into the repository, compare those two
files with the current checked-in versions and ensure the hook/interface
method names match the implementation. Do not copy old method names into
new code without checking the current source.

------------------------------------------------------------------------

## 3. Scenario lifecycle and restore boundary

The restore process needs a boundary so it can distinguish changes made
by the current scenario from older database activity.

At scenario start, the framework captures the relevant starting state.
The automation then runs. At scenario end, the restore process reads
only changes after that boundary and applies the corresponding restore
operation.

For the MySQL implementation:

-   Prolaborate uses a database timestamp obtained with `SELECT NOW()`.
-   EA uses a binary log coordinate obtained with `SHOW MASTER STATUS`.

An EA binary log coordinate has this form:

``` text
binlog.000181:496186759
```

-   `binlog.000181` is the binary log file.
-   `496186759` is the byte position within that file.

For the EA flow, both a start and an end coordinate are required. The
implementation method `getEaModifiedTables(startPosition, endPosition)`
reads the interval between them.

### Thread safety

The uploaded `MySqlDatabaseUtils` stores detected EA row changes in:

``` java
ThreadLocal<List<EaRowChange>> detectedEaRowChanges
```

This keeps the detected changes associated with the executing thread
rather than sharing one mutable list across parallel scenario threads.
The EA restore method removes the ThreadLocal value in its `finally`
block; the no-change path also removes it.

The hook implementation should similarly keep scenario-specific
timestamps/binlog positions in thread-local storage when scenarios can
run in parallel.

### Restore enablement

The hook snapshot checks:

``` properties
db.restore.enabled=true
```

through `ConfigReader.getBoolean("db.restore.enabled")`. When disabled,
automatic restoration is skipped. This switch is operationally
important: disabling it means test data may remain changed after
execution.

------------------------------------------------------------------------

## 4. Prolaborate Smart Restore

### 4.1 Strategy

Prolaborate restoration works at **table level**, not row level:

1.  Capture a start timestamp.
2.  After the scenario, query `information_schema.tables` for base
    tables in the configured Prolaborate schema whose `UPDATE_TIME` is
    at or after the timestamp.
3.  Load the baseline SQL file and group its INSERT statements by table.
4.  For each modified table:
    -   Skip configured ignored tables.
    -   Confirm the table exists in the baseline dump.
    -   Delete the current table rows.
    -   Execute the baseline INSERT statements for that table.
5.  Commit the transaction. Roll back if restoration fails.

### 4.2 Detecting modified tables

Method: `getProlaborateModifiedTables(String startTime)`

The implementation queries:

``` sql
SELECT TABLE_NAME
FROM information_schema.tables
WHERE TABLE_SCHEMA = ?
  AND TABLE_TYPE = 'BASE TABLE'
  AND UPDATE_TIME >= ?;
```

The schema name comes from `db.prolaborate_database`. The method also
executes:

``` sql
SET @@information_schema_stats_expiry = 0;
```

This requests fresh table statistics rather than relying on cached
`information_schema` statistics.

**Interpretation:** the result is a list of tables that the metadata
query reports as updated since the scenario start time. It does not
identify individual rows.

### 4.3 Baseline SQL loading

The Prolaborate baseline path is read from:

``` properties
db.prolaborate_baseline.sql=...
```

Method: `loadProlaborateTableInserts()`

The loader:

1.  Resolves the configured path to an absolute path.
2.  Fails if the file does not exist.
3.  Reads the file as UTF-8.
4.  Removes SQL comments while respecting quoted strings and
    identifiers.
5.  Splits the content into SQL statements while avoiding semicolon
    splits inside quoted values.
6.  Finds `CREATE TABLE` statements to record which tables exist in the
    baseline.
7.  Finds `INSERT INTO` statements and groups them by normalized table
    name.
8.  Optionally runs baseline validation when `validate.baseline=true`.

This is why the dump must be readable as UTF-8 and contain the expected
table definitions and INSERT statements.

### 4.4 Ignored tables and baseline validation

The current uploaded implementation skips:

-   `oidctokens`
-   `userlogons`

These are configured in `prolaborateIgnoredTables`.

Before deleting data from a modified table, the restore code verifies
that the table is present in the baseline table set. If not, it throws
an exception rather than deleting data without a known baseline.

When `validate.baseline=true`, the validation reports:

-   Total tables discovered from CREATE TABLE statements.
-   Tables with INSERT statements.
-   Tables without INSERT statements.
-   Current live record counts for tables without INSERT statements.

A table with no INSERT statement is not necessarily an error in the
validation report, but it is a point that should be reviewed: the
restore loop will delete that table's current rows and then have no
baseline INSERT rows to execute.

### 4.5 Replacing a modified table

Method: `prolaborateSmartRestore(List<String> modifiedTables)`

The implementation:

-   Returns early when no tables were reported as modified.
-   Loads the baseline INSERT statements.
-   Opens a Prolaborate JDBC connection.
-   Disables foreign-key checks for the restore session.
-   Disables auto-commit.
-   Skips ignored tables.
-   Verifies each table is present in the baseline.
-   Executes `DELETE FROM <table>`.
-   Executes every baseline INSERT for that table.
-   Commits when all tables succeed.
-   Rolls back on an exception.
-   Attempts to re-enable foreign-key checks in `finally`.

The method logs the table being restored, success/failure, skipped
count, restored count, and elapsed time.

**Important behavior:** this is a full table data replacement for each
detected table. It is not a row-level merge. A table must have a
suitable baseline before it is allowed through this path.

### 4.6 SQL dump parsing helpers

  -----------------------------------------------------------------------
  Method                              Responsibility
  ----------------------------------- -----------------------------------
  `removeComments()`                  Removes line and block comments
                                      without treating comment markers
                                      inside quoted values as comments

  `splitSqlStatements()`              Splits SQL at semicolons outside
                                      single- or double-quoted strings

  `extractTableName()`                Extracts the table name from an
                                      INSERT statement

  `getTableRecordCount()`             Counts current rows for baseline
                                      validation; validates the table
                                      identifier before constructing SQL

  `elapsedSeconds()`                  Calculates elapsed execution time
                                      for logs
  -----------------------------------------------------------------------

### 4.7 Connection retry

`getConnectionWithRetry()` tries to open a JDBC connection up to three
times. It logs each failed attempt and waits two seconds between
attempts. If all attempts fail, it throws a runtime exception with the
last SQL exception as its cause.

The JDBC URLs are built from `db.host`, `db.port`,
`db.prolaborate_database`, and `db.ea_database`. The URLs include
multi-query support, batched-statement rewriting, reconnect, connection
timeout, socket timeout, and TCP keepalive options.

------------------------------------------------------------------------

## 5. EA Smart Restore

### 5.1 Why EA uses a different strategy

EA restoration is row-oriented. Reloading an entire EA table would be
unnecessarily broad and could disturb records unrelated to the current
scenario.

The EA implementation instead uses:

-   MySQL row-based binary logs to identify changed records.
-   A separate database named `ea_db_baseline` as the source of original
    records.
-   A primary-key allowlist to map supported tables to their primary-key
    columns.

### 5.2 MySQL binary logging prerequisites

The existing EA technical notes specify the following MySQL settings:

  ------------------------------------------------------------------------------
  Setting                        Expected value          Why it is needed
  ------------------------------ ----------------------- -----------------------
  `log_bin`                      `ON`                    Enables binary logging

  `binlog_format`                `ROW`                   Records row changes
                                                         rather than only SQL
                                                         statements

  `binlog_row_image`             `FULL`                  Captures full
                                                         before/after row images

  `binlog_expire_logs_seconds`   `2592000`               Retains binary logs for
                                                         30 days
  ------------------------------------------------------------------------------

These are environment prerequisites documented for the implementation.
Confirm the actual server values in the target environment before
running EA restore.

Why ROW format matters: the parser needs row events to identify the
table operation and primary-key value. `binlog_row_image=FULL` makes the
full row image available in the decoded event; the current parser uses
the first column (`@1`) as the primary key for supported tables.

### 5.3 Start and end binary log positions

Method: `getEaBinlogPosition()`

Runs:

``` sql
SHOW MASTER STATUS;
```

It returns the current file and position joined with a colon.

Method: `getAvailableBinlogFiles()`

Runs:

``` sql
SHOW BINARY LOGS;
```

It returns the binary log filenames currently available on the server.

Method: `parseBinlogPosition()`

Validates the coordinate format and separates the file name from its
numeric position. Invalid coordinates are rejected.

### 5.4 Reading a binary log range

Method: `getEaModifiedTables(startPosition, endPosition)`

The method:

1.  Clears previously detected row changes for the current thread.
2.  Parses both coordinates.
3.  Checks that the end position follows the start position.
4.  Retrieves the list of available binary log files.
5.  Verifies that both requested files still exist.
6.  Verifies that the start file does not occur after the end file.
7.  Iterates through every binary log file in the requested interval.
8.  Uses the start coordinate for the first file and position `4` for
    intermediate files.
9.  Uses the requested end position as the stop position for the final
    file.
10. Decodes each file and parses its row events.
11. Stores parsed row changes in the ThreadLocal list and returns
    distinct modified table names.

This handles a scenario whose changes cross a binary log file rotation,
provided all required log files are still available.

### 5.5 `mysqlbinlog.exe` execution

The current uploaded Java file defines this executable path:

``` text
C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqlbinlog.exe
```

It invokes the command using `ProcessBuilder`, with arguments including:

``` text
--login-path=ea_restore
--read-from-remote-server
--host=<db.host>
--port=<db.port>
--start-position=<position>
--stop-position=<position>
--base64-output=DECODE-ROWS
-vv
<binlog-file>
```

`--stop-position` is omitted when no stop position is supplied.

The `ea_restore` login path is managed by MySQL's login-path
configuration. It avoids placing the database password directly in the
command arguments. Do not put credentials in this documentation or
commit them to source control.

The Java process:

-   Merges standard error into standard output.
-   Reads process output on a separate thread.
-   Waits up to 120 seconds.
-   Forcefully terminates the process on timeout or interruption.
-   Checks the process exit code.
-   Converts successful output from UTF-8.

**Environment check:** the executable path is hard-coded in the uploaded
class. If MySQL is installed in a different directory or version, this
path must be updated or externalized. The executable version should be
compatible with the server and binary log format.

### 5.6 Parsing row changes

The parser creates an `EaRowChange` containing:

  -----------------------------------------------------------------------
  Field                               Meaning
  ----------------------------------- -----------------------------------
  `tableName`                         Normalized EA table name

  `operation`                         `UPDATE`, `INSERT`, or `DELETE`

  `primaryKey`                        Primary-key value extracted from
                                      the decoded row event
  -----------------------------------------------------------------------

The parser recognizes row events for the `ea_db` schema. It reads the
primary key from:

-   `WHERE` for UPDATE and DELETE.
-   `SET` for INSERT.

It extracts the first decoded column (`@1`) as the primary key. This is
an important schema assumption: for every supported table, the primary
key must be the first column in the row image. If a table's primary key
is not first, the parser and mapping must be redesigned before adding
that table.

### 5.7 Supported EA table and primary-key mapping

The current uploaded implementation contains this mapping:

  EA table               Primary-key column
  ---------------------- --------------------
  `t_objectproperties`   `PropertyID`
  `t_connector`          `Connector_ID`
  `t_xref`               `XrefID`
  `t_connectortag`       `PropertyID`

The parser ignores tables that are not in this allowlist.
`eaSmartRestore()` also rejects an unsupported table if it reaches the
restore stage.

Do not add a table to this map until you have verified its primary-key
column and its first-column position in the row-based binlog
representation.

### 5.8 Baseline record lookup

The baseline database is:

``` text
ea_db_baseline
```

The baseline SQL asset identified in the existing EA notes is
`src/test/resources/my_ea_db.sql`; it is imported into the baseline
database before restore runs.

Method: `getEaBaselineRecord()`

It validates the table/primary-key mapping, then queries:

``` sql
SELECT *
FROM ea_db_baseline.<table>
WHERE <primary-key-column> = ?;
```

The primary-key value is supplied through a `PreparedStatement`. The
returned column names and values are stored in a `LinkedHashMap`,
preserving the result-set column order.

An empty map means the record does not exist in the baseline. That
distinction is used to identify newly inserted records.

### 5.9 How the three row operations are restored

The EA restore method first deduplicates detected changes using a key
made from the normalized table name and primary-key value. It then
checks whether the row exists in the baseline and whether it currently
exists in the live EA database.

  -----------------------------------------------------------------------
  Baseline row      Current live row  Interpretation    Restore action
  ----------------- ----------------- ----------------- -----------------
  Exists            Exists            Existing row was  Update live row
                                      changed           with baseline
                                      (typically        values
                                      UPDATE)           

  Missing           Exists            Row was newly     Delete the live
                                      inserted          row

  Exists            Missing           Existing row was  Reinsert the
                                      deleted           baseline row

  Missing           Missing           No live row       Skip
                                      remains and no    
                                      baseline row      
                                      exists            
  -----------------------------------------------------------------------

**UPDATE:** `restoreEaRecord()` builds an UPDATE statement from the
baseline record's columns, excluding the primary key from the SET
clause. It uses the primary key in the WHERE clause.

**INSERT cleanup:** `deleteEaInsertedRecord()` deletes the row from the
live EA table using its primary key.

**DELETE recovery:** `restoreDeletedEaRecord()` inserts all baseline
columns and values into the live EA table.

The class also contains older/specialized helpers such as
`restoreEaObjectProperty()`, `restoreDeletedEaObjectProperty()`, and
`deleteEaInsertedObjectProperty()`. The current `eaSmartRestore()`
orchestration shown in the uploaded file calls the generic record
methods (`restoreEaRecord`, `restoreDeletedEaRecord`, and
`deleteEaInsertedRecord`) rather than those specialized helpers.

### 5.10 Transaction handling

`eaSmartRestore()`:

1.  Opens a connection to the live EA database.
2.  Calls `setAutoCommit(false)`.
3.  Processes each unique changed row.
4.  Commits after all row restorations succeed.
5.  Rolls back if any restoration fails.
6.  Removes the ThreadLocal row-change list in `finally`.

This prevents the restore transaction from intentionally committing only
part of the set of row changes.

------------------------------------------------------------------------

## 6. Prolaborate vs EA -- key differences

  -----------------------------------------------------------------------------------------
  Area                    Prolaborate                               EA
  ----------------------- ----------------------------------------- -----------------------
  Change boundary         Database timestamp                        Binary log file +
                                                                    position

  Change detection        `information_schema.tables.UPDATE_TIME`   Decoded row-based
                                                                    binary log

  Detection granularity   Table                                     Row

  Restore source          Baseline SQL dump                         `ea_db_baseline`
                                                                    database

  Restore action          Delete and repopulate the table           Update, delete, or
                                                                    reinsert individual
                                                                    rows

  Primary-key mapping     Not needed by restore loop                Required and explicitly
                                                                    mapped

  Main coordinator        `prolaborateSmartRestore()`               `eaSmartRestore()`
  -----------------------------------------------------------------------------------------

Neither strategy should be described as a full database restore. Each
targets only the tables or rows detected by its own change-detection
mechanism.

------------------------------------------------------------------------

## 7. Configuration and environment checklist

The uploaded `MySqlDatabaseUtils` reads these properties:

  Property                        Used for
  ------------------------------- -----------------------------------------
  `db.host`                       MySQL host
  `db.port`                       MySQL port
  `db.username`                   JDBC username
  `db.password`                   JDBC password
  `db.prolaborate_database`       Prolaborate schema name
  `db.ea_database`                Live EA schema name
  `db.prolaborate_baseline.sql`   Prolaborate baseline SQL file path
  `validate.baseline`             Enables Prolaborate baseline validation
  `db.restore.enabled`            Enables/disables restore in the hook

The EA baseline schema is referenced directly in the uploaded
implementation as `ea_db_baseline`. The mysqlbinlog executable path and
login-path name (`ea_restore`) are also hard-coded in the class/command.

Before running:

-   Confirm both live schemas are reachable using the configured JDBC
    credentials.
-   Confirm the Prolaborate baseline SQL file exists at the configured
    path.
-   Confirm the `ea_db_baseline` database exists and contains the
    expected baseline tables/data.
-   Confirm the EA baseline reflects the same schema/version as the live
    EA database.
-   Confirm MySQL binary logging is enabled and configured for row
    events.
-   Confirm the required binary log files have not expired or been
    purged.
-   Confirm `mysqlbinlog.exe` exists at the configured path.
-   Confirm the `ea_restore` login path works from the same Windows
    account that runs the automation.
-   Keep credentials out of source control and logs.

Example diagnostic SQL:

``` sql
SHOW VARIABLES LIKE 'log_bin';
SHOW VARIABLES LIKE 'binlog_format';
SHOW VARIABLES LIKE 'binlog_row_image';
SHOW MASTER STATUS;
SHOW BINARY LOGS;
```

------------------------------------------------------------------------

## 8. Logging and troubleshooting

### Prolaborate restore

  --------------------------------------------------------------------------------------------
  Symptom/log                          Likely meaning          What to check
  ------------------------------------ ----------------------- -------------------------------
  `No tables modified.`                No table was returned   Confirm the scenario changed
                                       by the metadata query   data, schema name and timestamp

  `Baseline SQL file not found`        Configured baseline     Check
                                       path is invalid or      `db.prolaborate_baseline.sql`
                                       inaccessible            and file permissions

  `Table not found in baseline SQL`    A modified table has no Regenerate/review the dump; do
                                       CREATE TABLE entry in   not bypass validation blindly
                                       the parsed baseline     

  `Restoration FAILED for table`       Delete or one of the    Check the table, SQL syntax,
                                       baseline INSERT         constraints and database logs
                                       statements failed       

  `Tables without INSERT statements`   Baseline has a table    Decide whether an empty
                                       definition but no       baseline is intentional before
                                       INSERT data for it      relying on table replacement

  Connection attempts fail             JDBC connection could   Verify host, port, credentials,
                                       not be opened after     service status and network
                                       retries                 
  --------------------------------------------------------------------------------------------

### EA restore

  ------------------------------------------------------------------------------------------------------
  Symptom/log                                            Likely meaning          What to check
  ------------------------------------------------------ ----------------------- -----------------------
  `Unable to retrieve MySQL binary log position`         `SHOW MASTER STATUS`    Check binary logging
                                                         returned no row         and user permissions

  `Starting/Ending binary log file is not available`     Required log has been   Check retention and
                                                         purged or is not        binary log availability
                                                         present                 

  `End position must be greater than start position`     Invalid or reversed     Check hook capture
                                                         coordinate range        order and values

  `mysqlbinlog execution timed out`                      External process        Check server response,
                                                         exceeded 120 seconds    network, log size and
                                                                                 executable

  `mysqlbinlog execution failed`                         The external command    Read captured output;
                                                         returned a non-zero     verify login path,
                                                         exit code               permissions, host, port
                                                                                 and file

  `Unsupported EA table`                                 Table is not present in Verify schema/PK and
                                                         `EA_PRIMARY_KEYS`       add support
                                                                                 deliberately

  `Cannot restore EA record. Baseline record is empty`   A restore path expected Verify baseline import
                                                         a baseline row but      and primary-key mapping
                                                         lookup returned none    

  `Expected to delete one inserted EA record`            Delete affected-row     Check whether the row
                                                         count was not exactly   exists and whether
                                                         one                     another process changed
                                                                                 it

  Rollback occurs                                        At least one row        Find the first
                                                         restoration failed      exception; transaction
                                                                                 is rolled back
  ------------------------------------------------------------------------------------------------------

### Safe debugging sequence

1.  Identify the failing scenario and its start/end boundary values.
2.  Check whether restore was enabled.
3.  Identify whether the failure is in Prolaborate or EA restore.
4.  For Prolaborate, inspect the modified table list and baseline SQL
    coverage.
5.  For EA, inspect the start/end binlog coordinates and verify the
    files are still available.
6.  Run the equivalent `mysqlbinlog` command manually using the
    configured login path.
7.  Confirm the decoded event belongs to the `ea_db` schema and the
    expected table.
8.  Verify the extracted primary key against the live and baseline
    databases.
9.  Review the first restore exception before rerunning the scenario.

Do not manually delete or update production-like data just to make a
test pass. Use a controlled test database and preserve the original
failure evidence.

------------------------------------------------------------------------

## 9. Extending the implementation safely

### Adding a Prolaborate table to baseline coverage

1.  Confirm the table belongs to the configured Prolaborate schema.
2.  Ensure the baseline dump contains the table definition and required
    INSERT data.
3.  Regenerate the baseline from the intended clean state if necessary.
4.  Run with `validate.baseline=true`.
5.  Review tables without INSERT statements.
6.  Test a scenario that changes only that table.
7.  Confirm the restore log reports success and compare the table with
    the baseline.

Do not remove a table from the ignored list or bypass the baseline
validation without understanding why it was excluded.

### Adding EA table support

1.  Inspect the EA table definition and identify its real primary key.
2.  Confirm the primary key is the first column represented in the row
    image, because the current parser extracts `@1`.
3.  Add the table-to-primary-key mapping to `EA_PRIMARY_KEYS`.
4.  Confirm the baseline database contains that table and the correct
    original records.
5.  Confirm the parser recognizes the table in the `ea_db` schema.
6.  Test UPDATE, INSERT, and DELETE independently.
7.  Test repeated changes to the same record in one scenario.
8.  Verify rollback behavior by inducing a controlled failure in a
    disposable test environment.
9.  Update this document with the test evidence and current support
    status.

### Important edge cases to test

-   A record is updated more than once during one scenario.
-   A record is inserted and then updated.
-   A record is inserted and then deleted.
-   A baseline record is deleted.
-   Multiple rows are changed in one event.
-   A scenario's binlog interval crosses a log-file rotation.
-   The required log file expires before restore runs.
-   Two scenarios execute concurrently.
-   The baseline schema is out of sync with the live schema.

The current implementation deduplicates by table and primary key,
retaining the last parsed `EaRowChange` for that key. The restore
decision itself is based on whether the row exists in the baseline and
live database. Validate complex operation sequences with tests rather
than assuming every event ordering is automatically safe.

------------------------------------------------------------------------

## 10. Current implementation notes and limitations

These notes are based on the uploaded `MySqlDatabaseUtils.java` source
and the earlier EA technical document.

1.  **Prolaborate detection is metadata-based.** It relies on
    `information_schema.tables.UPDATE_TIME`; validate this behavior for
    the storage engine and MySQL version used by the team.
2.  **Prolaborate restore is table-wide.** A detected table is deleted
    and reloaded from baseline, so unrelated changes in that same table
    can be overwritten.
3.  **EA parsing assumes the first row-image column is the primary
    key.** This assumption must be validated for every mapped table.
4.  **EA table support is allowlisted.** Only the four tables in
    `EA_PRIMARY_KEYS` are accepted by the uploaded implementation.
5.  **The mysqlbinlog executable path is hard-coded.** Environments with
    a different installation path need a configuration/code update.
6.  **The MySQL login path is external configuration.** The `ea_restore`
    login path must be provisioned for the automation execution account.
7.  **Baseline correctness is essential.** A stale baseline can restore
    incorrect data even if change detection works correctly.
8.  **Concurrent external database activity can affect results.** The EA
    binlog interval includes changes written to the same server/schema
    during that interval; keep test data isolated where possible.
9.  **The current parser and deduplication strategy need regression
    tests for compound operations.** Especially test
    insert/update/delete combinations and multi-row events.
10. **Hook/interface source snapshots must be kept in sync.** The
    uploaded class has separate Prolaborate/EA methods, while the
    available older hook/interface snapshots expose generic
    timestamp-based methods. Confirm the current integration before
    treating old snippets as authoritative.

### Current EA operation behavior in the uploaded class

  --------------------------------------------------------------------------
  Operation         Baseline record   Live record       Action in
  detected                                              `eaSmartRestore()`
  ----------------- ----------------- ----------------- --------------------
  UPDATE            Exists            Exists            Restore baseline
                                                        values

  INSERT            Missing           Exists            Delete inserted row

  DELETE            Exists            Missing           Reinsert baseline
                                                        row

  Any parsed event  Missing           Missing           Skip
  --------------------------------------------------------------------------

The generic DELETE recovery path (`restoreDeletedEaRecord`) is present
and called by the uploaded orchestration. This updates the earlier EA
document, which described DELETE restoration as pending. The older
specialized helper `restoreDeletedEaObjectProperty()` is not the method
used by the current generic orchestration.

------------------------------------------------------------------------

## 11. Onboarding checklist for a new team member

A new engineer should be able to answer these questions before changing
restore code:

-   [ ] What problem does database restore solve?
-   [ ] What is the difference between Prolaborate table-level restore
    and EA row-level restore?
-   [ ] Where is the restore enabled/disabled?
-   [ ] Which database implementation does `db.type` select?
-   [ ] Where does the Prolaborate baseline SQL file come from?
-   [ ] What is the `ea_db_baseline` database used for?
-   [ ] What are MySQL binary logs and row events?
-   [ ] What does a binary log coordinate mean?
-   [ ] Why does the EA parser use a primary key?
-   [ ] Why must the EA baseline match the live database schema?
-   [ ] What do commit and rollback do in the restore methods?
-   [ ] How do you investigate missing or expired binary logs?

### Recommended learning order

1.  Read `Hooks.java` to understand when restore is triggered.
2.  Read `DatabaseService.java` and `DatabaseFactory.java` to understand
    the abstraction and provider selection.
3.  Read the Prolaborate methods in `MySqlDatabaseUtils.java`.
4.  Read the EA binlog capture and parsing methods.
5.  Read the baseline lookup and row restoration methods.
6.  Run one controlled UPDATE test, then INSERT and DELETE tests.
7.  Review the logs and verify the live database against the baseline.

------------------------------------------------------------------------

## 12. Quick method reference

### Prolaborate

  -----------------------------------------------------------------------
  Method                              Responsibility
  ----------------------------------- -----------------------------------
  `getCurrentDbTimestamp()`           Gets the Prolaborate database
                                      timestamp

  `getProlaborateModifiedTables()`    Finds changed base tables using
                                      `UPDATE_TIME`

  `prolaborateSmartRestore()`         Replaces changed tables with
                                      baseline rows

  `loadProlaborateTableInserts()`     Parses and groups baseline INSERT
                                      statements

  `validateProlaborateBaseline()`     Reports baseline table/INSERT
                                      coverage

  `removeComments()`                  Removes SQL comments safely around
                                      quoted text

  `splitSqlStatements()`              Splits SQL dump into statements

  `getConnectionWithRetry()`          Opens JDBC connection with retry
  -----------------------------------------------------------------------

### EA

  -----------------------------------------------------------------------
  Method                              Responsibility
  ----------------------------------- -----------------------------------
  `updateObjectProperty()`            Updates an EA object property for
                                      test setup

  `getEaBinlogPosition()`             Gets current binary log file and
                                      position

  `getAvailableBinlogFiles()`         Lists binary log files still
                                      available

  `getEaModifiedTables()`             Reads a binlog range and stores
                                      detected row changes

  `executeMysqlBinlog()`              Runs `mysqlbinlog.exe` and captures
                                      decoded output

  `parseBinlogPosition()`             Validates and splits a
                                      file/position coordinate

  `parseEaRowChanges()`               Extracts table, operation and
                                      primary key

  `getEaBaselineRecord()`             Reads an original row from
                                      `ea_db_baseline`

  `doesEaRecordExist()`               Checks whether the row exists in
                                      the live EA database

  `restoreEaRecord()`                 Updates an existing row from
                                      baseline values

  `restoreDeletedEaRecord()`          Reinserts a row deleted during the
                                      test

  `deleteEaInsertedRecord()`          Removes a row created during the
                                      test

  `eaSmartRestore()`                  Coordinates row-level EA
                                      restoration and transaction
                                      handling
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 13. Final summary

The framework uses two complementary MySQL restore strategies:

-   **Prolaborate:** detect modified tables using a scenario-start
    timestamp, then replace each eligible changed table with data from
    the Prolaborate baseline SQL dump.
-   **EA:** capture a binary log interval, decode row events, identify
    changed rows by primary key, and reconcile the live database with
    `ea_db_baseline`.

The most important operational rule is that restore accuracy depends on
a correct change boundary and a trustworthy baseline. The most important
development rule is to verify the current hook/interface integration and
the primary-key assumptions before extending the implementation.
