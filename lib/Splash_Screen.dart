import 'package:flutter/material.dart';
import 'dart:async';
// import 'package:firebase_auth/firebase_auth.dart'; // معطل

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = CurvedAnimation(parent: _animationController, curve: Curves.easeIn);
    _scaleAnimation = CurvedAnimation(parent: _animationController, curve: Curves.elasticOut);

    _animationController.forward();
    _startTimer();
  }

  void _startTimer() {
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _scaleAnimation,
              child: Image.asset(
                'assets/images/m.jpg',
                width: 140,
                height: 140,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: _fadeAnimation,
              child: RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                    fontFamily: 'Tajawal',
                  ),
                  children: [
                    TextSpan(text: 'M', style: TextStyle(color: Color(0xFF0D47A1))),
                    TextSpan(text: 'onitoring ', style: TextStyle(color: Color(0xFF1976D2))),
                    TextSpan(text: 'P', style: TextStyle(color: Color(0xFF29B6F6))),
                    TextSpan(text: 'latform', style: TextStyle(color: Color(0xFF64B5F6))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
