import 'package:aracinisec/screens/licence_type_questions_screen_motocycle.dart';
import 'package:aracinisec/widgets/global_button.dart';
import 'package:flutter/material.dart';

class BudgetQuestionsScreenMotorcycle extends StatefulWidget {
  final String selectedUsageType;

  BudgetQuestionsScreenMotorcycle({required this.selectedUsageType});

  @override
  _BudgetQuestionsScreenMotorcycleState createState() =>
      _BudgetQuestionsScreenMotorcycleState();
}

class _BudgetQuestionsScreenMotorcycleState
    extends State<BudgetQuestionsScreenMotorcycle> {
  String? selectedBudget;

  final List<String> budgetOptions = [
    'Yüksek (500.000 TL ve Üzeri)',
    'Orta (500.000 TL - 250.000 TL)',
    'Düşük (250.000 TL ve Altı)'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bütçenizi Belirleyin')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Motosiklet için ayırdığınız bütçe nedir?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: budgetOptions.length,
                itemBuilder: (context, index) {
                  final budget = budgetOptions[index];
                  final isSelected = selectedBudget == budget;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: AnimatedScale(
                      scale: isSelected ? 1.0 : 0.95,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            selectedBudget = budget;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: isSelected ? Colors.blue.shade100 : Colors.white,
                          side: BorderSide(color: isSelected ? Colors.blue : Colors.grey, width: 2),
                          padding: EdgeInsets.symmetric(vertical: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          elevation: isSelected ? 4 : 0,
                        ),
                        child: Text(
                          budget,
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
              onPressed: selectedBudget != null
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LicenceTypeQuestionsScreenMotorcycle(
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
}
