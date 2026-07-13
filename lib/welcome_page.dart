import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import halaman tujuan (kita buat file sementara/dummy kemarin)
import 'package:gym_ray/register_page.dart';
import 'package:gym_ray/login_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Warna biru custom sesuai desainmu
    const Color primaryBlue = Color(0xFF102C54);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Ratakan teks ke kiri
            children: [
              const SizedBox(height: 20),
              
              Text(
                "Welcome",
                style: GoogleFonts.inter(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: primaryBlue,
                ),
              ),
              const SizedBox(height: 12),
              
              Text(
                "Mari masuk untuk membangun rasa\nkonsisten yang tinggi",
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.5, 
                ),
              ),
              
              Expanded(
                child: Center(
                  child: Image.asset(
                    'assets/images/orang_gym.png', // PASTIKAN NAMA FILE SESUAI
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              
              // ====================================================
              // TOMBOL 1 DENGAN ANIMASI CUSTOM
              // ====================================================
              BouncyButtonWrapper(
                child: SizedBox(
                  width: double.infinity, 
                  height: 56, 
                  child: ElevatedButton(
                    onPressed: () {
                      // KASIH DELAY SEDIKIT BIAR ANIMASINYA KELIHATAN SEBELUM PINDAH HALAMAN
                      Future.delayed(const Duration(milliseconds: 150), () {
                        if (context.mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const RegisterPage()),
                          );
                        }
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      elevation: 3, 
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16), 
                      ),
                    ),
                    child: Text(
                      "Membuat akun",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 16), 
              
              // ====================================================
              // TOMBOL 2 DENGAN ANIMASI CUSTOM
              // ====================================================
              BouncyButtonWrapper(
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: () {
                      // KASIH DELAY SEDIKIT
                      Future.delayed(const Duration(milliseconds: 150), () {
                        if (context.mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginPage()),
                          );
                        }
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: primaryBlue, width: 1.5), 
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      "Sudah mempunyai akun",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: primaryBlue,
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================================
// WIDGET KECIL CUSTOM UNTUK EFEK MENTUL/BOUNCE (BISA DIPAKAI TERUS NANTI)
// =====================================================================
class BouncyButtonWrapper extends StatefulWidget {
  final Widget child;
  const BouncyButtonWrapper({super.key, required this.child});

  @override
  State<BouncyButtonWrapper> createState() => _BouncyButtonWrapperState();
}

class _BouncyButtonWrapperState extends State<BouncyButtonWrapper> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Listener(
      // Saat jari menyentuh layar -> Tombol mengecil jadi 95%
      onPointerDown: (_) => setState(() => _scale = 0.95), 
      // Saat jari diangkat -> Tombol kembali ke ukuran asli 100%
      onPointerUp: (_) => setState(() => _scale = 1.0),    
      // Saat jari meleset (cancel) -> Kembali normal
      onPointerCancel: (_) => setState(() => _scale = 1.0), 
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100), // Kecepatan mantul (100ms)
        curve: Curves.easeInOut,
        child: widget.child,
      ),
    );
  }
}