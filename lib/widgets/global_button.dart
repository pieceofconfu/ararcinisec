import 'package:flutter/material.dart';

// Uygulama genelinde kullanılacak, esnek ve standart buton widget'ı.
class GlobalButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const GlobalButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Butonun altında ve üstünde standart bir boşluk bırakır.
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: SizedBox(
        // Butonun enine tüm alanı kaplamasını sağlar.
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed, // Dışarıdan gelen fonksiyonu kullanır.
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16), // Butonun yüksekliğini belirler.
            backgroundColor: Colors.blueAccent, // Standart renk.
            foregroundColor: Colors.white, // Standart yazı rengi.
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12), // Standart kenar yuvarlaklığı.
            ),
            elevation: 5,
          ),
          child: Text(
            text, // Dışarıdan gelen metni kullanır.
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
