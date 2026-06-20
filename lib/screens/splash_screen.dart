import 'dart:async';
import 'package:flutter/material.dart';
import '../services/sharedpref_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SharedPrefService _pref = SharedPrefService();

  @override
  void initState() {
    super.initState();
    startSplash();
  }

  void startSplash() async {
    // ⏱ delay 3 detik (WAJIB SOAL)
    await Future.delayed(const Duration(seconds: 3));

    bool isLogin = await _pref.isLoggedIn();

    if (isLogin) {
      // sudah login → langsung home
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } else {
      // belum login → ke login
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔵 LOGO
            Image.asset('assets/logo.png', width: 120),

            const SizedBox(height: 20),

            // 📰 TITLE
            const Text(
              "SpaceNews Core",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // ⏳ LOADING
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
