import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'home_and_selection_screen.dart'; // Yeni sayfa import edilmelidir

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final String correctEmail = "test@test.com";
  final String correctPassword = "123456";
  bool isLoading = false;
  bool isError = false;

  void _login() {
    setState(() {
      isLoading = true;
    });

    Future.delayed(Duration(seconds: 2), () {
      if (emailController.text == correctEmail &&
          passwordController.text == correctPassword) {
        Navigator.pushReplacement( // HomeScreen yerine HomeAndSelectionScreen
          context,
          MaterialPageRoute(builder: (context) => HomeAndSelectionScreen()),
        );
      } else {
        setState(() {
          isError = true;
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Hatalı e-posta veya şifre!")),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget currentButton;

    if (isLoading) {
      currentButton =
          Lottie.asset("assets/animation_loading.json", width: 150, height: 150);
    } else if (isError) {
      currentButton =
          Lottie.asset("assets/animation_error.json", width: 150, height: 150);
    } else {
      currentButton = SizedBox(
        width: 200,
        height: 60,
        child: ElevatedButton(
          onPressed: _login,
          child: Text(
            'Giriş Yap',
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    }

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16.0, 100.0, 16.0, 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset('assets/araciniseclogo_slogan_siyah.png'),
            Lottie.asset("assets/animation0.json", width: 300, height: 300),
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: 'e-Posta'),
              keyboardType: TextInputType.emailAddress,
              onChanged: (_) {
                if (isError) {
                  setState(() {
                    isError = false;
                  });
                }
              },
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: 'Şifre'),
              obscureText: true,
              onChanged: (_) {
                if (isError) {
                  setState(() {
                    isError = false;
                  });
                }
              },
            ),
            SizedBox(height: 20),
            currentButton,
            SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeAndSelectionScreen()),
                );
              },
              child: Text(
                "Giriş Yapmadan Devam Et",
                style: TextStyle(fontSize: 16, decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
