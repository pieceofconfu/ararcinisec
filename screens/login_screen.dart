import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'home_and_selection_screen.dart';
import 'expanded_image_accordion.dart'; // Logo animasyonu için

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

  // Logo (Akordiyon) animasyonu, ayrı bir widget'a (ExpandedImageAccordion) taşındığı için
  // Bu Controller sadece Hoş Geldiniz metninin fade animasyonu için kullanılır.
  late AnimationController _fadeAnimationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Hoş Geldiniz metni için Fade Animasyonu
    _fadeAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeAnimationController, curve: Curves.easeIn),
    );
    _fadeAnimationController.forward();
  }

  void _login() {
    setState(() {
      isLoading = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      // Test giriş bilgileri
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
          const SnackBar(content: Text("Hatalı e-posta veya şifre!")),
        );
      }
    });
  }

  @override
  void dispose() {
    _fadeAnimationController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF6D83F2);

    Widget currentButton;

    // Yükleme/Hata butonu mantığı
    if (isLoading) {
      currentButton =
          Lottie.asset("assets/animation_loading.json", width: 100, height: 100);
    } else if (isError) {
      currentButton =
          Lottie.asset("assets/animation_error.json", width: 100, height: 100);
    } else {
      currentButton = SizedBox(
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
            duration: const Duration(milliseconds: 100),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: _login,
              child: const Text(
                'Giriş Yap',
                style: TextStyle(
                  color: primaryBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          // Degrade Arkaplan
          gradient: LinearGradient(
            colors: [Color(0xFF6D83F2), Color(0xFF8EC5FC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50),

                // LOGO: Akordiyon Efekti Uygulanmış Widget
                ExpandedImageAccordion(
                  imagePath: 'assets/araciniseclogo_slogan_siyah.png',
                  imageHeight: 100, // <-- Hata veren parametre burası
                  animationDuration: const Duration(milliseconds: 1000),
                ),

                // HOŞ GELDİNİZ YAZISI (Fade Animasyonu)
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      const Text(
                        "Hoş Geldiniz",
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // E-POSTA ALANI
                      _buildTextField(
                        controller: emailController,
                        hintText: 'E-Posta',
                        icon: Icons.email,
                        keyboardType: TextInputType.emailAddress,
                        onChanged: (_) {
                          if (isError) {
                            setState(() => isError = false);
                          }
                        },
                      ),
                      const SizedBox(height: 20),

                      // ŞİFRE ALANI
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
                      const SizedBox(height: 30),

                      // GİRİŞ YAP BUTONU
                      currentButton,
                      const SizedBox(height: 20),

                      // GİRİŞ YAPMADAN DEVAM ET
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => HomeAndSelectionScreen()),
                          );
                        },
                        child: const Text(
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Tasarımlı Metin Giriş Alanı (Input Kutuları)
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
    ValueChanged<String>? onChanged,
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
        style: const TextStyle(color: Colors.white),
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: Colors.white70),
          suffixIcon: suffixIcon,
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.white70),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
      ),
    );
  }
}