import 'package:flutter/material.dart';
import 'dart:async';



class SplashScreen extends StatefulWidget {

  final void Function(BuildContext context)? onSplashComplete;

  const SplashScreen({super.key, this.onSplashComplete});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _moveLogo = false;
  bool _showText = false;
  bool _hideSplash = false;

  @override
  void initState() {
    super.initState();
    _startAnimationSequence();
  }

  void _startAnimationSequence() {
    // Step 1: geser logo setelah 500ms
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() => _moveLogo = true);

      // Step 2: tampilkan teks setelah 500ms berikutnya
      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;
        setState(() => _showText = true);
      });
    });

    // Step 3: navigasi setelah 3 detik
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() => _hideSplash = true);
      _navigate();
    });
  }

  void _navigate() {
    if (widget.onSplashComplete != null) {
      widget.onSplashComplete!(context);
    } else {
      // Fallback default: kembali ke route sebelumnya (atau ganti sesuai kebutuhan)
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _SplashContent(moveLogo: _moveLogo, showText: _showText, hide: _hideSplash));
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Konten animasi splash
// ─────────────────────────────────────────────────────────────────────────────

class _SplashContent extends StatelessWidget {
  final bool moveLogo;
  final bool showText;
  final bool hide;

  const _SplashContent({
    required this.moveLogo,
    required this.showText,
    required this.hide,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: hide ? 0.0 : 1.0,
      child: Stack(
        children: [
          // Latar belakang hijau penuh
          Positioned.fill(
            child: Container(color: const Color(0xFF5ABB4D)),
          ),

          // Logo + teks bergerak
          AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            left: moveLogo
                ? screenWidth * 0.3
                : screenWidth * 0.5 - 40,
            top: screenHeight * 0.25,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo
                Image.asset(
                  'assets/images/logo5.png',
                  width: 80,
                  height: 80,
                ),

                // Teks muncul dengan fade
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 500),
                  opacity: showText ? 1.0 : 0.0,
                  child: const Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Text(
                      'Guide ME',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Awan di bawah
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              width: double.infinity,
              height: screenHeight,
              child: CustomPaint(painter: const CloudPainter()),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CloudPainter — painter awan bertingkat di bawah layar
// ─────────────────────────────────────────────────────────────────────────────

class CloudPainter extends CustomPainter {
  const CloudPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    final path = Path();

    final double baseHeight = size.height * 0.8;
    final double stepWidth = size.width / 5;
    final double stepHeight = size.height * 0.1;

    path.moveTo(0, baseHeight);

    for (int i = 0; i < 5; i++) {
      final double startX = i * stepWidth;
      final double currentHeight = baseHeight - (i * stepHeight);

      path.quadraticBezierTo(
        startX + stepWidth / 2,
        currentHeight - stepHeight / 2,
        startX + stepWidth,
        currentHeight,
      );
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}