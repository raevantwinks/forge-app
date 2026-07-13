import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  @override State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController _emailController = TextEditingController();
  final Color primaryBlue = const Color(0xFF102C54);
  bool _isLoading = false;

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

  Future<void> _reset() async {
    if (_emailController.text.isEmpty) {
      _showTopNotif("Isi email kamu dulu!", Colors.redAccent);
      return;
    }
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: _emailController.text.trim());
      if (mounted) _showTopNotif("Link reset sudah dikirim ke email kamu!", Colors.green);
    } catch (e) {
      if (mounted) _showTopNotif("Gagal: Email nggak ditemukan.", Colors.redAccent);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context))),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 60),
            Text("Lupa password?", style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.bold, color: primaryBlue)),
            const SizedBox(height: 12),
            Text("Masukkan email kamu untuk kami\nkirimkan link mereset", style: GoogleFonts.inter(fontSize: 16, color: Colors.grey[500], height: 1.4)),
            const SizedBox(height: 40),
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                hintText: "Email", contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: Colors.black87)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide(color: primaryBlue, width: 2)),
              ),
            ),
            const SizedBox(height: 32),
            ForgotBouncyButton(
              child: SizedBox(width: double.infinity, height: 56, child: ElevatedButton(
                onPressed: _isLoading ? null : _reset,
                style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : Text("Kirim", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              )),
            ),
          ]),
        ),
      ),
    );
  }
}

class ForgotBouncyButton extends StatefulWidget {
  final Widget child;
  const ForgotBouncyButton({super.key, required this.child});
  @override State<ForgotBouncyButton> createState() => _ForgotBouncyButtonState();
}
class _ForgotBouncyButtonState extends State<ForgotBouncyButton> {
  double _scale = 1.0;
  @override Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => setState(() => _scale = 0.95), onPointerUp: (_) => setState(() => _scale = 1.0), onPointerCancel: (_) => setState(() => _scale = 1.0),
      child: AnimatedScale(scale: _scale, duration: const Duration(milliseconds: 100), curve: Curves.easeInOut, child: widget.child),
    );
  }
}