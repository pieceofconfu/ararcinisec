import 'package:aracinisec/screens/connectivity_check_screen.dart'; // YENİ KONTROL EKRANI
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Araçını Seç',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'MontserratAlternates',
      ),
      // UYGULAMANIN GİRİŞ NOKTASI DEĞİŞTİRİLDİ
      home: const ConnectivityCheckScreen(),
    );
  }
}
