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

    public static void deleteAllMails() throws IOException {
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
