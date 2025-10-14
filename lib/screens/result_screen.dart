import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/gemini_service.dart';
import '../services/imagine_service.dart';
import 'package:lottie/lottie.dart';
import 'home_and_selection_screen.dart';
import '../widgets/global_button.dart';

class RecommendationItem {
  final String description;
  final String? localImagePath;

  RecommendationItem(this.description, {this.localImagePath});
}

class ResultScreen extends StatefulWidget {
  final String? prompt;
  final String? rawResponse;

  const ResultScreen({this.prompt, this.rawResponse, super.key})
      : assert(prompt != null || rawResponse != null);

  @override
  _ResultScreenState createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final GeminiService _geminiService = GeminiService();
  final ImagineService _imagineService = ImagineService();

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
      if (widget.rawResponse != null) {
        await _loadFromCache(widget.rawResponse!);
      } else {
        final rawJsonResponse = await _geminiService.getResponse(widget.prompt!);
        await _fetchAndCacheResults(rawJsonResponse);
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _loadFromCache(String cachedJson) async {
    final List<dynamic> results = jsonDecode(cachedJson);
    final List<RecommendationItem> items = [];

    for (final item in results) {
      items.add(RecommendationItem(
        item['description'] as String,
        localImagePath: item['localImagePath'] as String?,
      ));
    }

    setState(() {
      _recommendations = items;
      _loading = false;
    });
  }

  // --- BU FONKSİYON GÜNCELLENDİ ---
  Future<void> _fetchAndCacheResults(String rawJsonResponse) async {
    final List<dynamic> results = jsonDecode(rawJsonResponse);
    final List<RecommendationItem> itemsOnScreen = [];
    final List<Map<String, String?>> itemsToCache = []; 

    if (results.isEmpty) {
      setState(() {
        _recommendations = [RecommendationItem("Üzgünüm dostum, bu kriterlere uygun bir araç bulamadım.")];
        _loading = false;
      });
      return;
    }

    // --- YENİLİK: HER ARAMA İÇİN BENZERSİZ BİR ZAMAN DAMGASI OLUŞTUR ---
    final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();

    int imageIndex = 0;
    for (final item in results) {
      final modelName = item['modelName'] as String? ?? 'İsimsiz Model';
      final priceRange = item['priceRange'] as String? ?? 'Fiyat Belirtilmemiş';
      final description = item['description'] as String? ?? 'Açıklama yok.';
      final reason = item['reason'] as String? ?? '';
      final imageQuery = item['imageQuery'] as String?;

      final String cardText = '**$modelName**\n\n'
          '**Optimum Piyasa Fiyatı:** $priceRange\n\n'
          '$description\n\n'
          '**Neden bu araç?** $reason';

      String? savedImagePath;
      if (imageQuery != null) {
        final imageData = await _imagineService.generateImage(imageQuery);
        if (imageData != null) {
          final directory = await getApplicationDocumentsDirectory();
          // --- YENİLİK: DOSYA ADINA ZAMAN DAMGASI EKLENDİ ---
          final filePath = '${directory.path}/rec_${timestamp}_$imageIndex.png';
          final imageFile = File(filePath);
          await imageFile.writeAsBytes(imageData);
          savedImagePath = filePath;
        }
      }
      
      itemsOnScreen.add(RecommendationItem(cardText, localImagePath: savedImagePath));
      
      itemsToCache.add({
        'modelName': modelName,
        'description': cardText,
        'localImagePath': savedImagePath,
      });
      imageIndex++;
    }
    
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_recommendation_summary', jsonEncode(itemsToCache));

    setState(() {
      _recommendations = itemsOnScreen;
      _loading = false;
    });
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
              padding: const EdgeInsets.all(16),
              itemCount: _recommendations.length,
              itemBuilder: (context, index) {
                return _buildRecommendationCard(_recommendations[index]);
              },
            ),
          ),
          GlobalButton(text: "Ana Sayfaya Dön", onPressed: _navigateToHome)
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(child: Padding(padding: const EdgeInsets.all(24.0), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Lottie.asset("assets/animation_error.json", width: 150), const SizedBox(height: 20), Text('Hata: $_errorMessage', textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.red))])));
  }

  Widget _buildRecommendationCard(RecommendationItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item.localImagePath != null)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.file(
                File(item.localImagePath!),
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(height: 100, color: Colors.grey[200], child: const Center(child: Text('Görsel Yüklenemedi', style: TextStyle(color: Colors.red)))),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SelectableText(item.description, style: const TextStyle(fontSize: 16, height: 1.5)),
          ),
        ],
      ),
    );
  }
}
