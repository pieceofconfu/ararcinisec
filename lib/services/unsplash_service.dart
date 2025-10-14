import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart'; // dotenv paketini import ediyoruz

class UnsplashService {
  // API Anahtarı artık güvenli .env dosyasından okunuyor.
  final String _accessKey = dotenv.env['UNSPLASH_API_KEY'] ?? 'API_KEY_NOT_FOUND';

  Future<String?> searchImage(String query) async {
    if (_accessKey == 'API_KEY_NOT_FOUND') {
      print('Hata: Unsplash API anahtarı .env dosyasında bulunamadı.');
      return null;
    }

    final url =
        'https://api.unsplash.com/search/photos?query=$query&client_id=$_accessKey&per_page=1';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['results'].isNotEmpty) {
          return data['results'][0]['urls']['regular'];
        }
      } else {
        print('Unsplash API Hatası: ${response.statusCode} - ${response.body}');
      }
      return null;
    } catch (e) {
      print('Unsplash İstisnası: $e');
      return null;
    }
  }
}
