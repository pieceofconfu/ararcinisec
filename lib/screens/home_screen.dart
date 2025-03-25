import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool showText = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        showText = true; // 2 saniye sonra animasyon bitince yazıyı göster
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ana Sayfa')),
      body: Center(
        child: showText
            ? Text(
          'Hoş geldiniz!',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        )
            : Lottie.asset("assets/animation_success.json", width: 200, height: 200),
      ),
    );
  }
}
