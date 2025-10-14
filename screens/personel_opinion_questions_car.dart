import 'package:flutter/material.dart';
import 'result_screen.dart'; // Yeni sonuç ekranını import ediyoruz

class PersonelOpinionQuestionsScreenCar extends StatefulWidget {
  final String selectedBudget;
  final String selectedShift;
  final List<String> selectedFuels;
  final String selectedUsageType;

  PersonelOpinionQuestionsScreenCar({
    Key? key, // Key parametresi eklendi
    required this.selectedBudget,
    required this.selectedShift,
    required this.selectedFuels,
    required this.selectedUsageType,
  }) : super(key: key);

  @override
  _PersonelOpinionQuestionsScreenCarState createState() =>
      _PersonelOpinionQuestionsScreenCarState();
}

class _PersonelOpinionQuestionsScreenCarState
    extends State<PersonelOpinionQuestionsScreenCar> {
  final TextEditingController _extraTextController = TextEditingController();

  @override
  void dispose() {
    _extraTextController.dispose();
    super.dispose();
  }

  void _getAIRecommendation() {
    String extraText = _extraTextController.text.trim();

    final prompt = """
    Bir araba tavsiye uzmanı olarak, aşağıdaki kriterlere göre Türkiye pazarında satılan en uygun 3 arabayı öner. 
    Önerilerini bir liste halinde, her arabanın altına kısa bir açıklama ekleyerek yap.

    Kullanıcı Kriterleri:
    - Bütçe: ${widget.selectedBudget}
    - Şanzıman Tipi: ${widget.selectedShift}
    - Yakıt Tipi/Tipleri: ${widget.selectedFuels.join(", ")}
    - Kullanım Amacı: ${widget.selectedUsageType}
    - Kullanıcının Ek Notları: ${extraText.isNotEmpty ? extraText : "Kullanıcı ek not belirtmedi."}
    """;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(prompt: prompt),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kişisel Görüşler"),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0), // Alt padding sıfırlandı
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Seçilen Bütçe: ${widget.selectedBudget}"),
            Text("Seçilen Şanzıman: ${widget.selectedShift}"),
            Text("Seçilen Yakıtlar: ${widget.selectedFuels.join(", ")}"),
            Text("Seçilen Kullanım Tipi: ${widget.selectedUsageType}"),
            SizedBox(height: 20),

            Text(
              "Ekstra söylemek istediğiniz bir şey var mı?",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            TextField(
              controller: _extraTextController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Buraya yazabilirsiniz...",
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.all(10),
              ),
            ),

            Spacer(), // Butonu en alta iter

            // --- YENİLENMİŞ BUTON YAPISI ---
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: SizedBox(
                width: double.infinity, // Butonun enine tüm alanı kaplamasını sağlar
                child: ElevatedButton(
                  onPressed: _getAIRecommendation,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16), // Yüksekliğini ayarlar
                    backgroundColor: Colors.blueAccent, // Renk güncellendi
                    foregroundColor: Colors.white, // Yazı rengi eklendi
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // Daha modern kenar yuvarlaklığı
                    ),
                    elevation: 5,
                  ),
                  child: Text(
                    'Tavsiye Al',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
