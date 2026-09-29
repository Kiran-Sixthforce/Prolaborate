package prolaborate.utils;

import com.google.zxing.*;
import com.google.zxing.client.j2se.BufferedImageLuminanceSource;
import com.google.zxing.common.HybridBinarizer;
import org.apache.commons.lang3.StringUtils;
import org.openqa.selenium.*;
import org.openqa.selenium.support.ui.WebDriverWait;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.net.URI;
import java.time.Duration;
import java.util.*;

import static prolaborate.core.driver.DriverManager.getDriver;

public class MFAQRUtil {

    private static final By QR_IMG = By.xpath("//div[@class='qrCode-img']//img");
    private static final By MANUAL_KEY = By.xpath("//span[contains(@class,'mfaKey copycode')]");

    /**
     * Main entry point always returns a usable MFA secret
     */

    public static String resolveMFASecretStrict(WebDriver driver) throws Exception {

        int attempts = 5;
        Exception lastException = null;

        for (int i = 1; i <= attempts; i++) {
            try {
                Optional<String> qrSecret = tryDecodeQR(driver);
                if (qrSecret.isPresent()) {
                    return qrSecret.get();
                }
            } catch (Exception e) {
                lastException = e;
                System.out.println("[MFA-QR] Decode attempt " + i + " failed, retrying...");
                Thread.sleep(10000);
            }
        }

        throw new AssertionError(
                "QR code could not be decoded after " + attempts + " attempts",
                lastException
        );
    }

    public static String resolveMFASecret(WebDriver driver) {

        String manualSecret = fetchManualSecret(driver);

        // Try ZXing QR decode
        try {
            Optional<String> qrSecret = tryDecodeQR(driver);
            if (qrSecret.isPresent()) {
                validateSecrets(qrSecret.get(), manualSecret);
                log("QR secret successfully validated via ZXing");
                return qrSecret.get();
            }
        } catch (Exception e) {
            log("ZXing QR decode failed: " + e.getMessage());
        }

        //  Fallback: Read QR data from data-uri
        try {
            String qrSecretFromDataUri = extractSecretFromDataUri(driver);
            validateSecrets(qrSecretFromDataUri, manualSecret);
            log("QR secret successfully validated via data-uri fallback");
            return qrSecretFromDataUri;
        } catch (Exception e) {
            log("data-uri extraction failed: " + e.getMessage());
        }

        //  Final fallback
        log("Using manual MFA secret (QR unavailable or blocked)");
        return manualSecret;
    }

    private static String extractSecretFromDataUri(WebDriver driver) {

        WebElement qrData = getDriver().findElement(By.id("qrCodeData"));
        String otpAuthUri = qrData.getAttribute("data-uri");
        if (otpAuthUri == null || otpAuthUri.isEmpty()) {
            throw new IllegalStateException("QR data-uri is missing");
        }
        return otpAuthUri.substring(otpAuthUri.indexOf("=") + 1, otpAuthUri.indexOf("&"));
    }


    /* ------------------------------------------------------- */

    private static Optional<String> tryDecodeQR(WebDriver driver) throws Exception {

        String base64 = waitAndExtractBase64(driver);
        if (base64 == null) return Optional.empty();

        BufferedImage image = ImageIO.read(
                new ByteArrayInputStream(Base64.getDecoder().decode(base64))
        );

        LuminanceSource source = new BufferedImageLuminanceSource(image);
        BinaryBitmap bitmap = new BinaryBitmap(new HybridBinarizer(source));

        Map<DecodeHintType, Object> hints = new EnumMap<>(DecodeHintType.class);
        hints.put(DecodeHintType.TRY_HARDER, Boolean.TRUE);
        hints.put(DecodeHintType.POSSIBLE_FORMATS, Collections.singletonList(BarcodeFormat.QR_CODE));

        Result result = new MultiFormatReader().decode(bitmap, hints);
        return Optional.of(extractSecretFromOtpAuth(result.getText()));
    }

    /* ------------------------------------------------------- */

    private static String waitAndExtractBase64(WebDriver driver) {

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(15));

        try {
            return wait.until(d -> {
                WebElement img = d.findElement(QR_IMG);
                String src = img.getAttribute("src");
                return (src != null && src.startsWith("data:image") && src.length() > 500)
                        ? src.split(",")[1]
                        : null;
            });
        } catch (TimeoutException e) {
            return extractFromCanvas(driver);
        }
    }

    /* ------------------------------------------------------- */

    private static String extractFromCanvas(WebDriver driver) {

        try {
            JavascriptExecutor js = (JavascriptExecutor) getDriver();
            return (String) js.executeScript(
                    "var c=document.querySelector('canvas');" +
                            "return c?c.toDataURL('image/png').split(',')[1]:null;"
            );
        } catch (Exception e) {
            return null;
        }
    }

    /* ------------------------------------------------------- */

    private static String extractSecretFromOtpAuth(String otpAuthUri) {

        URI uri = URI.create(otpAuthUri);
        String query = uri.getQuery();

        return Arrays.stream(query.split("&"))
                .map(p -> p.split("="))
                .filter(p -> p[0].equals("secret"))
                .map(p -> p[1])
                .findFirst()
                .orElseThrow(() ->
                        new IllegalStateException("Secret not found in OTP Auth URI")
                );
    }

    /* ------------------------------------------------------- */

    private static String fetchManualSecret(WebDriver driver) {

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(10));
        String key = wait.until(d -> d.findElement(MANUAL_KEY)).getText();
        return StringUtils.deleteWhitespace(key);
    }

    /* ------------------------------------------------------- */

    private static void validateSecrets(String qr, String manual) {
        if (!qr.equalsIgnoreCase(manual)) {
            throw new AssertionError("MFA secret mismatch between QR and manual key");
        }
    }

    /* ------------------------------------------------------- */

    private static void log(String msg) {
        System.out.println("[MFA-QR] " + msg);
    }
}
