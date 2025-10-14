import 'package:flutter/material.dart';
import 'result_screen.dart';

class PersonalOpinionQuestionsScreenMotorcycle extends StatefulWidget {
  final String selectedBudget;
  final String selectedUsageType;
  final String selectedLicenceType;

  PersonalOpinionQuestionsScreenMotorcycle({
    Key? key,
    required this.selectedBudget,
    required this.selectedUsageType,
    required this.selectedLicenceType,
  }) : super(key: key);

  @override
  _PersonalOpinionQuestionsScreenMotorcycleState createState() =>
      _PersonalOpinionQuestionsScreenMotorcycleState();
}

class _PersonalOpinionQuestionsScreenMotorcycleState
    extends State<PersonalOpinionQuestionsScreenMotorcycle> {
  final TextEditingController _extraTextController = TextEditingController();

  @override
  void dispose() {
    _extraTextController.dispose();
    super.dispose();
  }

  void _getAIRecommendation() {
    String extraText = _extraTextController.text.trim();

    final prompt = """
    Bir motosiklet tavsiye uzmanı olarak, aşağıdaki kriterlere göre Türkiye pazarında satılan en uygun 3 motosikleti öner. 
    Önerilerini bir liste halinde, her motosikletin altına kısa bir açıklama ekleyerek yap.

    Kullanıcı Kriterleri:
    - Bütçe: ${widget.selectedBudget}
    - Kullanım Amacı: ${widget.selectedUsageType}
    - Ehliyet Tipi: ${widget.selectedLicenceType}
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
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Seçilen Bütçe: ${widget.selectedBudget}"),
            Text("Seçilen Kullanım Tipi: ${widget.selectedUsageType}"),
            Text("Seçilen Ehliyet Türü: ${widget.selectedLicenceType}"),
            SizedBox(height: 20),
            Text("Ekstra söylemek istediğiniz bir şey var mı?",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            TextField(
              controller: _extraTextController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Buraya yazabilirsiniz...",
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.all(10),
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _getAIRecommendation,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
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
