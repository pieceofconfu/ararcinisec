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
    String extraText = _extraTextController.text.trim();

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
            Text("Seçilen Bütçe: ${widget.selectedBudget}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            Text("Seçilen Şanzıman: ${widget.selectedShift}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            Text("Seçilen Yakıtlar: ${widget.selectedFuels.join(", ")}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            Text("Seçilen Kullanım Tipi: ${widget.selectedUsageType}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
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

            // Devam Butonunun Araba Sayfasına Entegre Edilmesi
            SafeArea(
              child: InkWell(
                onTap: _onContinue,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue, Colors.lightBlueAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.4),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Devam',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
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
