import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import semua halaman progress kamu di sini:
import 'package:gym_ray/progress_latihan_page.dart';
import 'package:gym_ray/progress_proporsi_page.dart';
import 'package:gym_ray/progress_bulking_page.dart';
import 'package:gym_ray/progress_pola_tidur_page.dart';
import 'package:gym_ray/progress_cutting_page.dart'; 
import 'package:gym_ray/progress_nutrisi_page.dart'; 

// =========================================================
// HALAMAN UTAMA PROGRESS (Sesuai Desain Group 11 (5).png)
// =========================================================
class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==========================================
          // 1. HEADER BIRU
          // ==========================================
          Container(
            width: double.infinity,
            // Kasih padding atas biar nggak ketutupan jam/baterai HP (Status Bar)
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 30, 
              bottom: 30,
              left: 24,
              right: 24,
            ),
            decoration: BoxDecoration(
              color: primaryBlue,
            ),
            child: Text(
              "Pantau progress kamu udah\nsejauh mana",
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.3,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // ==========================================
          // 2. SUBTITLE
          // ==========================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Silakan mau memantau yang mana",
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: primaryBlue,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ==========================================
          // 3. GRID MENU KOTAK-KOTAK (Bisa di-scroll)
          // ==========================================
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: GridView.count(
                crossAxisCount: 2, // 2 kolom
                crossAxisSpacing: 15, // Jarak antar kolom
                mainAxisSpacing: 15, // Jarak antar baris
                childAspectRatio: 1.1, // Rasio kotak biar proporsional
                physics: const BouncingScrollPhysics(), // Biar bisa discroll enak
                padding: const EdgeInsets.only(bottom: 20), // Padding bawah biar gak mepet
                children: [
                  // KOTAK 1: LATIHAN
                  _buildProgressCard(
                    context,
                    title: "Latihan",
                    imagePath: 'assets/images/prog_latihan.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProgressLatihanPage()),
                      );
                    },
                  ),
                  
                  // KOTAK 2: PROPORSI TUBUH
                  _buildProgressCard(
                    context,
                    title: "Proporsi Tubuh",
                    imagePath: 'assets/images/prog_proporsi.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProgressProporsiPage()),
                      );
                    },
                  ),

                  // KOTAK 3: PROGRAM BULKING
                  _buildProgressCard(
                    context,
                    title: "Program Bulking",
                    imagePath: 'assets/images/prog_bulking.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProgressBulkingPage()),
                      );
                    },
                  ),

                  // KOTAK 4: POLA TIDUR
                  _buildProgressCard(
                    context,
                    title: "Pola Tidur",
                    imagePath: 'assets/images/prog_tidur.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProgressPolaTidurPage()),
                      );
                    },
                  ),

                  // KOTAK 5: PROGRAM CUTTING (Baru)
                  _buildProgressCard(
                    context,
                    title: "Program Cutting",
                    imagePath: 'assets/images/prog_cutting.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProgressCuttingPage()),
                      );
                    },
                  ),

                  // KOTAK 6: MENGHITUNG NUTRISI (Baru)
                  _buildProgressCard(
                    context,
                    title: "Menghitung Nutrisi",
                    imagePath: 'assets/images/prog_nutrisi.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProgressNutrisiPage()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET BANTUAN UNTUK KOTAK MENU
  Widget _buildProgressCard(BuildContext context, {required String title, required String imagePath, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[400]!), // Border abu-abu persis desain
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // GAMBAR
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.image, size: 40, color: Colors.grey),
                ),
              ),
            ),
            // TEKS
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  color: primaryBlue,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}