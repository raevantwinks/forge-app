import 'package:flutter/material.dart';
import 'package:gym_ray/welcome_page.dart'; // Ganti import-nya ke welcome_page

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToWelcome(); // Ubah nama fungsinya
  }

  // Fungsi untuk menunggu 3 detik lalu pindah ke Welcome Page
  _navigateToWelcome() async {
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const WelcomePage()), // Ganti tujuannya ke sini
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color grBackgroundColor = Color(0xFF002244); 

    return Scaffold(
      backgroundColor: grBackgroundColor, 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [
            Image.asset(
              'assets/images/logo_gr.png', 
              width: 180, 
              height: 180,
            ),
          ],
        ),
      ),
    );
  }
}