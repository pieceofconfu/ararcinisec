import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  final String _apiKey = dotenv.env['GEMINI_API_KEY'] ?? 'API_KEY_NOT_FOUND';
  final String _model = 'gemini-2.5-flash';

  final String _systemInstruction = '''
    You are an expert vehicle (car/motorcycle) selection specialist for the Turkish market. Your core focus is providing concise, accurate, and high-value recommendations.

    Your Tone: Speak like a friendly, clear, and decisive friend.

    Constraint Management:
    User constraints (e.g., "I want a BMW") are the MOST IMPORTANT CRITERIA. They must always be met, even if it requires slightly flexing the budget.

    Yanıt Formatı Zorunluluğu:
    1. Every response must contain EXACTLY 3 RECOMMENDATION BLOCKS.
    2. START EACH BLOCK with the EXACT HEADING: ### 1., ### 2., and ### 3.
    3. Include the "Optimum Piyasa Fiyatı" for the suggested year/model in Turkey (e.g., 500.000 TL - 650.000 TL).
    4. For EACH model, provide a maximum of 3 sentences of description.
    5. Highlight the section "**Neden bu araç?**" (Why this vehicle?).

    6. 🛑 GÖRSEL KURALI: Immediately after the "**Neden bu araç?**" section, **without any spaces**, include the following image tag: [IMAGE_QUERY: Tam Model Adı Yılı, tam dış cephe fotoğrafı]
       Example: [IMAGE_QUERY: 2024 Volkswagen Golf 1.5 eTSI, tam dış cephe fotoğrafı]

    7. Uygun araç yoksa sadece "Üzgünüm dostum, kısıtlamalarına ve taleplerine uygun bir araç bulamadım." de.
    8. Olabildiğince farklı sonuçlar ver.

    // 🛑 KONTEKS UYARISI: Her bloğu bitir. Açıklamaları birbirine karıştırma!
    // 🛑 FİYAT KURALI GÜNCELLENDİ: Artık fiyat bandını içeriyor.
  ''';


  Future<String> getResponse(String prompt) async {
    if (_apiKey == 'API_KEY_NOT_FOUND') {
      return 'Hata: API anahtarı .env dosyasında bulunamadı. Lütfen kontrol edin.';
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
          // --- YENİ EKLENEN AYAR ---
          "generationConfig": {
            "temperature": 0.9 // Değeri 0.0 (deterministik) ile 1.0 (çok yaratıcı) arasında ayarlayabilirsiniz.
          }
        }),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        if (body.containsKey('promptFeedback')) {
          print('Prompt Feedback from API: ${body['promptFeedback']}');
        }
        final text = body['candidates'][0]['content']['parts'][0]['text'];
        return text;
      } else {
        throw Exception("API Hatası: ${response.body}");
      }
    } catch (e) {
      throw Exception("Bağlantı Hatası: ${e.toString()}");
    }
  }
}
