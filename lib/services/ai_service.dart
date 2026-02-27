import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AIService {
  static Future<Map<String, dynamic>> analyzeJob({
    required String jobDescription,
    required String resumeText,
  }) async {
    final apiKey = dotenv.env['GEMINI_API_KEY'];

    if (apiKey == null || apiKey.isEmpty) {
      throw Exception("API key not found. Check .env file.");
    }

    final url = Uri.parse(
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey",
    );

    final prompt =
        """
You are an AI resume analyzer.

Compare the RESUME and JOB DESCRIPTION.

Return ONLY valid JSON in this format:

{
  "required_skills": [],
  "resume_skills_found": [],
  "missing_skills": [],
  "match_percentage": 0,
  "difficulty_level": "Easy/Medium/Hard",
  "summary": ""
}

JOB DESCRIPTION:
$jobDescription

RESUME:
$resumeText
""";

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": prompt},
            ],
          },
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("API Error ${response.statusCode}: ${response.body}");
    }

    final data = jsonDecode(response.body);

    final rawText = data["candidates"][0]["content"]["parts"][0]["text"];

    // Clean possible markdown formatting
    final cleanedText = rawText
        .replaceAll("```json", "")
        .replaceAll("```", "")
        .trim();

    final jsonResult = jsonDecode(cleanedText);

    return jsonResult;
  }
}
