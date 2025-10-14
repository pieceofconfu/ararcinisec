import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/gemini_service.dart';
import '../services/unsplash_service.dart'; // Unsplash servisi
import 'package:lottie/lottie.dart';
import 'home_and_selection_screen.dart'; // Ana sayfaya dönüş için gerekli

// Veri Modeli: Her bir araç önerisini ve görsel URL'sini tutar.
class RecommendationItem {
  final String description;
  final String? imageUrl;

  RecommendationItem(this.description, {this.imageUrl});
}

class ResultScreen extends StatefulWidget {
  final String? prompt;
  final String? rawResponse;

  const ResultScreen({this.prompt, this.rawResponse, super.key})
  // İkisinden biri mutlaka dolu olmalı
      : assert(prompt != null || rawResponse != null);

  @override
  _ResultScreenState createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final GeminiService _geminiService = GeminiService();
  final UnsplashService _unsplashService = UnsplashService();

  List<RecommendationItem> _recommendations = [];
  bool _loading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      String rawResponse;

      // 1. KONTROL: Hazır cevap mı var, yoksa yeni istek mi yapılacak?
      if (widget.rawResponse != null) {
        // Geçmişten geliyorsa, hazır cevabı kullan.
        rawResponse = widget.rawResponse!;
      } else {
        // Yeni arama ise, API'ye istek gönder.
        rawResponse = await _geminiService.getResponse(widget.prompt!);
        await _saveResultToHistory(rawResponse);
      }

      // 2. Cevabı ekranda göstermek için işle (Ayrıştırma)
      final recommendations = await _parseAndFetchImages(rawResponse);

      setState(() {
        _recommendations = recommendations;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _loading = false;
      });
    }
  }

  // Geçmişe kaydetme metodu (Basitçe ilk aracı kaydeder)
  Future<void> _saveResultToHistory(String rawResponse) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_recommendation_summary', rawResponse);

    // Geçmişte gösterilmek üzere ilk aracın adını yakala
    final RegExp blockRegex = RegExp(r'###\s*1\.\s*(.*?)\n');
    final match = blockRegex.firstMatch(rawResponse);
    if (match != null) {
      final firstCarName = match.group(1)?.trim() ?? 'Tavsiye';
      await prefs.setString('featured_car_image_key', firstCarName);
    }
  }

  // 🛑 GÜVENİLİR AYRIŞTIRMA METODU (Eksik Kart sorununu çözer)
  Future<List<RecommendationItem>> _parseAndFetchImages(String rawResponse) async {
    final List<RecommendationItem> items = [];

    // RegEx'i kullanarak metni ### X. başlıklarından bölüyoruz.
    // Bu, metin formatı sapmalarına karşı daha dayanıklıdır.
    final List<String> blocks = rawResponse
        .split(RegExp(r'(?=###\s*\d\.)')) // ###X. Gördüğü yerden metni böler
        .where((s) => s.isNotEmpty)
        .toList();

    // Eğer ilk blokta sadece bir karşılama metni varsa (ve 3'ten fazla blok varsa), ilkini at.
    if (blocks.length > 3 && !blocks[0].trim().startsWith("###")) {
      blocks.removeAt(0);
    }

    final RegExp imageQueryRegex = RegExp(r'\[IMAGE_QUERY:\s*(.*?)\]');

    for (final String blockText in blocks) {
      // 'Üzgünüm dostum...' mesajını tek bir blok olarak ele al.
      if (blockText.contains("Üzgünüm dostum")) {
        items.add(RecommendationItem(blockText));
        continue;
      }

      final imageMatch = imageQueryRegex.firstMatch(blockText);
      final String? imageQuery = imageMatch?.group(1)?.trim();
      final String cleanText = blockText.replaceAll(imageQueryRegex, '').trim();

      String? imageUrl;
      if (imageQuery != null) {
        imageUrl = await _unsplashService.searchImage(imageQuery);
      }

      items.add(RecommendationItem(cleanText, imageUrl: imageUrl));
    }

    // Ayrıştırma tamamen başarısız olursa, Gemini'nin tüm yanıtını göster.
    if (items.isEmpty) {
      items.add(RecommendationItem(rawResponse));
    }

    return items;
  }

  void _navigateToHome() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => HomeAndSelectionScreen()),
          (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Uzman Tavsiyeleri"), backgroundColor: Colors.blueGrey),
      body: Column(
        children: [
          Expanded(
            child: _loading
                ? Center(child: Lottie.asset("assets/animation_loading.json", width: 150))
                : _errorMessage != null
                ? _buildErrorWidget()
                : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _recommendations.length,
              itemBuilder: (context, index) {
                final item = _recommendations[index];
                return _buildRecommendationCard(item);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _navigateToHome,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Ana Sayfaya Dön',
                  style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset("assets/animation_error.json", width: 150),
            SizedBox(height: 20),
            Text(
              'Hata: $_errorMessage',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationCard(RecommendationItem item) {
    // 'Üzgünüm dostum...' gibi kısa mesajları Card yerine direkt metin olarak göster
    if (item.imageUrl == null && item.description.length < 50 && item.description.contains("Üzgünüm")) {
      return Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Text(item.description, style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
      );
    }

    return Card(
      margin: EdgeInsets.only(bottom: 20),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item.imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                item.imageUrl!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                // Görsel yüklenemezse hata ekranı göster
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 100,
                  color: Colors.grey[200],
                  child: Center(child: Text('Görsel Yüklenemedi', style: TextStyle(color: Colors.red))),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SelectableText( // Metni kopyalanabilir hale getirdik
              item.description,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}