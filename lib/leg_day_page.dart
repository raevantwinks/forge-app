import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:gym_ray/bicep_exercise_list_page.dart';
import 'package:gym_ray/forearm_exercise_list_page.dart';
import 'package:gym_ray/leg_exercise_list_page.dart';

class LegDayPage extends StatelessWidget {
  const LegDayPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==========================================
              // 1. TOMBOL KEMBALI (BACK)
              // ==========================================
              Padding(
                padding: const EdgeInsets.only(left: 24, top: 20),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: primaryBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                  ),
                ),
              ),

              // ==========================================
              // 2. HEADER: JUDUL & GAMBAR HERO
              // ==========================================
              Padding(
                padding: const EdgeInsets.only(left: 24, right: 10, top: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "LEG DAY",
                            style: GoogleFonts.inter(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: primaryBlue,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Optimalkan Definisi\nLengan dan Bangun\nPondasi Kaki yang\nKuat.",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: primaryBlue.withValues(alpha: 0.8),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 6,
                      child: Image.asset(
                        'assets/images/leg_day_hero.png',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(height: 120, color: Colors.grey[200], child: const Center(child: Text("leg_day_hero.png")));
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              Divider(color: Colors.grey[300], thickness: 1),
              const SizedBox(height: 20),

              // ==========================================
              // 3. TENTANG PROGRAM INI
              // ==========================================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Tentang Program ini",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Fokus pada otot lengan sejak awal sesi! Mulailah dengan Bicep dan Forearm saat tenaga masih 100% untuk hasil yang lebih tebal dan tajam. Selesaikan dengan latihan Leg untuk memperkuat massa otot bawah. Lengan terdefinisi, kaki tetap kokoh.",
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: primaryBlue.withValues(alpha: 0.8),
                        height: 1.5,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ==========================================
              // 4. DAFTAR SUB-WORKOUT (BICEP, FOREARM, LEG)
              // ==========================================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    _buildSubWorkoutCard(
                      context: context,
                      title: "LATIHAN BICEP",
                      count: 4,
                      imagePath: 'assets/images/leg_sub1.png',
                      onTapMulai: () {
                        // FIX: Menuju List Bicep
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BicepExerciseListPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildSubWorkoutCard(
                      context: context,
                      title: "LATIHAN FOREARM",
                      count: 4,
                      imagePath: 'assets/images/leg_sub2.png',
                      onTapMulai: () {
                        // FIX: Menuju List Forearm
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ForearmExerciseListPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildSubWorkoutCard(
                      context: context,
                      title: "LATIHAN LEG",
                      count: 6,
                      imagePath: 'assets/images/leg_sub3.png',
                      onTapMulai: () {
                        // FIX: Menuju List Leg
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LegExerciseListPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET CARD BANTUAN
  Widget _buildSubWorkoutCard({
    required BuildContext context,
    required String title,
    required int count,
    required String imagePath,
    required VoidCallback onTapMulai,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
            spreadRadius: 1, 
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // GAMBAR KIRI
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                width: 90,
                height: 90,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(width: 90, height: 90, color: Colors.grey[200], child: const Icon(Icons.image));
                },
              ),
            ),
            const SizedBox(width: 20),
            
            // TEKS & TOMBOL KANAN
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "$count Latihan",
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: primaryBlue.withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: 100, 
                    height: 35,
                    child: ElevatedButton(
                      onPressed: onTapMulai,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        "Mulai",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}