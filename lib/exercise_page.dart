import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:gym_ray/language_provider.dart';
import 'package:gym_ray/chest_day_page.dart'; 
import 'package:gym_ray/back_day_page.dart';
import 'package:gym_ray/leg_day_page.dart';

class ExercisePage extends StatelessWidget {
  const ExercisePage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    final lp = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==========================================
              // 1. BAGIAN HEADER (GIF ATAS & TEKS)
              // ==========================================
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                    child: SizedBox(
                      width: 80,
                      height: 80,
                      child: Image.asset(
                        'assets/images/top_video.gif',
                        fit: BoxFit.cover, // FIX: Memenuhi seluruh kotak tanpa menyisakan putih
                        gaplessPlayback: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lp.isEnglish ? "What are you training today?" : "Mau latihan apa kamu\nhari ini?",
                          style: GoogleFonts.inter(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: primaryBlue,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          lp.isEnglish 
                            ? "Consistency is harder than bulking." 
                            : "Yang paling susah konsistennya\nbukan bulking",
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
                ],
              ),
              
              const SizedBox(height: 40),

              // ==========================================
              // 2. JUDUL SECTION CARD
              // ==========================================
              Text(
                lp.isEnglish ? "Please select your workout" : "Silakan pilih mau latihan apa",
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primaryBlue,
                ),
              ),
              const SizedBox(height: 15),

              // ==========================================
              // 3. DAFTAR CARD LATIHAN 
              // ==========================================
              _buildWorkoutCard(
                context: context,
                title: "Chest Day",
                gifPath: 'assets/images/chest_video.gif',
                // FIX: Menambahkan aksi pindah ke Halaman Chest Day
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChestDayPage()),
                  );
                },
              ),
              const SizedBox(height: 15),
              _buildWorkoutCard(
             context: context,
             title: "Back Day",
             gifPath: 'assets/images/back_video.gif',
             onTap: () {
               // FIX: Navigasi ke Halaman Back Day
               Navigator.push(
                 context,
                 MaterialPageRoute(builder: (context) => const BackDayPage()),
               );
             },
           ),
              const SizedBox(height: 15),
              _buildWorkoutCard(
             context: context,
             title: "Leg Day",
             gifPath: 'assets/images/leg_video.gif',
             onTap: () {
               // FIX: Navigasi ke Halaman Leg Day
               Navigator.push(
                 context,
                 MaterialPageRoute(builder: (context) => const LegDayPage()),
               );
             },
           ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET CARD UNTUK PILIHAN LATIHAN
  Widget _buildWorkoutCard({
    required BuildContext context,
    required String title,
    required String gifPath,
    required VoidCallback onTap, // FIX: Wajib menambahkan parameter fungsi onTap
  }) {
    return GestureDetector(
      onTap: onTap, // Menjalankan fungsi yang dikirimkan
      child: Container(
        height: 150, 
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: primaryBlue.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. LAPISAN PALING BAWAH (GAMBAR GIF)
              Image.asset(
                gifPath,
                fit: BoxFit.cover, 
                alignment: Alignment.center, 
                gaplessPlayback: true,
              ),

              // 2. LAPISAN TENGAH (EFEK SHADOW BIAR TEKS KELIHATAN)
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0.9),
                      Colors.transparent,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),

              // 3. LAPISAN PALING ATAS (TEKS)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: primaryBlue,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}