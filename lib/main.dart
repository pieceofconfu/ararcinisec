import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'screens/home_screen.dart'; // HomeScreen dosyasını import et

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kullanıcı Girişi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'MontserratAlternates',
        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: 20.0),
          bodyMedium: TextStyle(fontSize: 18.0),
          titleLarge: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
        ),
      ),
      home: LoginScreen(),
    );
  }
}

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
      if (emailController.text == correctEmail && passwordController.text == correctPassword) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()), // Yeni sayfaya yönlendir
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
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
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
            isLoading
                ? Lottie.asset("assets/animation_loading.json", width: 150, height: 150)
                : isError
                ? Lottie.asset("assets/animation_error.json", width: 200, height: 200)
                : ElevatedButton(
              onPressed: _login,
              child: Text('Giriş Yap'),
            ),
          ],
        ),
      ),
    );
  }
}
