

import 'package:ai_humanizer/core/services/network_services/end_points.dart';

import 'api_client_config.dart';

class GeminiService {
  final ApiClient _client =
  ApiClient(baseUrl: EndPoints.baseUrl);

  String get _endpoint =>
      "gemini-1.5-flash:generateContent?key=${EndPoints.apiKey}";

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
  Future<String> humanizeText(String text) async {
    final prompt = """
Rewrite the following text in a natural, human-like tone.

Guidelines:
- Make it conversational and engaging
- Avoid robotic or AI-like patterns
- Keep original meaning same
- Improve readability

Text:
$text
""";

    return await _generate(prompt);
  }
}