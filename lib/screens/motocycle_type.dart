import 'package:aracinisec/screens/budget_questions_screen_motocycle.dart';
import 'package:aracinisec/widgets/global_button.dart';
import 'package:flutter/material.dart';

class MotosikletTur extends StatefulWidget {
  @override
  _MotosikletTurState createState() => _MotosikletTurState();
}

class _MotosikletTurState extends State<MotosikletTur> {
  String? selectedMotorcycleType;

  final List<Map<String, String>> motorcycleTypes = [
    {'label': '1 - Naked', 'value': 'Naked'},
    {'label': '2 - Touring', 'value': 'Touring'},
    {'label': '3 - Cruiser', 'value': 'Cruiser'},
    {'label': '4 - Enduro', 'value': 'Enduro'},
    {'label': '5 - Racing', 'value': 'Racing'},
    {'label': '6 - Super Sport', 'value': 'Super Sport'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Motosiklet Tipi Seçimi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hangi tür bir macera arıyorsunuz?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: motorcycleTypes.length,
                itemBuilder: (context, index) {
                  final type = motorcycleTypes[index];
                  final isSelected = selectedMotorcycleType == type['value'];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: AnimatedScale(
                      scale: isSelected ? 1.0 : 0.95,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            selectedMotorcycleType = type['value'];
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: isSelected ? Colors.blue.shade100 : Colors.white,
                          side: BorderSide(
                            color: isSelected ? Colors.blue : Colors.grey,
                            width: isSelected ? 2.5 : 1.5,
                          ),
                          padding: EdgeInsets.symmetric(vertical: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          elevation: isSelected ? 4 : 0,
                        ),
                        child: Text(
                          type['label']!,
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            GlobalButton(
              text: "Devam Et",
              onPressed: selectedMotorcycleType != null
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BudgetQuestionsScreenMotorcycle(
                            selectedUsageType: selectedMotorcycleType!,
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
