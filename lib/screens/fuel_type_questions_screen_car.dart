import 'package:aracinisec/screens/personel_opinion_questions_car.dart';
import 'package:aracinisec/widgets/global_button.dart';
import 'package:flutter/material.dart';

class FuelTypeQuestionsScreenCar extends StatefulWidget {
  final String selectedBudget;
  final String selectedShift;
  final String selectedUsageType;

  FuelTypeQuestionsScreenCar({
    required this.selectedBudget,
    required this.selectedShift,
    required this.selectedUsageType,
  });

  @override
  _FuelTypeQuestionsScreenCarState createState() =>
      _FuelTypeQuestionsScreenCarState();
}

class _FuelTypeQuestionsScreenCarState
    extends State<FuelTypeQuestionsScreenCar> {
  List<String> selectedFuels = [];

  final List<String> fuelOptions = [
    'Benzin',
    'Dizel',
    'Hibrit',
    'Elektrik',
    'LPG',
  ];

  void _toggleFuelType(String fuel) {
    setState(() {
      if (selectedFuels.contains(fuel)) {
        selectedFuels.remove(fuel);
      } else {
        selectedFuels.add(fuel);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Yakıt Tipi Seçimi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hangi yakıt türlerini tercih edersiniz?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: fuelOptions.length,
                itemBuilder: (context, index) {
                  final fuel = fuelOptions[index];
                  final isSelected = selectedFuels.contains(fuel);
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    // --- ANİMASYON EKLENDİ ---
                    child: AnimatedScale(
                      scale: isSelected ? 1.0 : 0.95,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: OutlinedButton(
                        onPressed: () => _toggleFuelType(fuel),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: isSelected ? Colors.blue.shade100 : Colors.white,
                          side: BorderSide(color: isSelected ? Colors.blue : Colors.grey, width: 2),
                          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          elevation: isSelected ? 4 : 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              isSelected ? Icons.check_circle : Icons.circle_outlined,
                              color: isSelected ? Colors.blue.shade700 : Colors.grey,
                            ),
                            SizedBox(width: 12),
                            Text(
                              fuel,
                              style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            GlobalButton(
              text: "Devam Et",
              onPressed: selectedFuels.isNotEmpty
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PersonelOpinionQuestionsScreenCar(
                            selectedBudget: widget.selectedBudget,
                            selectedUsageType: widget.selectedUsageType,
                            selectedShift: widget.selectedShift,
                            selectedFuels: selectedFuels,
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
}
