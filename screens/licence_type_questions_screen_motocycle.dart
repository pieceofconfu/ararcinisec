import 'package:aracinisec/screens/personel_opinion_questions_motocycle.dart';
import 'package:aracinisec/widgets/global_button.dart';
import 'package:flutter/material.dart';

class LicenceTypeQuestionsScreenMotorcycle extends StatefulWidget {
  final String selectedUsageType;
  final String selectedBudget;

  LicenceTypeQuestionsScreenMotorcycle(
      {required this.selectedUsageType, required this.selectedBudget});

  @override
  _LicenceTypeQuestionsScreenMotorcycleState createState() =>
      _LicenceTypeQuestionsScreenMotorcycleState();
}

class _LicenceTypeQuestionsScreenMotorcycleState
    extends State<LicenceTypeQuestionsScreenMotorcycle> {
  String? selectedLicenceType;

  final List<String> licenceOptions = ['A1(0-125CC)', 'A2(0-600CC)', 'A(LimitsizCC)'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ehliyet Tipi Seçimi')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hangi ehliyet tipine sahipsiniz?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: licenceOptions.length,
                itemBuilder: (context, index) {
                  final licence = licenceOptions[index];
                  final isSelected = selectedLicenceType == licence;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: AnimatedScale(
                      scale: isSelected ? 1.0 : 0.95,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            selectedLicenceType = licence;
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
                          licence,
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
              onPressed: selectedLicenceType != null
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PersonalOpinionQuestionsScreenMotorcycle(
                            selectedUsageType: widget.selectedUsageType,
                            selectedBudget: widget.selectedBudget,
                            selectedLicenceType: selectedLicenceType!,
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
