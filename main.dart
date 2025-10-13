import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // artık buraya taşıdık

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Araçını Seç',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'MontserratAlternates',
      ),
      home: LoginScreen(),
    );
  }
}
