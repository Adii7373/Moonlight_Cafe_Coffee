package com.coding;

import java.io.*;
import java.net.*;
import org.json.*;

public class AIService {

    private static final String API_URL = "https://openrouter.ai/api/v1/chat/completions";
    private static final String API_KEY = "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"; 

    public static String askAI(String userMessage) throws IOException {
        URL url = new URL(API_URL);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();

        conn.setRequestMethod("POST");
        conn.setRequestProperty("Authorization", "Bearer " + API_KEY);
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setDoOutput(true);

        // You can dynamically add your coffee data here
        String jsonInput = new JSONObject()
                .put("model", "gpt-4o-mini")
                .put("messages", new JSONArray()
                        .put(new JSONObject()
                                .put("role", "system")
                                .put("content", "You are a barista AI for Moonlight Café. Menu: Espresso ₹150, Latte ₹200, Cappuccino ₹300, Mocha ₹400."))
                        .put(new JSONObject()
                                .put("role", "user")
                                .put("content", userMessage)))
                .toString();

        try (OutputStream os = conn.getOutputStream()) {
            byte[] input = jsonInput.getBytes("utf-8");
            os.write(input, 0, input.length);
        }

        BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "utf-8"));
        StringBuilder response = new StringBuilder();
        String responseLine;

        while ((responseLine = br.readLine()) != null) {
            response.append(responseLine.trim());
        }

        JSONObject jsonResponse = new JSONObject(response.toString());
        return jsonResponse
                .getJSONArray("choices")
                .getJSONObject(0)
                .getJSONObject("message")
                .getString("content");
    }
}
