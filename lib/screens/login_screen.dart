import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'home_and_selection_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  bool isPasswordVisible = false;
  bool isError = false;
  bool isPressed = false;

  late AnimationController _fadeAnimationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Fade animasyonu için controller ve animation oluşturuluyor
    _fadeAnimationController = AnimationController(
      vsync: this, // TickerProviderStateMixin gereklidir
      duration: Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeAnimationController, curve: Curves.easeIn),
    );

    // Fade animasyonunu başlat
    _fadeAnimationController.forward();
  }

  void _login() {
    setState(() {
      isLoading = true;
    });

    Future.delayed(Duration(seconds: 2), () {
      if (emailController.text == "test@test.com" &&
          passwordController.text == "123456") {
        Navigator.pushReplacement(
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
  void dispose() {
    _fadeAnimationController.dispose(); // Kontrolcü serbest bırakılmalı
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6D83F2), Color(0xFF8EC5FC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Fade animasyonu eklenmiş logo
              FadeTransition(
                opacity: _fadeAnimation,
                child: Image.asset(
                  'assets/araciniseclogo_slogan_siyah.png',
                  height: 120,
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Hoş Geldiniz",
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),
              _buildTextField(
                controller: emailController,
                hintText: 'E-Posta',
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 20),
              _buildTextField(
                controller: passwordController,
                hintText: 'Şifre',
                icon: Icons.lock,
                obscureText: !isPasswordVisible,
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: Colors.white70,
                  ),
                  onPressed: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                ),
              ),
              SizedBox(height: 30),
              isLoading
                  ? Lottie.asset(
                "assets/animation_loading.json",
                width: 100,
                height: 100,
              )
                  : SizedBox(
                width: double.infinity,
                height: 55,
                child: GestureDetector(
                  onTapDown: (_) {
                    setState(() => isPressed = true);
                  },
                  onTapUp: (_) {
                    setState(() => isPressed = false);
                    _login();
                  },
                  onTapCancel: () {
                    setState(() => isPressed = false);
                  },
                  child: AnimatedScale(
                    scale: isPressed ? 0.95 : 1.0,
                    duration: Duration(milliseconds: 100),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: _login,
                      child: Text(
                        'Giriş Yap',
                        style: TextStyle(
                          color: Color(0xFF6D83F2),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeAndSelectionScreen()),
                  );
                },
                child: Text(
                  "Giriş Yapmadan Devam Et",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: Colors.white70),
          suffixIcon: suffixIcon,
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.white70),
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
      ),
    );
  }
}
