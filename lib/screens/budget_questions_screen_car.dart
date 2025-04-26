import 'package:flutter/material.dart';
import 'shift_type_questions_screen.dart';  // shift_type_questions_screen.dart dosyasını import etmelisiniz

class QuestionScreen extends StatefulWidget {
  final String vehicleType;
  final String carType;

  QuestionScreen({this.vehicleType = "", this.carType = ""});

  @override
  _QuestionScreenState createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> with SingleTickerProviderStateMixin {
  // Seçilen bütçeyi saklamak için bir değişken
  String selectedBudgetRange = '';
  double budgetMin = 0.0;
  double budgetMax = 0.0;

  // Animasyon controller'ları
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Animasyon controller'ını başlatıyoruz
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    )..forward(); // Animasyonu başlatıyoruz

    // Fade animasyonu (görünürlük animasyonu)
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut, // Animasyon tipi
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // Belleği temizlemek için controller'ı dispose ediyoruz
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bütçe Seçimi'),
      ),
      body: SingleChildScrollView(  // Ekranın kaymasını sağlıyoruz
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,  // Butonların genişliğini eşit yapar
            children: [
              // Başlık: Size uygun olan bütçeyi giriniz
              Text(
                'Size uygun olan bütçeyi giriniz',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),

              // Bütçe Seçenekleri Butonları
              Column(
                children: [
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildBudgetButton(
                      'Yüksek (3.000.000 - 2.000.000)',
                      2000000.0,
                      3000000.0,
                    ),
                  ),
                  SizedBox(height: 10), // Butonlar arasına boşluk ekledim
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildBudgetButton(
                      'Orta Yüksek (2.000.000 - 1.500.000)',
                      1500000.0,
                      2000000.0,
                    ),
                  ),
                  SizedBox(height: 10), // Butonlar arasına boşluk ekledim
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildBudgetButton(
                      'Orta (1.500.000 - 1.000.000)',
                      1000000.0,
                      1500000.0,
                    ),
                  ),
                  SizedBox(height: 10), // Butonlar arasına boşluk ekledim
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildBudgetButton(
                      'Orta Düşük (1.000.000 - 500.000)',
                      500000.0,
                      1000000.0,
                    ),
                  ),
                  SizedBox(height: 10), // Butonlar arasına boşluk ekledim
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildBudgetButton(
                      'Düşük (500.000 - 100.000)',
                      100000.0,
                      500000.0,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 80),  // Buton ile alttaki "Devam Et" butonu arasına biraz boşluk ekleyelim
            ],
          ),
        ),
      ),

      // "Devam Et" butonunu sabitliyoruz
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
            child: SizedBox(
              width: double.infinity, // Ekran genişliğini tamamen kaplasın
              child: ElevatedButton(
                onPressed: selectedBudgetRange.isEmpty
                    ? null
                    : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ShiftTypeScreen(
                        selectedBudget: selectedBudgetRange,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 18), // Sadece dikey padding veriyoruz
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  'Devam Et',
                  style: TextStyle(
                    fontSize: 19, // Yazı boyutu artırıldı, daha okunabilir
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
    );
  }

  // Bütçe butonlarını oluşturmak için kullanılan fonksiyon
  Widget _buildBudgetButton(String label, double min, double max) {
    return AnimatedScale(
      scale: selectedBudgetRange == label ? 1.05 : 1.0, // Seçilen buton %5 büyüyecek
      duration: Duration(milliseconds: 100), // Animasyon süresi
      curve: Curves.easeInOut, // Yumuşak geçiş
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.0), // Butonlar arasında yeterli mesafe bırakıldı
        child: SizedBox(
          width: double.infinity, // Butonun genişliği ekranla aynı olacak
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: selectedBudgetRange == label ? Colors.blue.shade100 : Colors.white,
              foregroundColor: selectedBudgetRange == label ? Colors.blue.shade800 : Colors.black,
              side: BorderSide(
                color: selectedBudgetRange == label ? Colors.blue : Colors.grey,
                width: 2,
              ),
              padding: EdgeInsets.symmetric(vertical: 18, horizontal: 30), // Genişlik ve yükseklik ayarlandı
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), // Daha yuvarlak
              ),
              elevation: selectedBudgetRange == label ? 5 : 2, // Seçili buton için gölge
            ),
            onPressed: () {
              setState(() {
                selectedBudgetRange = label;
                budgetMin = min;
                budgetMax = max;
              });
            },
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16, // Yazıyı sabit tutuyoruz
                fontWeight: FontWeight.w500, // Yazıyı kalınlaştırdım
              ),
            ),
          ),
        ),
      ),
    );
  }
}
