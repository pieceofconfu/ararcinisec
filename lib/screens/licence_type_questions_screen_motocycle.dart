import 'package:flutter/material.dart';
import 'personel_opinion_questions_motocycle.dart'; // personal_opinion_questions_motocyle.dart dosyasını import et

class LicenceTypeQuestionsScreenMotorcycle extends StatefulWidget {
  final String selectedBudget;
  final String selectedUsageType; // Yeni parametreyi ekledik

  LicenceTypeQuestionsScreenMotorcycle({
    required this.selectedBudget,
    required this.selectedUsageType, // Yeni parametreyi ekledik
  });

  @override
  _LicenceTypeQuestionsScreenMotorcycleState createState() =>
      _LicenceTypeQuestionsScreenMotorcycleState();
}

class _LicenceTypeQuestionsScreenMotorcycleState
    extends State<LicenceTypeQuestionsScreenMotorcycle>
    with SingleTickerProviderStateMixin {
  String selectedLicenceType = ''; // Seçilen ehliyet türünü saklayacak değişken

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    )..forward();

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ehliyet Türü Seçimi'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Lütfen motosiklet ehliyet türünüzü seçin',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              Column(
                children: [
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildLicenceTypeButton(
                      'A1 (0-125CC)',
                    ),
                  ),
                  SizedBox(height: 10),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildLicenceTypeButton(
                      'A2 (0-600CC)',
                    ),
                  ),
                  SizedBox(height: 10),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildLicenceTypeButton(
                      'A (0-SonsuzCC)',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      // "Devam Et" butonu
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 42.0), // vertical padding değeri arttırıldı
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: selectedLicenceType.isEmpty
                ? null
                : () {
              // "Devam Et" butonuna tıklanınca yönlendirme yapılacak
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PersonalOpinionQuestionsScreenMotorcycle(
                    selectedBudget: widget.selectedBudget,  // Parametreyi geçiyoruz
                    selectedUsageType: widget.selectedUsageType, // Parametreyi geçiyoruz
                    selectedLicenceType: selectedLicenceType,
                  ),
                ),
              );
            },
            child: Text('Devam Et', style: TextStyle(fontSize: 19)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0), // sadece dikey padding
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 5,
            ),
          ),
        ),
      ),
    );
  }

  // Ehliyet türü butonlarını oluşturmak için kullanılan fonksiyon
  Widget _buildLicenceTypeButton(String label) {
    return AnimatedScale(
      scale: selectedLicenceType == label ? 1.05 : 1.0,
      duration: Duration(milliseconds: 100),
      curve: Curves.easeInOut,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.0),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: selectedLicenceType == label
                  ? Colors.blue.shade100
                  : Colors.white,
              foregroundColor: selectedLicenceType == label
                  ? Colors.blue.shade800
                  : Colors.black,
              side: BorderSide(
                color: selectedLicenceType == label
                    ? Colors.blue
                    : Colors.grey,
                width: 2,
              ),
              padding: EdgeInsets.symmetric(vertical: 18, horizontal: 30),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: selectedLicenceType == label ? 5 : 2,
            ),
            onPressed: () {
              setState(() {
                selectedLicenceType = label;
              });
            },
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
