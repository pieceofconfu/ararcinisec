import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
  String? _rawResponse;

  @override
  void initState() {
    super.initState();
    _loadLastResult();

    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(begin: Offset(0.0, -0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: 600), () {
      setState(() {
        showTopText = true;
      });
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadLastResult() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _rawResponse = prefs.getString('last_recommendation_summary');
    });
  }

  String _generateSummary(String rawText) {
    final RegExp blockRegex = RegExp(r'###\s*\d\.\s*(.*?)\n');
    final matches = blockRegex.allMatches(rawText);

    if (matches.isEmpty) {
      return rawText.split('.').first;
    }

    final vehicleNames = matches.map((m) => m.group(1)!.trim().replaceAll('**', '')).toList();
    return vehicleNames.join(', ');
  }
  
  // DÜZELTİLMİŞ FONKSİYON
  void _showLastResult(){
    if (_rawResponse != null) {
       Navigator.push(
        context,
        MaterialPageRoute(
          // ResultScreen'i, hafızadaki hazır cevapla çağırıyoruz.
          builder: (context) => ResultScreen(rawResponse: _rawResponse!),
        ),
      );
    }
  }

  void goToNextPage() {
    if (selectedVehicleType == "car") {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ArabaTur()));
    } else if (selectedVehicleType == "motorcycle") {
      Navigator.push(context, MaterialPageRoute(builder: (context) => MotosikletTur()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Lütfen bir araç türü seçin.")),
      );
    }
  }

  void _onItemTapped(int index) {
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
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.blue.shade800,
                ),
              ),
              Text(
                "Geçmişinize veya hayalinize göre araç seçin.",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black54,
                ),
              ),

              SizedBox(height: 16),

              TextField(
                decoration: InputDecoration(
                  hintText: "Aracınızı Seçmenin En Kolay Yolu...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),

              SizedBox(height: 20),

              Text("Geçmiş Aramalarınız", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),

              _rawResponse != null
                  ? Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.lightGreen.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.lightGreen),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Son Öneriniz:",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 8),
                    Text(
                      _generateSummary(_rawResponse!),
                      maxLines: 2, 
                      overflow: TextOverflow.ellipsis, 
                      style: TextStyle(fontSize: 15),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton.icon(
                      // DÜZELTİLMİŞ BUTON
                      onPressed: _showLastResult, 
                      icon: Icon(Icons.history, size: 18),
                      label: Text("Sonucu Tekrar Görüntüle"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              )
                  : Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Henüz araç aramadınız!",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 8),
                    Text("Size en uygun aracı bulmak için 'Aracını Seç' menüsüne gidin."),
                    SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        _onItemTapped(1); 
                      },
                      icon: Icon(Icons.directions_car),
                      label: Text("Aracınızı Seçin"),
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
          ? 
          SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(height: 20),
                SlideTransition(
                  position: _offsetAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        Text(
                          "Araştırdığınız aracı seçin ve size en uygun aracı bulmaya hemen başlayın",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AnimatedScale(
                              scale: selectedVehicleType == "car" ? 1.1 : 1.0,
                              duration: Duration(milliseconds: 250),
                              curve: Curves.easeOut,
                              child: OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    selectedVehicleType = "car";
                                  });
                                },
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: selectedVehicleType == "car"
                                      ? Colors.blue.shade100
                                      : Colors.white,
                                  side: BorderSide(
                                    color: selectedVehicleType == "car"
                                        ? Colors.blue
                                        : Colors.grey,
                                    width: 2,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding: EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                                ),
                                child: Text(
                                  "🚗 Araba",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            AnimatedScale(
                              scale: selectedVehicleType == "motorcycle" ? 1.1 : 1.0,
                              duration: Duration(milliseconds: 250),
                              curve: Curves.easeOut,
                              child: OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    selectedVehicleType = "motorcycle";
                                  });
                                },
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: selectedVehicleType == "motorcycle"
                                      ? Colors.blue.shade100
                                      : Colors.white,
                                  side: BorderSide(
                                    color: selectedVehicleType == "motorcycle"
                                        ? Colors.blue
                                        : Colors.grey,
                                    width: 2,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding: EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                                ),
                                child: Text(
                                  "🏍️ Motosiklet",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 100),
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _offsetAnimation,
                    child: Center(
                      child: ElevatedButton(
                        onPressed: selectedVehicleType != null ? goToNextPage : null,
                        child: Text("Devam"),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 150, vertical: 15),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      )
          : _selectedIndex == 2
          ? BlogScreen()
          : _selectedIndex == 3
          ? Center(child: Text("Profil Sayfası"))
          : SizedBox.shrink(),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30.0),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            selectedItemColor: Colors.black,
            unselectedItemColor: Colors.grey,
            items: [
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
