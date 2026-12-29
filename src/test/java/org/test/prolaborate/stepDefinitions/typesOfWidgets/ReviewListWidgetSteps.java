package org.test.prolaborate.stepDefinitions.typesOfWidgets;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class ReviewListWidgetSteps {

    public static List<String> reviewList = null;
    private Date firstDate;
    private Date secondDate;

    @And("Note the reviews list")
    public void note_the_reviews_list() {
        waitForCommonLoader();
        reviewList = new ArrayList<>();
        List<WebElement> reviewNames = getDriver().findElements(By.xpath("//app-review-management-single-card//div[contains(@class,'review-card-head')]/div"));
        for (WebElement review : reviewNames) {
            reviewList.add(review.getText());
        }
        System.out.println("Review list in reviews : " + reviewList);
    }

    @Then("Reviews list widget should shown all reviews")
    public void reviews_list_widget_should_shown_all_reviews() {
        waitForCommonLoader();
        List<Boolean> activeReviews = new ArrayList<>();
        for (String review : reviewList) {
            boolean reviewName = getDriver().findElement(By.xpath("//a[contains(text(),'" + review + "')]")).isDisplayed();
            activeReviews.add(reviewName);
        }
        System.out.println("Review list in reviews list widget : " + activeReviews);
        assertFalse(activeReviews.contains(false), "Reviews are not listed in the Reviews list widget");

    }

    @And("User click {string} button in the Actions widget")
    public void userClickButtonInTheActionsWidget(String pillName) {
        waitForAppReady();
        waitForCommonLoader();
        By pillLocator= By.xpath("//div[contains(@class,'widget-pills-row')]//button/span[normalize-space()='"+pillName+"']");
        WebElement pill = waitForClickable(pillLocator);
        pill.click();
    }

    @Then("Widgets should shown the reviews who is part of the review {string}")
    public void widgetsShouldShownTheReviewsWhoIsPartOfTheReview(String review) {
        waitForCommonLoader();
        boolean mustShownReview = getDriver().findElement(By.xpath("//a[text()='"+review+"']")).isDisplayed();
        boolean notShownReview = getDriver().findElements(By.xpath("//a[text()='Test']")).stream().noneMatch(WebElement::isDisplayed);
        assertTrue(mustShownReview,"Widget not show the review who is part of the review");
        assertTrue(notShownReview,"Widget show the review who is not part of the review");
    }

    @And("Note the reviews start and end date")
    public void noteTheReviewsStartAndEndDate() throws ParseException {
        waitForCommonLoader();

        SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy", Locale.ENGLISH);
        dateFormat.setLenient(false);

        firstDate = dateFormat.parse(
                getDriver().findElement(By.xpath("//span[contains(@class,'start-date')]"))
                        .getText().trim()
        );
        secondDate = dateFormat.parse(
                getDriver().findElement(By.xpath("//span[contains(@class,'end-date')]"))
                        .getText().trim()
        );
    }

    @Then("Review {string} should be shown proper number of days left in widget")
    public void reviewShouldBeShownProperNumberOfDaysLeftInWidget(String reviewName) {
        waitForCommonLoader();

        LocalDate startDate = firstDate.toInstant()
                .atZone(ZoneId.systemDefault())
                .toLocalDate();

        LocalDate endDate = secondDate.toInstant()
                .atZone(ZoneId.systemDefault())
                .toLocalDate();

        long expectedDays = ChronoUnit.DAYS.between(startDate, endDate) + 1;

        assertTrue(expectedDays > 0,
                "Review end date must not be before start date.");

        By daysLeftLocator = By.xpath(
                "//a[normalize-space()='"+reviewName+"']/ancestor::div[contains(concat(' ',normalize-space(@class),' '),' rs-review-row ')]//div[contains(@class,'rs-review-row-days-left')]"
        );

        String actualDays = getDriver()
                .findElement(daysLeftLocator)
                .getText()
                .trim();

        assertTrue(
                actualDays.matches(".*\\b" + expectedDays + "\\b.*"),
                "Incorrect number of days for review: " + reviewName
                        + ". Expected: " + expectedDays
                        + ", Actual: " + actualDays
        );
    }

    @Then("Open discussion count should be shown in review list widget for the review {string}")
    public void openDiscussionCountShouldBeShownInReviewListWidgetForTheReview(String reviewName) {
        waitForCommonLoader();
        String discussionCount = getDriver().findElement(By.xpath("//div[@data-test='rs-review-row'][.//a[normalize-space()='"+reviewName+"']]//app-discussion-count//span[contains(@class,'counter')]")).getText();
        assertEquals(discussionCount,"1","Open discussion count not shown correctly");
    }

    @Then("Review progress bar should show {string} for the review {string}")
    public void reviewProgressBarShouldShowForTheReview(String expectedProgress, String reviewName) {
        waitForCommonLoader();
        String actualProgress = getDriver().findElement(By.xpath(
                "//div[@data-test='rs-review-row'][.//a[normalize-space()='" + reviewName + "']]//ngb-progressbar"
        )).getAttribute("aria-valuenow");

        assertEquals(actualProgress, expectedProgress,
                "Review progress bar percentage is incorrect");
    }

    @And("User open review {string} in the Actions widget")
    public void userOpenReviewInTheActionsWidget(String reviewName) {
        waitForCommonLoader();
        getDriver().findElement(By.xpath("//div[@data-test='rs-review-row']//a[text()='"+reviewName+"']")).click();
    }

}
