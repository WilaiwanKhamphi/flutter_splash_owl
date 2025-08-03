import 'dart:async';
import 'package:flutter/material.dart';
import 'home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // ตั้ง AnimationController ใช้เวลา 1.2 วินาที
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    // กำหนด CurvedAnimation แบบ easeIn
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    // รอ 3 วินาที แล้วเปลี่ยนหน้า
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return; // ป้องกันหาก widget ถูกยกเลิกก่อนเวลา
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // ปล่อย controller เมื่อ widget ถูกลบ
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C003E),
      body: FadeTransition(
        opacity: _animation,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/logo_owl.png', width: 120),
              const SizedBox(height: 20),
              const Text(
                'Let the Owl Guide You',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
