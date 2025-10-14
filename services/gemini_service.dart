import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  final String _apiKey = dotenv.env['GEMINI_API_KEY'] ?? 'API_KEY_NOT_FOUND';
  final String _model = 'gemini-2.5-flash';

  final String _systemInstruction = '''
    You are an expert vehicle selection specialist for the Turkish market.
    Your response MUST be a valid JSON array of objects, and ALL text values in the JSON MUST be in Turkish.
    The array MUST contain EXACTLY 3 objects.
    If you cannot find any suitable vehicles, return an empty JSON array: [].

    Each JSON object MUST have the following exact string keys:
    - "modelName": Full model name and year (e.g., "2023 Toyota Corolla 1.8 Hibrit").
    - "priceRange": Typical market price in Turkey (e.g., "1.250.000 TL - 1.500.000 TL").
    - "description": A maximum 3-sentence description of the vehicle.
    - "reason": Why this vehicle is a good choice for the user.
    - "imageQuery": A string formatted for an image search engine (e.g., "2023 Toyota Corolla 1.8 Hybrid, white, studio photo").

    DO NOT include any text, markdown, or explanations outside of the main JSON array. Your entire response must be parsable JSON.
  ''';

  Future<String> getResponse(String prompt) async {
    if (_apiKey == 'API_KEY_NOT_FOUND') {
      return '{"error": "API anahtarı .env dosyasında bulunamadı."}';
    }

    final String url =
        'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$_apiKey';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "system_instruction": {
            "parts": [
              {"text": _systemInstruction}
            ]
          },
          "contents": [
            {
              "parts": [
                {"text": prompt}
              ]
            }
          ],
          "generationConfig": {
            "temperature": 0.9, // <-- YARATICILIK AYARI
            "response_mime_type": "application/json",
          }
        }),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final text = body['candidates'][0]['content']['parts'][0]['text'];
        return text;
      } else {
        throw Exception('{"error": "API Hatası", "details": ${response.body}}');
      }
    } catch (e) {
      throw Exception('{"error": "Bağlantı Hatası", "details": "${e.toString()}"}');
    }
  }
}
