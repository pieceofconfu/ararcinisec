import 'package:aracinisec/screens/shift_type_questions_screen.dart';
import 'package:aracinisec/widgets/global_button.dart';
import 'package:flutter/material.dart';

class BudgetQuestionsScreenCar extends StatefulWidget {
  final String selectedUsageType;

  BudgetQuestionsScreenCar({required this.selectedUsageType});

  @override
  _BudgetQuestionsScreenCarState createState() =>
      _BudgetQuestionsScreenCarState();
}

class _BudgetQuestionsScreenCarState extends State<BudgetQuestionsScreenCar> {
  String? selectedBudget;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bütçe Seçimi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Size uygun olan bütçeyi giriniz',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView( 
                children: [
                  _buildBudgetButton('Yüksek (2.000.000 Veya Daha Fazla)'),
                  _buildBudgetButton('Orta Yüksek (2.000.000 - 1.500.000)'),
                  _buildBudgetButton('Orta (1.500.000 - 1.000.000)'),
                  _buildBudgetButton('Orta Düşük (1.000.000 - 500.000)'),
                  _buildBudgetButton('Düşük (500.000 Veya Daha Az)'),
                ],
              ),
            ),
            GlobalButton(
              text: "Devam Et",
              onPressed: selectedBudget != null
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ShiftTypeScreen(
                            selectedUsageType: widget.selectedUsageType,
                            selectedBudget: selectedBudget!,
                          ),
                        ),
                      );
                    }
                  : null, 
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetButton(String text) {
    bool isSelected = selectedBudget == text;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      // --- ANİMASYON EKLENDİ ---
      child: AnimatedScale(
        scale: isSelected ? 1.0 : 0.95,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: OutlinedButton(
          onPressed: () {
            setState(() {
              selectedBudget = text;
            });
          },
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 20),
            backgroundColor: isSelected ? Colors.blue.shade100 : Colors.white,
            side: BorderSide(
              color: isSelected ? Colors.blue : Colors.grey,
              width: isSelected ? 2.5 : 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: isSelected ? 4 : 0,
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }
}
