import 'package:flutter/material.dart';
import 'fuel_type_questions_screen_car.dart';

class ShiftTypeScreen extends StatefulWidget {
  final String selectedBudget;

  ShiftTypeScreen({required this.selectedBudget});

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

  Widget buildShiftButton(String option) {
    final isSelected = selectedShift == option;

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
                selectedShift = option;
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
                  option,
                  style: TextStyle(
                    fontSize: 16,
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

  Widget buildContinueButton() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: AnimatedScale(
        scale: selectedShift != null ? 1.0 : 0.98,
        duration: Duration(milliseconds: 200),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: selectedShift == null
                ? null
                : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FuelTypeQuestionsScreenCar(
                    selectedBudget: widget.selectedBudget,
                    selectedShift: selectedShift!,
                  ),
                ),
              );
            },
            child: Text('Devam'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 15), // Horizontal padding azaltıldı
              minimumSize: Size(double.infinity, 50), // Buton boyutunu sabitledik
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Şanzıman Tipi Seçimi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              'Trafikte nasıl rahat edersiniz?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            ...shiftOptions.map(buildShiftButton).toList(),
            Spacer(),
            buildContinueButton(),
          ],
        ),
      ),
    );
  }
}
