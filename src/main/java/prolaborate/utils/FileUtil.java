package prolaborate.utils;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import org.apache.poi.ss.usermodel.*;
import prolaborate.utils.ConfigReader;

import java.io.*;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;

import static prolaborate.utils.WaitUtils.sleep;

public class FileUtil {

    public static boolean isFileDownloaded(String fileName, int timeoutSeconds) {
        String path = ConfigReader.get("downloadPath");
        File dir = new File(path);
        long endTime = System.currentTimeMillis() + timeoutSeconds * 1000;

        while (System.currentTimeMillis() < endTime) {

            File[] files = dir.listFiles();
            if (files != null) {
                for (File file : files) {

                    if (file.getName().equals(fileName)) {
                        return true;
                    }

                    if (file.getName().endsWith(".crdownload")) {
                        break;
                    }
                }
            }
            sleep();
        }
        return false;
    }

    /**
     * Removes a previously downloaded file so a re-export starts from a known state.
     * Required before timing a download (see {@link #millisUntilDownloaded(String, int)}) —
     * otherwise a stale file makes the measurement meaningless.
     */
    public static boolean deleteDownloadedFile(String fileName) {
        File file = new File(ConfigReader.get("downloadPath"), fileName);
        return !file.exists() || file.delete();
    }

    /**
     * Milliseconds elapsed until the named file appears in the download folder, or -1 if it did
     * not arrive within the timeout. Callers must delete any prior copy first.
     */
    public static long millisUntilDownloaded(String fileName, int timeoutSeconds) {
        long start = System.currentTimeMillis();
        if (isFileDownloaded(fileName, timeoutSeconds)) {
            return System.currentTimeMillis() - start;
        }
        return -1;
    }

    public static void validatePdf(String fileName) throws IOException {

        URL url = new URL("file:///D:/eclipse/Prolaborate_Git/Prolaborate31-08-2023/Prolaborate31-08-2023/TestData/" + fileName + ".pdf");
        InputStream openStream = url.openStream();
        sleep();
        BufferedInputStream bis = new BufferedInputStream(openStream);
        PDDocument doc = PDDocument.load(bis);
        sleep();
        String pdfContent = new PDFTextStripper().getText(doc);
        sleep();
        System.out.println(pdfContent);
        sleep();
        doc.close();
        sleep();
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

    /** True when the workbook declares a sheet with the given name. */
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
}
