import 'package:flutter/material.dart';

class ExpandedImageAccordion extends StatefulWidget {
  final String imagePath;
  final Duration animationDuration;
  final Curve animationCurve;
  final double imageHeight; // Resmin final yüksekliği

  const ExpandedImageAccordion({
    Key? key,
    required this.imagePath,
    this.animationDuration = const Duration(milliseconds: 1000),
    this.animationCurve = Curves.easeOutCubic,
    this.imageHeight = 100, // Varsayılan boyut
  }) : super(key: key);

  @override
  _ExpandedImageAccordionState createState() => _ExpandedImageAccordionState();
}

class _ExpandedImageAccordionState extends State<ExpandedImageAccordion>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _heightFactorAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    // Yükseklik animasyonu: 0'dan 1'e doğru genişler
    _heightFactorAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.animationCurve,
      ),
    );

    // Şeffaflık animasyonu: Yavaşça görünür hale gelir
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(
          0.3, // Animasyonun %30'undan sonra başla
          1.0,
          curve: Curves.easeIn,
        ),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ClipRect(
          child: Align(
            alignment: Alignment.topCenter,
            heightFactor: _heightFactorAnimation.value, // Yüksekliği kontrol et
            child: Opacity(
              opacity: _opacityAnimation.value, // Şeffaflığı kontrol et
              child: Image.asset(
                widget.imagePath,
                height: widget.imageHeight,
                fit: BoxFit.contain,
              ),
            ),
          ),
        );
      },
    );
  }
}