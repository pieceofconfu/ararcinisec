import 'package:flutter/material.dart';
import 'usage_type_questions_screen_car.dart';

class FuelTypeQuestionsScreenCar extends StatefulWidget {
  final String selectedBudget;
  final String selectedShift;

  FuelTypeQuestionsScreenCar({
    required this.selectedBudget,
    required this.selectedShift,
  });

  @override
  _FuelTypeQuestionsScreenCarState createState() => _FuelTypeQuestionsScreenCarState();
}

class _FuelTypeQuestionsScreenCarState extends State<FuelTypeQuestionsScreenCar>
    with SingleTickerProviderStateMixin {
  final List<String> fuelOptions = ['LPG', 'Dizel', 'Benzin', 'Elektrik', 'Hibrit'];
  List<String> selectedFuels = [];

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

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildFuelButton(String option) {
    final isSelected = selectedFuels.contains(option);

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
                if (isSelected) {
                  selectedFuels.remove(option);
                } else {
                  selectedFuels.add(option);
                }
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
        scale: selectedFuels.isNotEmpty ? 1.0 : 0.98,
        duration: Duration(milliseconds: 200),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: selectedFuels.isEmpty
                ? null
                : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UsageTypeQuestionsScreenCar(
                    selectedBudget: widget.selectedBudget,
                    selectedShift: widget.selectedShift,
                    selectedFuels: selectedFuels,
                  ),
                ),
              );
            },
            child: Text('Devam'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 15), // Adjusted horizontal padding
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 5,
              minimumSize: Size(double.infinity, 50), // Ensures a minimum height for the button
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
        title: Text('Yakıt Tipi Seçimi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              'Yakıt tercihinizi seçin:',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            ...fuelOptions.map(buildFuelButton).toList(),
            Spacer(),
            buildContinueButton(),
          ],
        ),
      ),
    );
  }
}
