import 'package:flutter/material.dart';
import 'licence_type_questions_screen_motocycle.dart';  // licence_type_questions_screen.dart dosyasını import ettik

class BudgetQuestionScreenMotocycle extends StatefulWidget {
  final String vehicleType;
  final String motorbikeType;

  BudgetQuestionScreenMotocycle({this.vehicleType = "", this.motorbikeType = ""});

  @override
  _BudgetQuestionScreenMotocycleState createState() => _BudgetQuestionScreenMotocycleState();
}

class _BudgetQuestionScreenMotocycleState extends State<BudgetQuestionScreenMotocycle> with SingleTickerProviderStateMixin {
  String selectedBudgetRange = '';
  double budgetMin = 0.0;
  double budgetMax = 0.0;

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
        title: Text('Bütçe Seçimi - Motosiklet'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Size uygun olan bütçeyi giriniz',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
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
                  SizedBox(height: 10),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildBudgetButton(
                      'Orta Yüksek (2.000.000 - 1.500.000)',
                      1500000.0,
                      2000000.0,
                    ),
                  ),
                  SizedBox(height: 10),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildBudgetButton(
                      'Orta (1.500.000 - 1.000.000)',
                      1000000.0,
                      1500000.0,
                    ),
                  ),
                  SizedBox(height: 10),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildBudgetButton(
                      'Orta Düşük (1.000.000 - 500.000)',
                      500000.0,
                      1000000.0,
                    ),
                  ),
                  SizedBox(height: 10),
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
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: selectedBudgetRange.isEmpty
                ? null
                : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LicenceTypeQuestionsScreenMotorcycle(
                    selectedBudget: selectedBudgetRange,
                    selectedUsageType: "Motorcycle",
                  ),
                ),
              );
            },
            child: Text('Devam Et'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 16), // sadece dikey padding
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

  Widget _buildBudgetButton(String label, double min, double max) {
    return AnimatedScale(
      scale: selectedBudgetRange == label ? 1.05 : 1.0,
      duration: Duration(milliseconds: 100),
      curve: Curves.easeInOut,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.0),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: selectedBudgetRange == label ? Colors.blue.shade100 : Colors.white,
              foregroundColor: selectedBudgetRange == label ? Colors.blue.shade800 : Colors.black,
              side: BorderSide(
                color: selectedBudgetRange == label ? Colors.blue : Colors.grey,
                width: 2,
              ),
              padding: EdgeInsets.symmetric(vertical: 18, horizontal: 30),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: selectedBudgetRange == label ? 5 : 2,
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
