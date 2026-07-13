import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:gym_ray/language_provider.dart';

import 'package:gym_ray/chest_exercise_list_page.dart';
import 'package:gym_ray/tricep_exercise_list_page.dart';
import 'package:gym_ray/traps_exercise_list_page.dart';

class ChestDayPage extends StatelessWidget {
  const ChestDayPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    final lp = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==========================================
              // 1. TOMBOL BACK & HEADER CONTENT
              // ==========================================
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TOMBOL BACK CUSTOM
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: primaryBlue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // JUDUL & GAMBAR UTAMA
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "CHEST DAY",
                                style: GoogleFonts.inter(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: primaryBlue,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                lp.isEnglish 
                                  ? "Maximize Training Volume and High Intensity for Significant Muscle Mass Growth."
                                  : "Maksimalkan Volume Latihan dan Intensitas Tinggi untuk Pertumbuhan Massa Otot yang Signifikan.",
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: primaryBlue.withValues(alpha: 0.8),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 4,
                          // GAMBAR 1: HEADER
                          child: Image.asset(
                            'assets/images/chest_main.png', 
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ==========================================
              // 2. GARIS PEMISAH (DIVIDER)
              // ==========================================
              Divider(color: Colors.grey[300], thickness: 1, height: 1),

              // ==========================================
              // 3. TENTANG PROGRAM INI
              // ==========================================
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lp.isEnglish ? "About this Program" : "Tentang Program ini",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      lp.isEnglish 
                        ? "This workout sequence combines push strength and isolation techniques to build a broad chest, thick triceps, and solid traps. Through synchronized breathing, this program ensures every target muscle fiber gets the right tension to create perfect upper body definition."
                        : "Rangkaian latihan ini mengombinasikan kekuatan dorong (push) dan teknik isolasi untuk membentuk dada yang lebar, trisep yang tebal, serta traps yang kokoh. Melalui pengaturan napas yang sinkron dengan gerakan, program ini memastikan setiap serat otot target mendapatkan tekanan yang tepat untuk menciptakan definisi tubuh bagian atas yang sempurna.",
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: primaryBlue,
                        height: 1.5,
                      ),
                    ),
                    
                    const SizedBox(height: 30),

                    // ==========================================
                    // 4. DAFTAR CARD SUB-LATIHAN
                    // ==========================================
                    _buildSubWorkoutCard(
                   title: lp.isEnglish ? "CHEST EXERCISE" : "LATIHAN CHEST",
                   count: 7,
                   imagePath: 'assets/images/chest_sub1.png', 
                   onTapMulai: () {
                     // PINDAH KE HALAMAN LIST CHEST EXERCISE
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                         builder: (context) => const ChestExerciseListPage(),
                       ),
                     );
                   },
                 ),
                    _buildSubWorkoutCard(
                   title: lp.isEnglish ? "TRICEP EXERCISE" : "LATIHAN TRICEP",
                   count: 5,
                   imagePath: 'assets/images/chest_sub2.png',
                   onTapMulai: () {
                     // FIX: PINDAH KE HALAMAN LIST TRICEP
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                         builder: (context) => const TricepExerciseListPage(),
                       ),
                     );
                   },
                 ),
                    _buildSubWorkoutCard(
                   title: lp.isEnglish ? "TRAPS EXERCISE" : "LATIHAN TRAPS",
                   count: 3,
                   imagePath: 'assets/images/chest_sub3.png',
                   onTapMulai: () {
                     // FIX: PINDAH KE HALAMAN LIST TRAPS
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                         builder: (context) => const TrapsExerciseListPage(),
                       ),
                     );
                   },
                 ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET KHUSUS UNTUK CARD SUB-LATIHAN
  Widget _buildSubWorkoutCard({
    required String title,
    required int count,
    required String imagePath,
    required VoidCallback onTapMulai,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // GAMBAR DI KIRI
          Image.asset(
            imagePath,
            width: 100,
            height: 100,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 15),
          // TEKS DAN TOMBOL DI KANAN
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end, // Rata kanan
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: primaryBlue,
                  ),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 4),
                Text(
                  "$count Latihan",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: primaryBlue.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 12),
                // TOMBOL MULAI
                SizedBox(
                  height: 35,
                  width: 90,
                  child: ElevatedButton(
                    onPressed: onTapMulai,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: Text(
                      "Mulai",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}