package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.jboss.aerogear.security.otp.Totp;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.MFAQRUtil;
import prolaborate.utils.MFAUtil;

import java.util.ArrayList;
import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class MFASteps extends BaseSteps {

    public static List<String> backupVarificationCode;

    public static String mfaOTP = null;

    @And("Get the manual entry key {string}")
    public void getTheManualEntryKey(String variableName) {
        sleep();
        String mfaSecretKey = getDriver().findElement(By.xpath("//span[contains(@class,'mfaKey copycode')]")).getText();
        MFAUtil.saveSecretToJson(variableName, mfaSecretKey);
    }

    @And("User enter the OTP verification code {string}")
    public void userEnterTheOTPVerificationCode(String variableName) {
        String MFASecret = MFAUtil.readSecretFromJson(variableName);
        System.out.println("MFA Entry Secret Key : " + MFASecret);
        Totp totp = new Totp(MFASecret); // 2FA secret key
        mfaOTP = totp.now(); //Generated 2FA code here
        getDriver().findElement(By.id("totp")).sendKeys(mfaOTP);
    }

    @And("User scan the QR Code {string}")
    public void userScanTheQRCode(String variableName) {
//       JavascriptExecutor js = (JavascriptExecutor) getDriver();
//        js.executeScript("document.body.style.zoom='125%'");
//        sleep(3000);
//        String qrCodeForMFA = getDriver().findElement(By.xpath("//div[@id='qrCode']//img[1]")).getAttribute("src");
//        System.out.println(qrCodeForMFA);
//
//        String base64String = qrCodeForMFA.split(",")[1].trim();
//        System.out.println("base64String - " + base64String);
//        //Decode Base64 type qr code
//        byte[] decoded = Base64.getDecoder().decode(base64String);
//        //Store the file as image
//        BufferedImage bufferedimage = ImageIO.read(new ByteArrayInputStream(decoded));
//
//        //image to binary convert process
//        LuminanceSource luminanceSource = new BufferedImageLuminanceSource(bufferedimage);
//        BinaryBitmap binaryBitmap = new BinaryBitmap(new HybridBinarizer(luminanceSource));
//
//        sleep(5000);
//        // get details of QR code
//        Result result = new MultiFormatReader().decode(binaryBitmap);
//        System.out.println(result.getText());
//        String qrCodeText = result.getText();
//
//        String secretKeyExtractFromQRcode = qrCodeText.substring(qrCodeText.indexOf("=") + 1, qrCodeText.indexOf("&"));
//        System.out.println("Secret Key: " + secretKeyExtractFromQRcode);
//
//        String mfaManualEntryKey = getDriver().findElement(By.xpath("//span[contains(@class,'mfaKey copycode')]")).getText();
//        String secretKeyFromManualEntry = StringUtils.deleteWhitespace(mfaManualEntryKey);
//
//        assertTrue(secretKeyExtractFromQRcode.equalsIgnoreCase(secretKeyFromManualEntry));
//        System.out.println("QR code is successfully scanned");
        String mfaSecret = MFAQRUtil.resolveMFASecret(getDriver());
        MFAUtil.saveSecretToJson(variableName, mfaSecret);

//        MFAUtil.saveSecretToJson(variableName, secretKeyExtractFromQRcode);
    }

    @And("User enter the OTP {string}")
    public void userEnterTheOTP(String otp) {
        waitForCommonLoader();
        if (otp.equals("MFA-OTP")) {
            getDriver().findElement(By.id("totp")).sendKeys(mfaOTP);
        } else {
            getDriver().findElement(By.id("totp")).sendKeys(otp);
        }

    }

    @And("Get the backup verification code")
    public void getTheBackupVerificationCode()  {
        sleep();
        backupVarificationCode = new ArrayList<>();
        List<WebElement> verificationCodes = getDriver().findElements(By.xpath("//ul[@id='copyCode']/li"));
        for (WebElement verificationCode : verificationCodes) {
            backupVarificationCode.add(verificationCode.getText());
        }
    }

    @And("Enter MFA Authentication Recovery Code {int}")
    public void EnterMFAAuthenticationRecoveryCode(int recoveryCode) {
        int i = recoveryCode - 1;
        String s = backupVarificationCode.get(i);//recovery code
        getDriver().findElement(By.id("totp")).sendKeys(s);
    }
}
