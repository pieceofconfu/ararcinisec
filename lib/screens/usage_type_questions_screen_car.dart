import 'package:flutter/material.dart';
import 'personel_opinion_questions_car.dart';

class UsageTypeQuestionsScreenCar extends StatefulWidget {
  final String selectedBudget;
  final String selectedShift;
  final List<String> selectedFuels;

  UsageTypeQuestionsScreenCar({
    required this.selectedBudget,
    required this.selectedShift,
    required this.selectedFuels,
  });

  @override
  _UsageTypeQuestionsScreenCarState createState() =>
      _UsageTypeQuestionsScreenCarState();
}

class _UsageTypeQuestionsScreenCarState extends State<UsageTypeQuestionsScreenCar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  String? _selectedUsageType;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward(); // Animasyonu başlat
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Butonları oluşturmak için fonksiyon
  Widget buildUsageButton(String title) {
    final isSelected = _selectedUsageType == title;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: AnimatedScale(
        scale: isSelected ? 1.05 : 1.0,
        duration: Duration(milliseconds: 150),
        curve: Curves.easeInOut,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                _selectedUsageType = title; // Seçilen butonu kaydet
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isSelected ? Colors.blue.shade100 : Colors.white,
              foregroundColor: isSelected ? Colors.blue.shade800 : Colors.black,
              side: BorderSide(
                color: isSelected ? Colors.blue : Colors.grey,
                width: 2,
              ),
              padding: EdgeInsets.symmetric(vertical: 18, horizontal: 30),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: isSelected ? 5 : 2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: isSelected ? Colors.blue : Colors.grey,
                ),
                SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Devam et butonunu oluşturma
  Widget buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: ElevatedButton(
        onPressed: _selectedUsageType == null
            ? null // Seçim yapılmamışsa butonu devre dışı bırak
            : () {
          // Burada yönlendirme işlemi yapıyoruz
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PersonelOpinionQuestionsScreenCar(
                selectedBudget: widget.selectedBudget,
                selectedShift: widget.selectedShift,
                selectedFuels: widget.selectedFuels,
                selectedUsageType: _selectedUsageType!, // Seçilen kullanım tipi
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _selectedUsageType == null
              ? Colors.grey
              : Colors.blue, // Buton rengi
          foregroundColor: Colors.white, // Buton yazı rengi
          padding: EdgeInsets.symmetric(horizontal: 50, vertical: 18), // Yatay padding küçültüldü
          minimumSize: Size(double.infinity, 50), // Minimum boyut belirlendi
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30), // Yuvarlak köşeler
          ),
          elevation: 5, // Gölgeleme efekti
        ),
        child: Text(
          'Devam Et', // Buton üzerindeki metin
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600), // Yazı tipi
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kullanım Tipi Soruları'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30),
            // Sağda ve solda butonlar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: buildUsageButton('Şehir İçi'),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: buildUsageButton('Uzun Yol'),
                ),
              ],
            ),
            Spacer(), // Butonu ekranın alt kısmına sabitlemek için Spacer ekliyoruz
            buildContinueButton(), // Aşağıya devam et butonu
          ],
        ),
      ),
    );
  }
}
