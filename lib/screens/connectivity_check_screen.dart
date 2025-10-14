import 'package:aracinisec/screens/login_screen.dart';
import 'package:aracinisec/services/connectivity_service.dart'; // <<< GEMINI_SERVICE YERİNE YENİ SERVİS
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ConnectivityCheckScreen extends StatefulWidget {
  const ConnectivityCheckScreen({super.key});

  @override
  State<ConnectivityCheckScreen> createState() => _ConnectivityCheckScreenState();
}

class _ConnectivityCheckScreenState extends State<ConnectivityCheckScreen> {
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _checkConnection();
  }

  Future<void> _checkConnection() async {
    if (!_isLoading) {
      setState(() {
        _isLoading = true;
        _hasError = false;
      });
    }

    try {
      // --- DEĞİŞİKLİK BURADA: Artık yeni ve basit servisi çağırıyoruz. ---
      await ConnectivityService().check();

      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      }
    } catch (e) {
      // Hatanın ne olduğunu görebilmek için konsola yazdıralım.
      print("Connectivity Check Error: ${e.toString()}");
      if (mounted) {
        setState(() {
          _isLoading = false;
          _hasError = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: _isLoading
            ? Lottie.asset('assets/animation_loading.json', width: 150)
            : Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.asset('assets/Internet_Connectivity.json', width: 270),
                    const SizedBox(height: 24),
                    const Text(
                      'İnternet bağlantınız sıkıntılı.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'İzinleri kontrol edin, kablosuz veya mobil veriyle bağlanın.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: _checkConnection,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Tekrar Dene'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                      ),
                    )
                  ],
                ),
              ),
      ),
    );
  }
}
