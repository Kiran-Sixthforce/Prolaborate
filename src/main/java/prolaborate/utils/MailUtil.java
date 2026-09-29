package prolaborate.utils;

import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import org.json.JSONArray;
import org.json.JSONObject;

import java.io.IOException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class MailUtil {

    private static final String MAILPIT_API = "http://localhost:8025/api/v1";
    private static final OkHttpClient client = new OkHttpClient();

    /**
     * Finds the activation link in the most recent email
     */

    public static String getActivationLink() throws Exception {
        return getLatestMailLink(true);
    }

    public static String getInviteLink() throws Exception {
        return getLatestMailLink(false); // invite mail has plain URL
    }

    private static String getLatestMailLink(boolean isActivation) throws Exception {

        for (int i = 0; i < 10; i++) {
            Request request = new Request.Builder()
                    .url(MAILPIT_API + "/messages")
                    .get()
                    .build();

            try (Response response = client.newCall(request).execute()) {
                JSONObject json = new JSONObject(response.body().string());
                JSONArray messages = json.getJSONArray("messages");

                if (!messages.isEmpty()) {
                    // Get the ID of the most recent email
                    String latestId = messages.getJSONObject(0).getString("ID");
                    String link = fetchLinkFromMessage(latestId, isActivation);
                    if (link != null) return link;
                }
            }
            System.out.println("Email not found yet, retrying in 2 seconds...");
            Thread.sleep(2000);
        }
        return null;
    }

    private static String fetchLinkFromMessage(String id, boolean isActivation) throws IOException {
        Request request = new Request.Builder()
                .url(MAILPIT_API + "/message/" + id)
                .get()
                .build();

        try (Response response = client.newCall(request).execute()) {
            if (!response.isSuccessful()) return null;

            JSONObject messageJson = new JSONObject(response.body().string());

            String htmlBody = messageJson.optString("HTML", "");

//            Pattern p = Pattern.compile("https?://[^\\s\"<>]+Account/Activated/[^\\s\"<>]+");
            Pattern p = Pattern.compile("<a[^>]+href=[\"']([^\"'>]+)[\"']", Pattern.CASE_INSENSITIVE);
            Matcher m = p.matcher(htmlBody);

            while (m.find()) {
                String url = m.group(1).trim();

                if (isActivation && url.contains("Account/Activated")) {
                    return url;
                }

                //Invite link (first valid app link)
                if (!isActivation && !url.contains("w3.org")) {
                    return url;
                }
            }
        }
        return null;
    }

    // --- Recipient-scoped reads (added for the Survey notification testcases N059-N062, N065) ---
    // The link helpers above only ever look at the newest message. Asserting "participant X was
    // (not) mailed" and "the mail carried the custom invite message" needs per-recipient access,
    // so these use Mailpit's search endpoint instead.

    /** Number of messages currently addressed to the given recipient. */
    public static int getMailCountFor(String recipient) throws IOException {
        return searchMessages(recipient).length();
    }

    /**
     * Waits up to {@code timeoutSeconds} for at least one message addressed to the recipient.
     * Returns false when none arrives — used for the "no invitation email is sent" assertions,
     * where the wait doubles as the settle time before declaring the inbox empty.
     */
    public static boolean waitForMailFor(String recipient, int timeoutSeconds) throws Exception {

        long endTime = System.currentTimeMillis() + timeoutSeconds * 1000L;
        while (System.currentTimeMillis() < endTime) {
            if (getMailCountFor(recipient) > 0) {
                return true;
            }
            Thread.sleep(2000);
        }
        return false;
    }

    /** Subject of the newest message addressed to the recipient, or an empty string if none. */
    public static String getLatestMailSubjectFor(String recipient) throws IOException {
        JSONArray messages = searchMessages(recipient);
        if (messages.isEmpty()) {
            return "";
        }
        return messages.getJSONObject(0).optString("Subject", "");
    }

    /**
     * HTML + text body of the newest message addressed to the recipient, or an empty string if
     * none. Tags are stripped so callers can assert on the visible wording.
     */
    public static String getLatestMailBodyFor(String recipient) throws IOException {

        JSONArray messages = searchMessages(recipient);

        if (messages.isEmpty()) {
            return "";
        }

        String id = messages.getJSONObject(0).getString("ID");

        Request request = new Request.Builder()
                .url(MAILPIT_API + "/message/" + id)
                .get()
                .build();

        try (Response response = client.newCall(request).execute()) {

            if (!response.isSuccessful()) {
                return "";
            }

            JSONObject messageJson = new JSONObject(response.body().string());

            // Prefer plain-text body to avoid HTML/CSS duplication
            String body = messageJson.optString("Text", "");

            // Fallback to HTML only when Text is unavailable
            if (body.isEmpty()) {
                body = messageJson.optString("HTML", "");

                body = body.replaceAll("<[^>]+>", " ")
                        .replaceAll("&nbsp;", " ")
                        .replaceAll("&mdash;", "—")
                        .replaceAll("\\s+", " ")
                        .trim();
            }

            return body.replaceAll("\\s+", " ").trim();
        }
    }

    private static JSONArray searchMessages(String recipient) throws IOException {
        String query = java.net.URLEncoder.encode("to:" + recipient,
                java.nio.charset.StandardCharsets.UTF_8);

        Request request = new Request.Builder()
                .url(MAILPIT_API + "/search?query=" + query)
                .get()
                .build();

        try (Response response = client.newCall(request).execute()) {
            if (!response.isSuccessful()) {
                return new JSONArray();
            }
            JSONObject json = new JSONObject(response.body().string());
            return json.optJSONArray("messages") == null ? new JSONArray() : json.getJSONArray("messages");
        }
    }

    public static void deleteAllMails() throws IOException {

        // Refresh/read current Mailpit inbox
        Request getRequest = new Request.Builder()
                .url(MAILPIT_API + "/messages")
                .get()
                .build();

        try (Response getResponse = client.newCall(getRequest).execute()) {
            if (getResponse.isSuccessful()) {
                System.out.println("Mailpit inbox refreshed successfully.");
            } else {
                System.err.println(
                        "Failed to refresh Mailpit inbox. Status code: "
                                + getResponse.code()
                );
                return;
            }
        }

        Request request = new Request.Builder()
                .url(MAILPIT_API + "/messages")
                .delete()
                .build();

        try (Response response = client.newCall(request).execute()) {
            if (response.isSuccessful()) {
                System.out.println("Mailpit inbox cleared successfully.");
            } else {
                System.err.println("Failed to clear Mailpit inbox. Status code: " + response.code());
            }
        }
    }
}
