import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:lottie/lottie.dart';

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
  late AnimationController _selectionController;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _selectionFadeAnimation;

  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(begin: Offset(0.0, -0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _selectionController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _selectionFadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _selectionController, curve: Curves.easeOut));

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
    _selectionController.dispose();
    super.dispose();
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
      if (_selectedIndex == 1) {
        _selectionController.forward(from: 0);
      }
    });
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
              Text("Merhaba 👋", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: "Aracınızı Seçmenin En Kolay Yolu...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 20),
              Text("Featured", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Container(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 160,
                      margin: EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: AssetImage("assets/car${index + 1}.jpg"),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: 10,
                            left: 10,
                            child: Text(
                              "Car ${index + 1}",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                shadows: [Shadow(blurRadius: 10, color: Colors.black)],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      )
          : _selectedIndex == 1
          ? SafeArea(
        child: FadeTransition(
          opacity: _selectionFadeAnimation,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 60),
                      SlideTransition(
                        position: _offsetAnimation,
                        child: FadeTransition(
                          opacity: _fadeAnimation,
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 15,
                                  spreadRadius: 5,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.info_outline, color: Colors.blue, size: 40),
                                SizedBox(height: 15),
                                Text(
                                  "Araştırdığınız aracı seçin ve size en uygun aracı bulmaya hemen başlayın",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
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
                                backgroundColor: selectedVehicleType == "car" ? Colors.blue.shade100 : Colors.white,
                                side: BorderSide(
                                  color: selectedVehicleType == "car" ? Colors.blue : Colors.grey,
                                  width: 2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                              ),
                              child: Text("🚗 Araba", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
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
                                backgroundColor: selectedVehicleType == "motorcycle" ? Colors.blue.shade100 : Colors.white,
                                side: BorderSide(
                                  color: selectedVehicleType == "motorcycle" ? Colors.blue : Colors.grey,
                                  width: 2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                              ),
                              child: Text("🏍️ Motosiklet", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: selectedVehicleType != null ? goToNextPage : null,
                    child: Text("Devam", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      )
          : _selectedIndex == 2
          ? Center(child: Text("Blog Sayfası"))
          : _selectedIndex == 3
          ? Center(child: Text("Profil Sayfası"))
          : SizedBox.shrink(),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white, // Navigation bar'ın arka plan rengini beyaz yaptık
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
              bottomLeft: Radius.circular(30),  // Alt sol köşe yuvarlatıldı
              bottomRight: Radius.circular(30), // Alt sağ köşe yuvarlatıldı
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Hafif bir gölge rengi
                offset: Offset(0, -4), // Yalnızca üstten gölgeleme yapıyoruz
                blurRadius: 10, // Gölgenin yumuşaklığı
                spreadRadius: 3, // Gölgenin yayılma miktarı
              ),
            ],
          ),
          child: GNav(
            gap: 0, // Sekmeler arasındaki mesafeyi sıfırladık
            backgroundColor: Colors.transparent,
            color: Colors.grey[600],
            activeColor: Colors.black,
            tabBackgroundColor: Colors.grey.shade200,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16), // Yüksekliği artırdık
            selectedIndex: _selectedIndex,
            onTabChange: _onItemTapped,
            tabs: [
              GButton(icon: Icons.home, text: 'Ana Sayfa'),
              GButton(icon: Icons.directions_car, text: 'Aracını Seç'),
              GButton(icon: Icons.article, text: 'Blog'),
              GButton(icon: Icons.person, text: 'Profil'),
            ],
          ),
        ),
      ),


    );
  }
}
