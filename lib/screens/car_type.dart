import 'package:aracinisec/widgets/global_button.dart';
import 'package:flutter/material.dart';
import 'budget_questions_screen_car.dart';

class ArabaTur extends StatefulWidget {
  @override
  _ArabaTurState createState() => _ArabaTurState();
}

class _ArabaTurState extends State<ArabaTur> with SingleTickerProviderStateMixin {
  String? selectedCarType;

  final List<Map<String, String>> carTypes = [
    {'label': '1 - Cabrio (Convertible) Kasa Tipi', 'value': 'Cabrio'},
    {'label': '2 - Crossover (CUV) Kasa Tipi', 'value': 'CUV'},
    {'label': '3 - Coupe Kasa Tipi', 'value': 'Coupe'},
    {'label': '4 - Panelvan Kasa Tipi', 'value': 'Panelvan'},
    {'label': '5 - Pick-up Kasa Tipi', 'value': 'Pick-up'},
    {'label': '6 - SUV Kasa Tipi', 'value': 'SUV'},
    {'label': '7 - Station Wagon Kasa Tipi', 'value': 'Station Wagon'},
    {'label': '8 - Hatchback Kasa Tipi', 'value': 'Hatchback'},
    {'label': '9 - Sedan Kasa Tipi', 'value': 'Sedan'},
    {'label': '10 - Minivan Kasa Tipi', 'value': 'Minivan'},
  ];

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
      appBar: AppBar(title: Text('Kasa Tipini Seçiniz')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: carTypes.length,
                separatorBuilder: (context, index) => SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final car = carTypes[index];
                  final isSelected = selectedCarType == car['value'];
                  return FadeTransition(
                    opacity: _fadeAnimation,
                    // --- YENİ ANİMASYON MANTIĞI ---
                    child: AnimatedScale(
                      // Seçili olan normal boyutta, diğerleri biraz küçük.
                      // Bu sayede büyüme efekti korunur ama taşma sorunu çözülür.
                      scale: isSelected ? 1.0 : 0.95,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: isSelected ? Colors.blue.shade100 : Colors.white,
                          foregroundColor: isSelected ? Colors.blue.shade800 : Colors.black,
                          side: BorderSide(
                            color: isSelected ? Colors.blue : Colors.grey.shade400,
                            width: isSelected ? 2.5 : 1.5,
                          ),
                          padding: EdgeInsets.symmetric(vertical: 18, horizontal: 24),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: isSelected ? 4 : 0,
                        ),
                        onPressed: () {
                          setState(() {
                            selectedCarType = car['value'];
                          });
                        },
                        child: Text(
                          car['label']!,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            GlobalButton(
              text: "Devam Et",
              onPressed: selectedCarType == null
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BudgetQuestionsScreenCar(
                            selectedUsageType: selectedCarType!,
                          ),
                        ),
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }
}
