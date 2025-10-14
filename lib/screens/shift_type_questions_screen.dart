import 'package:aracinisec/widgets/global_button.dart';
import 'package:flutter/material.dart';
import 'fuel_type_questions_screen_car.dart';

class ShiftTypeScreen extends StatefulWidget {
  final String selectedBudget;
  final String selectedUsageType;

  ShiftTypeScreen({
    required this.selectedBudget,
    required this.selectedUsageType,
  });

  @override
  _ShiftTypeScreenState createState() => _ShiftTypeScreenState();
}

class _ShiftTypeScreenState extends State<ShiftTypeScreen>
    with SingleTickerProviderStateMixin {
  String? selectedShift;

  final List<String> shiftOptions = ['Otomatik', 'Manuel'];

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    )..forward();

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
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
        title: Text('Şanzıman Tipi Seçimi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Trafikte nasıl rahat edersiniz?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ...shiftOptions.map((option) {
              final isSelected = selectedShift == option;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  // --- ANİMASYON EKLENDİ ---
                  child: AnimatedScale(
                    scale: isSelected ? 1.0 : 0.95,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          selectedShift = option;
                        });
                      },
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
                            option,
                            style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
            Spacer(),
            GlobalButton(
              text: "Devam Et",
              onPressed: selectedShift == null
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FuelTypeQuestionsScreenCar(
                            selectedBudget: widget.selectedBudget,
                            selectedUsageType: widget.selectedUsageType,
                            selectedShift: selectedShift!,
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
