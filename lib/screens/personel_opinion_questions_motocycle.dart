import 'package:flutter/material.dart';

class PersonalOpinionQuestionsScreenMotorcycle extends StatefulWidget {
  final String selectedBudget;
  final String selectedUsageType;
  final String selectedLicenceType;

  PersonalOpinionQuestionsScreenMotorcycle({
    required this.selectedBudget,
    required this.selectedUsageType,
    required this.selectedLicenceType,
  });

  @override
  _PersonalOpinionQuestionsScreenMotorcycleState createState() =>
      _PersonalOpinionQuestionsScreenMotorcycleState();
}

class _PersonalOpinionQuestionsScreenMotorcycleState
    extends State<PersonalOpinionQuestionsScreenMotorcycle> {
  TextEditingController _extraTextController = TextEditingController();

  @override
  void dispose() {
    _extraTextController.dispose();
    super.dispose();
  }

  void _onContinue() {
    String extraText = _extraTextController.text.trim();

    if (extraText.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Uyarı"),
          content: Text("Ekstra mesaj kısmını boş bıraktınız. Yine de devam etmek istiyor musunuz?"),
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
                'Seçilen Kullanım Tipi: ${widget.selectedUsageType}\n'
                'Seçilen Ehliyet Türü: ${widget.selectedLicenceType}\n'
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
    final screenWidth = MediaQuery.of(context).size.width; // Ekran genişliğini aldık

    return Scaffold(
      appBar: AppBar(
        title: Text("Kişisel Görüşler"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Seçilen Bütçe: ${widget.selectedBudget}"),
            Text("Seçilen Kullanım Tipi: ${widget.selectedUsageType}"),
            Text("Seçilen Ehliyet Türü: ${widget.selectedLicenceType}"),
            SizedBox(height: 20),

            Text("Ekstra söylemek istediğiniz bir şey var mı?", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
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

            SizedBox(
              width: double.infinity, // Ekranın tüm genişliğini kullan
              child: ElevatedButton(
                onPressed: _onContinue,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 18), // Dikey padding sabit
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30), // Yumuşak köşeler
                  ),
                  elevation: 5,
                  backgroundColor: Colors.blue,
                ),
                child: Text(
                  'Devam',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500, // Diğer butonlarla aynı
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
