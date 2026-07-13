import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_ray/progress_list_gerakan_page.dart';

class ProgressLatihanPage extends StatelessWidget {
  const ProgressLatihanPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA); // Background kalem premium

  @override
  Widget build(BuildContext context) {
    // Data Kategori Progress
    final List<Map<String, dynamic>> progressCategories = [
      {"title": "LATIHAN CHEST", "count": "7 Latihan", "image": "assets/images/chest_sub1.png"},
      {"title": "LATIHAN TRICEP", "count": "5 Latihan", "image": "assets/images/chest_sub2.png"},
      {"title": "LATIHAN TRAPS", "count": "3 Latihan", "image": "assets/images/chest_sub3.png"},
      {"title": "LATIHAN BACK", "count": "8 Latihan", "image": "assets/images/back_sub1.png"},
      {"title": "LATIHAN SHOULDER", "count": "6 Latihan", "image": "assets/images/back_sub2.png"},
      {"title": "LATIHAN BICEP", "count": "4 Latihan", "image": "assets/images/leg_sub1.png"},
      {"title": "LATIHAN FOREARM", "count": "4 Latihan", "image": "assets/images/leg_sub2.png"},
      {"title": "LATIHAN LEG", "count": "6 Latihan", "image": "assets/images/leg_sub3.png"},
    ];

    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: primaryBlue, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Progress Latihan",
          style: GoogleFonts.inter(
            color: primaryBlue,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER TEXT
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Mau pantau otot mana hari ini?",
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: primaryBlue,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Pilih kategori otot untuk melihat atau mencatat rekor angkatan terbaikmu.",
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // LIST KATEGORI
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              physics: const BouncingScrollPhysics(),
              itemCount: progressCategories.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final category = progressCategories[index];
                return _buildProgressCategoryCard(
                  context,
                  title: category["title"],
                  count: category["count"],
                  imagePath: category["image"],
                  onTapPantau: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProgressListGerakanPage(
                          categoryTitle: category["title"],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCategoryCard(
    BuildContext context, {
    required String title,
    required String count,
    required String imagePath,
    required VoidCallback onTapPantau,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTapPantau, // Biar seluruh kartu bisa diklik
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // GAMBAR KIRI (Dikasih background abu-abu soft biar pop-out)
                Container(
                  width: 75,
                  height: 75,
                  decoration: BoxDecoration(
                    color: bgSoft,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.fitness_center_rounded, color: Colors.grey[400], size: 30);
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // TEKS TENGAH (Rata Kiri)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: primaryBlue,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.fitness_center_rounded, size: 14, color: Colors.orange[700]),
                          const SizedBox(width: 6),
                          Text(
                            count,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // TOMBOL PANTAU KANAN (Pill Button)
                ElevatedButton(
                  onPressed: onTapPantau,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue.withValues(alpha: 0.08), // Warna biru transparan
                    foregroundColor: primaryBlue, // Warna efek klik
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Pantau",
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: primaryBlue,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}