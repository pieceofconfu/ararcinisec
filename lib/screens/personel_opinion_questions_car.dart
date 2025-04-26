import 'package:flutter/material.dart';

class PersonelOpinionQuestionsScreenCar extends StatefulWidget {
  final String selectedBudget;
  final String selectedShift;
  final List<String> selectedFuels;
  final String selectedUsageType;

  PersonelOpinionQuestionsScreenCar({
    required this.selectedBudget,
    required this.selectedShift,
    required this.selectedFuels,
    required this.selectedUsageType,
  });

  @override
  _PersonelOpinionQuestionsScreenCarState createState() =>
      _PersonelOpinionQuestionsScreenCarState();
}

class _PersonelOpinionQuestionsScreenCarState
    extends State<PersonelOpinionQuestionsScreenCar> {
  TextEditingController _extraTextController = TextEditingController();

  @override
  void dispose() {
    _extraTextController.dispose();
    super.dispose();
  }

  void _onContinue() {
    String extraText = _extraTextController.text;

    if (extraText.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Uyarı"),
          content: Text(
              "Ekstra mesaj kısmını boş bıraktınız. Yine de devam etmek istiyor musunuz?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Hayır"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showContinueDialog(extraText);
              },
              child: Text("Evet"),
            ),
          ],
        ),
      );
    } else {
      _showContinueDialog(extraText);
    }
  }

  void _showContinueDialog(String extraText) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Devam Et"),
        content: Text(
            'Seçilen Bütçe: ${widget.selectedBudget}\n'
                'Seçilen Şanzıman Tipi: ${widget.selectedShift}\n'
                'Seçilen Yakıt/Yakıtlar: ${widget.selectedFuels.join(", ")}\n'
                'Seçilen Kullanım Tipi: ${widget.selectedUsageType}\n'
                'Ekstra Mesaj: $extraText'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Tamam"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Personel Görüş Soruları"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Seçilen Bütçe: ${widget.selectedBudget}"),
            Text("Seçilen Vardiya: ${widget.selectedShift}"),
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

            Spacer(),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: ElevatedButton(
                onPressed: _onContinue,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 15), // Küçük ekranlar için uygun padding
                  minimumSize: Size(double.infinity, 50), // Butonun minimum yüksekliğini ve genişliğini belirliyoruz
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  'Devam',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
