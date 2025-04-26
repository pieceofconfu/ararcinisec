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

  // Animasyon controller'ı
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Animasyon controller'ını başlatıyoruz
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    )..forward(); // Animasyonu başlatıyoruz

    // Fade animasyonu (görünürlük animasyonu)
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut, // Animasyon tipi
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // Belleği temizlemek için controller'ı dispose ediyoruz
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kasa Tipini Seçiniz')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: carTypes.length,
                separatorBuilder: (context, index) => SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final car = carTypes[index];
                  final isSelected = selectedCarType == car['value'];
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: FadeTransition(
                      opacity: _fadeAnimation, // Fade animasyonunu ekledik
                      child: AnimatedScale(
                        scale: isSelected ? 1.05 : 1.0, // %5 büyütme
                        duration: Duration(milliseconds: 150), // Animasyon süresi
                        curve: Curves.easeInOut, // Yumuşak geçiş
                        child: Container( // Buton dışına eklenmiş container
                          padding: EdgeInsets.symmetric(horizontal: 16.0), // Butonları biraz dışarı alacak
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
                      ),
                    ),
                  );
                },
              ),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: SizedBox(
                    width: double.infinity, // Ekran genişliğini tamamen kaplasın
                    child: ElevatedButton(
                      onPressed: selectedCarType == null
                          ? null
                          : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QuestionScreen(
                              vehicleType: 'Araba',
                              carType: selectedCarType!,
                            ),
                          ),
                        );
                      },
                      child: Text(
                        'Devam Et',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                        padding: EdgeInsets.symmetric(vertical: 15.0), // Yüksek dikey padding
                      ),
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
