

import 'dart:convert';

import 'package:ai_humanizer/core/services/network_services/end_points.dart';

import 'api_client_config.dart';

class GeminiService {
  final ApiClient _client =
  ApiClient(baseUrl: EndPoints.baseUrl);

  String get _endpoint =>
      "gemini-2.5-pro:generateContent?key=${EndPoints.apiKey}";

  ///  Core Generator (Private)
  Future<String> _generate(String prompt) async {
    final response = await _client.post(
      endpoint: _endpoint,
      body: {
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ]
      },
    );

    return response["candidates"][0]["content"]["parts"][0]["text"];
  }

  ///  Humanizer Method (Main Feature)
  Future<Map<String, dynamic>> humanizeText(String text) async {
    final prompt = """
Rewrite the following text in a natural, human-like tone.

Also analyze and return:
1. AI score (0 to 1, where lower = more human)
2. Improvement percentage (0 to 100)

Guidelines:
- Make it conversational and engaging
- Avoid robotic or AI-like patterns
- Keep original meaning same
- Improve readability

Return ONLY in JSON format:
{
  "text": "humanized text",
  "score": 0.0,
  "improvement": 0
}

Text:
$text
""";

    final response = await _generate(prompt);

    try {
      /// Clean response (important )
      final cleaned = response
          .replaceAll("```json", "")
          .replaceAll("```", "")
          .trim();

      return jsonDecode(cleaned);
    } catch (e) {
      throw Exception("Invalid AI response format");
    }
  }
}