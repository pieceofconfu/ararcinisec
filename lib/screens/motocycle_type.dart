import 'package:flutter/material.dart';
import 'budget_questions_screen_motocycle.dart';

class MotosikletTur extends StatefulWidget {
  @override
  _MotosikletTurState createState() => _MotosikletTurState();
}

class _MotosikletTurState extends State<MotosikletTur> with SingleTickerProviderStateMixin {
  String? selectedMotorbike;

  final List<Map<String, String>> motorbikeOptions = [
    {'label': '1 - Naked – Cadde Motosikleti', 'value': 'Naked'},
    {'label': '2 - Touring – Uzun Yol, Tur Motosikleti', 'value': 'Touring'},
    {'label': '3 - Cruiser – Amerikan Uzun Yol Motosikleti', 'value': 'Cruiser'},
    {'label': '4 - Enduro – Arazi ve Asfalt Motosikleti', 'value': 'Enduro'},
    {'label': '5 - Racing – Yarış Motosikleti', 'value': 'Racing'},
    {'label': '6 - Scooter – Küçük Tekerlekli Ulaşım Motosikleti', 'value': 'Scooter'},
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
      appBar: AppBar(title: Text('Araç Tipini Seçiniz')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: motorbikeOptions.length,
                separatorBuilder: (context, index) => SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final bike = motorbikeOptions[index];
                  final isSelected = selectedMotorbike == bike['value'];
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: AnimatedScale(
                        scale: isSelected ? 1.05 : 1.0,
                        duration: Duration(milliseconds: 150),
                        curve: Curves.easeInOut,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: ElevatedButton(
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
                            onPressed: () {
                              setState(() {
                                selectedMotorbike = bike['value'];
                              });
                            },
                            child: Text(
                              bike['label']!,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            ElevatedButton(
              onPressed: selectedMotorbike == null
                  ? null
                  : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BudgetQuestionScreenMotocycle(
                      vehicleType: 'Motosiklet',
                      motorbikeType: selectedMotorbike!,
                    ),
                  ),
                );
              },
              child: Text('Devam Et', style: TextStyle(fontSize: 19)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18.0),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
              ),
            ),
            SizedBox(height: 20), // İstersen alta biraz boşluk da bırakabilirsin

          ],
        ),
      ),
    );
  }
}
