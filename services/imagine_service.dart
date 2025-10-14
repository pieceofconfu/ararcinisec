import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ImagineService {
  final String _apiKey = dotenv.env['IMAGINE_ART_API_KEY'] ?? 'API_KEY_NOT_FOUND';
  final String _apiUrl = 'https://api.vyro.ai/v2/image/generations';

  Future<Uint8List?> generateImage(String prompt) async {
    if (_apiKey == 'API_KEY_NOT_FOUND') {
      print('Hata: Imagine Art API anahtarı .env dosyasında bulunamadı.');
      return null;
    }

    try {
      var request = http.MultipartRequest('POST', Uri.parse(_apiUrl));

      request.headers.addAll({
        'Authorization': 'Bearer $_apiKey',
      });

      // --- HATA BURADA DÜZELTİLDİ ---
      request.fields['prompt'] = prompt;
      request.fields['style'] = 'realistic'; // 'photorealistic' yerine 'realistic' olarak değiştirildi.
      request.fields['aspect_ratio'] = '16:9';

      final http.StreamedResponse streamedResponse = await request.send();

      if (streamedResponse.statusCode == 200) {
        return await streamedResponse.stream.toBytes();
      } else {
        final errorBody = await streamedResponse.stream.bytesToString();
        print('Imagine Art API Hatası: ${streamedResponse.statusCode} - $errorBody');
        return null;
      }
    } catch (e) {
      print('Imagine Art İstisnası: $e');
      return null;
    }
  }
}
