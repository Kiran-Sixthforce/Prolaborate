package prolaborate.utils;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import org.apache.poi.ss.usermodel.*;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Stream;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class FileUtil {

    public static boolean isFileDownloaded(String fileName, int timeoutSeconds) {

        File downloadDir = new File(ConfigReader.get("downloadPath"));
        File downloadedFile = new File(downloadDir, fileName);

        long endTime = System.currentTimeMillis() + timeoutSeconds * 1000L;

        while (System.currentTimeMillis() < endTime) {

            File[] files = downloadDir.listFiles();

            boolean downloadInProgress = files != null &&
                    Arrays.stream(files)
                            .anyMatch(file -> file.getName().equals(fileName + ".crdownload"));

            if (downloadedFile.exists() && downloadedFile.isFile() && !downloadInProgress) {
                return true;
            }

            sleep();
        }

        return false;
    }

    /**
     * Deletes an existing downloaded file before starting a new download.
     * Prevents false-positive validation caused by previously downloaded files.
     */
    public static boolean deleteDownloadedFile(String fileName) {

        File file = new File(ConfigReader.get("downloadPath"), fileName);

        return !file.exists() || file.delete();
    }

    /**
     * Reads and prints the content of a PDF file.
     */
    public static void validatePdf(String fileName) throws IOException {

        File file = new File(ConfigReader.get("downloadPath"), fileName + ".pdf");

        if (!file.exists()) {
            throw new FileNotFoundException("PDF file not found: " + file.getAbsolutePath());
        }

        try (PDDocument document = PDDocument.load(file)) {

            if (document.getNumberOfPages() == 0) {
                throw new IllegalStateException("PDF contains no pages: " + fileName);
            }

            String pdfContent = new PDFTextStripper().getText(document);

            if (pdfContent.isBlank()) {
                throw new AssertionError("PDF contains no extractable text: " + fileName);
            }

            System.out.println(pdfContent);
        }
    }

    // --- XLSX validation (dependency-free: JDK zip + XML text scan) ---
    // .xlsx is a zip of XML parts. sharedStrings.xml holds all cell text; workbook.xml lists
    // sheet names. This validates content presence without adding an Excel library.

    /** All string values stored in the workbook's shared string table. */
    public static List<String> readXlsxStrings(String fileName) throws IOException {

        File file = new File(ConfigReader.get("downloadPath"), fileName);

        List<String> values = new ArrayList<>();

        try (FileInputStream fis = new FileInputStream(file);
             Workbook workbook = WorkbookFactory.create(fis)) {

            Sheet sheet = workbook.getSheetAt(0);

            for (Row row : sheet) {
                for (Cell cell : row) {

                    String value = new DataFormatter().formatCellValue(cell).trim();

                    if (!value.isEmpty()) {
                        values.add(value);
                    }
                }
            }
        }

        return values;
    }

    /** True when every expected column label is present in the workbook's cell text. */
    public static boolean xlsxContainsColumns(String fileName, java.util.List<String> columns) throws IOException {
        return readXlsxStrings(fileName).containsAll(columns);
    }

    /** Checks whether the workbook contains a worksheet with the given name. */
    public static boolean xlsxHasSheet(String fileName, String sheetName) throws IOException {
        File file = new File(ConfigReader.get("downloadPath"), fileName);
        try (java.util.zip.ZipFile zip = new java.util.zip.ZipFile(file)) {
            java.util.zip.ZipEntry entry = zip.getEntry("xl/workbook.xml");
            if (entry == null) {
                return false;
            }
            return readEntry(zip, entry).contains("name=\"" + sheetName + "\"");
        }
    }

    private static String readEntry(java.util.zip.ZipFile zip, java.util.zip.ZipEntry entry) throws IOException {
        try (InputStream is = zip.getInputStream(entry);
             java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream()) {
            byte[] buf = new byte[8192];
            int n;
            while ((n = is.read(buf)) != -1) {
                bos.write(buf, 0, n);
            }
            return new String(bos.toByteArray(), java.nio.charset.StandardCharsets.UTF_8);
        }
    }

    public static void chooseFile(By locator, String filePath) {

        File file = new File(filePath);

        if (!file.exists() || !file.isFile()) {
            throw new IllegalArgumentException("File does not exist: " + file.getAbsolutePath());
        }

        WebElement fileInput = getDriver().findElement(locator);

        fileInput.sendKeys(file.getAbsolutePath());
    }

    public static void clearDownloadedFiles() {

        Path downloadDir = Paths.get(ConfigReader.get("downloadPath"));

        if (!Files.exists(downloadDir)) {
            return;
        }

        try (Stream<Path> paths = Files.walk(downloadDir)) {

            paths.filter(path -> !path.equals(downloadDir))
                    .sorted(Comparator.reverseOrder())
                    .forEach(path -> {
                        try {
                            Files.deleteIfExists(path);
                        } catch (IOException e) {
                            System.err.println(
                                    "Unable to delete downloaded file: " + path
                            );
                        }
                    });

            System.out.println("Downloaded files cleared successfully.");

        } catch (IOException e) {
            System.err.println("Download cleanup failed: " + e.getMessage());
        }
    }
}
