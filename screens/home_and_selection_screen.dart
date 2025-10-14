import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../widgets/global_button.dart';
import 'result_screen.dart'; 
import 'blog_screen.dart';
import 'car_type.dart';
import 'motocycle_type.dart';

class HomeAndSelectionScreen extends StatefulWidget {
  @override
  _HomeAndSelectionScreenState createState() => _HomeAndSelectionScreenState();
}

class _HomeAndSelectionScreenState extends State<HomeAndSelectionScreen> with TickerProviderStateMixin {
  bool showTopText = false;
  String? selectedVehicleType;

  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _fadeAnimation;

  int _selectedIndex = 0;
  String? _rawJsonResponse;

  @override
  void initState() {
    super.initState();
    _loadLastResult();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(begin: const Offset(0.0, -0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(const Duration(milliseconds: 600), () {
      if(mounted) {
        setState(() {
          showTopText = true;
        });
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadLastResult() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _rawJsonResponse = prefs.getString('last_recommendation_summary');
      });
    }
  }

  // --- ÖZET FONKSİYONU GÜNCELLENDİ ---
  String _generateSummaryFromJson(String? rawJson) {
    if (rawJson == null || rawJson.isEmpty) return 'Henüz bir arama yapmadınız.';
    
    try {
      final List<dynamic> results = jsonDecode(rawJson);
      if (results.isEmpty) return 'Son aramanızda uygun sonuç bulunamadı.';

      // Her bir nesnenin 'modelName' anahtarına sahip olup olmadığını kontrol et
      if (results.every((item) => item.containsKey('modelName'))) {
        final vehicleNames = results.map((item) => item['modelName'] as String? ?? '').toList();
        return vehicleNames.join(', ');
      } else {
        // Eğer 'modelName' yoksa (eski veri formatı), kullanıcı dostu bir mesaj göster
        return "Geçmiş sonuç detayı bulunamadı. Lütfen yeni bir arama yapın.";
      }
    } catch (e) {
      return "Geçmiş sonuç verisi bozuk. Yeni bir arama yapmanız gerekiyor.";
    }
  }
  
  void _showLastResult(){
    if (_rawJsonResponse != null) {
       Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(rawResponse: _rawJsonResponse!),
        ),
      ).then((_) => _loadLastResult());
    }
  }

  void goToNextPage() {
    // ... (Bu fonksiyon aynı kalıyor)
    if (selectedVehicleType == "car") {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ArabaTur()));
    } else if (selectedVehicleType == "motorcycle") {
      Navigator.push(context, MaterialPageRoute(builder: (context) => MotosikletTur()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lütfen bir araç türü seçin.")),
      );
    }
  }

  void _onItemTapped(int index) {
    // ... (Bu fonksiyon aynı kalıyor)
    setState(() {
      _selectedIndex = index;
    });
    if (index == 1) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    // ... (Build fonksiyonunun geri kalanı aynı kalıyor)
    return Scaffold(
      backgroundColor: Colors.white,
      body: _selectedIndex == 0
          ? SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Yolculuğa Bir Tavsiye ile Başla 💡",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.blue.shade800),
              ),
              Text(
                "Geçmişinize veya hayalinize göre araç seçin.",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black54),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  hintText: "Aracınızı Seçmenin En Kolay Yolu...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              const SizedBox(height: 20),
              const Text("Geçmiş Aramalarınız", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _rawJsonResponse != null
                  ? Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.lightGreen.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.lightGreen),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Son Öneriniz:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    Text(
                      _generateSummaryFromJson(_rawJsonResponse),
                      maxLines: 2, 
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 15),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _showLastResult, 
                      icon: const Icon(Icons.history, size: 18),
                      label: const Text("Sonucu Tekrar Görüntüle"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              )
                  : Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Henüz araç aramadınız!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    const Text("Size en uygun aracı bulmak için 'Aracını Seç' menüsüne gidin."),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () => _onItemTapped(1), 
                      icon: const Icon(Icons.directions_car),
                      label: const Text("Aracınızı Seçin"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      )
          : _selectedIndex == 1
          ? SafeArea(child: SingleChildScrollView(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Column(children: [const SizedBox(height: 20), SlideTransition(position: _offsetAnimation, child: FadeTransition(opacity: _fadeAnimation, child: Column(children: [const Text("Araştırdığınız aracı seçin ve size en uygun aracı bulmaya hemen başlayın", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black87), textAlign: TextAlign.center), const SizedBox(height: 40), Row(mainAxisAlignment: MainAxisAlignment.center, children: [AnimatedScale(scale: selectedVehicleType == "car" ? 1.1 : 1.0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut, child: OutlinedButton(onPressed: () => setState(() => selectedVehicleType = "car"), style: OutlinedButton.styleFrom(backgroundColor: selectedVehicleType == "car" ? Colors.blue.shade100 : Colors.white, side: BorderSide(color: selectedVehicleType == "car" ? Colors.blue : Colors.grey, width: 2), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)), padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14)), child: const Text("🚗 Araba", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)))), const SizedBox(width: 16), AnimatedScale(scale: selectedVehicleType == "motorcycle" ? 1.1 : 1.0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut, child: OutlinedButton(onPressed: () => setState(() => selectedVehicleType = "motorcycle"), style: OutlinedButton.styleFrom(backgroundColor: selectedVehicleType == "motorcycle" ? Colors.blue.shade100 : Colors.white, side: BorderSide(color: selectedVehicleType == "motorcycle" ? Colors.blue : Colors.grey, width: 2), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)), padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14)), child: const Text("🏍️ Motosiklet", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500))))])]))), const SizedBox(height: 100), GlobalButton(text: "Devam", onPressed: selectedVehicleType != null ? goToNextPage : null)]))))
          : _selectedIndex == 2
          ? BlogScreen()
          : _selectedIndex == 3
          ? const Center(child: Text("Profil Sayfası"))
          : const SizedBox.shrink(),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30.0),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            selectedItemColor: Colors.black,
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Ana Sayfa"),
              BottomNavigationBarItem(icon: Icon(Icons.directions_car), label: "Aracını Seç"),
              BottomNavigationBarItem(icon: Icon(Icons.article), label: "Blog"),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
            ],
          ),
        ),
      ),
    );
  }
}
