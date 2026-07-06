package prolaborate.utils;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import prolaborate.utils.ConfigReader;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;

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
}
