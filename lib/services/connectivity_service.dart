import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Bu servis, sadece internet bağlantısını ve API anahtarının temel geçerliliğini
// test etmek için kullanılır. Karmaşık Gemini kurallarından bağımsızdır.
class ConnectivityService {
  final String _apiKey = dotenv.env['GEMINI_API_KEY'] ?? 'API_KEY_NOT_FOUND';

  // Gemini'nin en hafif ve en hızlı uç noktalarından biri: Model listeleme.
  final String _testUrl = 'https://generativelanguage.googleapis.com/v1beta/models';

  // Bu fonksiyon, başarılı olursa hiçbir şey yapmaz, başarısız olursa Exception fırlatır.
  Future<void> check() async {
    if (_apiKey == 'API_KEY_NOT_FOUND') {
      throw Exception('Gemini API anahtarı .env dosyasında bulunamadı.');
    }

    try {
      // Çok hafif bir GET isteği gönderiyoruz.
      final response = await http.get(
        Uri.parse('$_testUrl?key=$_apiKey'),
      );

      // Eğer cevap 200 (OK) değilse, bu bir API veya anahtar sorunudur.
      if (response.statusCode != 200) {
        throw Exception('API sunucusuyla iletişim kurulamadı. Status: ${response.statusCode}');
      }
      // Cevap 200 ise her şey yolunda demektir.
    } catch (e) {
      // İnternet yoksa veya başka bir ağ hatası olursa bu bloğa düşer.
      throw Exception('Ağ hatası: ${e.toString()}');
    }
  }
}
