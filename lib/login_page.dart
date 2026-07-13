import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';

import 'package:gym_ray/register_page.dart';
import 'package:gym_ray/forgot_password_page.dart';
import 'package:gym_ray/main_navigation.dart'; // 🔥 UDAH BENAR NGAMBIL DARI SINI

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordHidden = true;
  bool _isLoading = false;
  final Color primaryBlue = const Color(0xFF102C54);

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // NOTIFIKASI ATAS PREMIUM
  void _showTopNotif(String msg, Color color) {
    OverlayState? overlayState = Overlay.of(context);
    late OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 50, left: 20, right: 20,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder(
            tween: Tween<double>(begin: -100, end: 0),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutBack,
            builder: (context, double val, child) => Transform.translate(offset: Offset(0, val), child: child),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Row(children: [
                Icon(color == Colors.green ? Icons.check_circle : Icons.error_outline, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(child: Text(msg, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
              ]),
            ),
          ),
        ),
      ),
    );
    overlayState.insert(overlayEntry);
    Timer(const Duration(seconds: 3), () => overlayEntry.remove());
  }

  // FUNGSI LOGIN FIREBASE
  Future<void> _login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showTopNotif("Email & password jangan dikosongin ya!", Colors.redAccent);
      return;
    }
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      if (mounted) {
        _showTopNotif("Berhasil Masuk! Selamat datang.", Colors.green);
        // 🔥 INI DIA! SEKARANG NAMANYA UDAH BENAR: MainNavigationContainer 🔥
        Navigator.pushAndRemoveUntil(
          context, 
          MaterialPageRoute(builder: (context) => const MainNavigationContainer()), 
          (route) => false
        );
      }
    } on FirebaseAuthException catch (e) {
      String err = "Gagal masuk. Cek email/password kamu.";
      if (e.code == 'user-not-found') {
        err = "Email nggak terdaftar.";
      } else if (e.code == 'wrong-password') err = "Password kamu salah.";
      if (mounted) _showTopNotif(err, Colors.redAccent);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Login account", style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold, color: primaryBlue)),
              const SizedBox(height: 40),
              Center(child: Image.asset('assets/images/login_image.png', height: 150, fit: BoxFit.contain)),
              const SizedBox(height: 40),
              Text("Masuk ke akun yang telah\ndibuat", style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: primaryBlue, height: 1.3)),
              const SizedBox(height: 24),
              TextFormField(controller: _emailController, decoration: _inputDeco("Email")),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController, obscureText: _isPasswordHidden,
                decoration: _inputDeco("Kata sandi").copyWith(
                  suffixIcon: IconButton(
                    icon: Icon(_isPasswordHidden ? Icons.visibility_off : Icons.visibility, color: Colors.grey[600]),
                    onPressed: () => setState(() => _isPasswordHidden = !_isPasswordHidden),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              LoginBouncyButton(
                child: SizedBox(width: double.infinity, height: 56, child: ElevatedButton(
                  onPressed: _isLoading ? null : _login,
                  style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : Text("Masuk", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                )),
              ),
              const SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotPasswordPage())), child: Text("Lupa password", style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[600]))),
                GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterPage())), child: RichText(text: TextSpan(text: "Belum punya akun? ", style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[600]), children: [TextSpan(text: "Daftar", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.bold))]))),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDeco(String hint) => InputDecoration(
    hintText: hint, contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: Colors.black87)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide(color: primaryBlue, width: 2)),
  );
}

class LoginBouncyButton extends StatefulWidget {
  final Widget child;
  const LoginBouncyButton({super.key, required this.child});
  @override State<LoginBouncyButton> createState() => _LoginBouncyButtonState();
}
class _LoginBouncyButtonState extends State<LoginBouncyButton> {
  double _scale = 1.0;
  @override Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => setState(() => _scale = 0.95), onPointerUp: (_) => setState(() => _scale = 1.0), onPointerCancel: (_) => setState(() => _scale = 1.0),
      child: AnimatedScale(scale: _scale, duration: const Duration(milliseconds: 100), curve: Curves.easeInOut, child: widget.child),
    );
  }
}