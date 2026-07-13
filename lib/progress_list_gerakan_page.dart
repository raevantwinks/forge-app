import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_ray/progress_detail_page.dart';

class ProgressListGerakanPage extends StatelessWidget {
  final String categoryTitle; 

  const ProgressListGerakanPage({super.key, required this.categoryTitle});

  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA); // Background kalem modern

  // FUNGSI UNTUK MENARIK DATA GERAKAN SESUAI KATEGORI YANG DIKLIK
  List<Map<String, String>> _getExercisesByCategory() {
    switch (categoryTitle) {
      case "LATIHAN CHEST":
        return [
          {"title": "Incline Dumbbell Press", "image": "assets/images/ex_chest1.png"},
          {"title": "Incline Bench Press (opt)", "image": "assets/images/ex_chest2.png"},
          {"title": "Dumbbell Bench Press", "image": "assets/images/ex_chest3.png"},
          {"title": "Flat Bench Press (opt)", "image": "assets/images/ex_chest4.png"},
          {"title": "Peck Deck Machine", "image": "assets/images/ex_chest5.png"},
          {"title": "High-to-Low Cable Fly", "image": "assets/images/ex_chest6.png"},
          {"title": "Mid-Height Cable Fly (opt)", "image": "assets/images/ex_chest7.png"},
        ];
      case "LATIHAN TRICEP":
        return [
          {"title": "Overhead Extensions", "image": "assets/images/ex_tricep1.png"},
          {"title": "Dumbbell Skullcrushers", "image": "assets/images/ex_tricep2.png"},
          {"title": "Bar Pushdown (opt)", "image": "assets/images/ex_tricep3.png"},
          {"title": "Reverse Bar Pushdown", "image": "assets/images/ex_tricep4.png"},
          {"title": "Triceps Rope Pushdown", "image": "assets/images/ex_tricep5.png"},
        ];
      case "LATIHAN TRAPS":
        return [
          {"title": "Dumbbell Shrugs", "image": "assets/images/ex_traps1.png"},
          {"title": "Wide-Grip Upright Row", "image": "assets/images/ex_traps2.png"},
          {"title": "Cable Upright Row (opt)", "image": "assets/images/ex_traps3.png"},
        ];
      case "LATIHAN BACK":
        return [
          {"title": "Wide Grip Lat Pulldown", "image": "assets/images/ex_back1.png"},
          {"title": "Reverse Grip Lat Pulldown (opt)", "image": "assets/images/ex_back2.png"},
          {"title": "Seated Cable Row", "image": "assets/images/ex_back3.png"},
          {"title": "Narrow Grip (opt)", "image": "assets/images/ex_back4.png"},
          {"title": "Medium Grip (opt)", "image": "assets/images/ex_back5.png"},
          {"title": "Wide Grip", "image": "assets/images/ex_back6.png"},
          {"title": "Single-Arm Lat Pulldown", "image": "assets/images/ex_back7.png"},
          {"title": "Barbell Back Row", "image": "assets/images/ex_back8.png"},
        ];
      case "LATIHAN SHOULDER":
        return [
          {"title": "Cable Face Pulls", "image": "assets/images/ex_shoulder1.png"},
          {"title": "Dumbbell Lateral Raise", "image": "assets/images/ex_shoulder2.png"},
          {"title": "Dumbbell Shoulder Press (opt)", "image": "assets/images/ex_shoulder3.png"},
          {"title": "Arnold Press", "image": "assets/images/ex_shoulder4.png"},
          {"title": "Rear Delt Fly", "image": "assets/images/ex_shoulder5.png"},
          {"title": "Plate Front Raise", "image": "assets/images/ex_shoulder6.png"},
        ];
      case "LATIHAN BICEP":
        return [
          {"title": "Bicep 21s", "image": "assets/images/ex_bicep1.png"},
          {"title": "Close Grip Barbell Curl", "image": "assets/images/ex_bicep2.png"},
          {"title": "Wide-Grip Barbell Curls", "image": "assets/images/ex_bicep3.png"},
          {"title": "Incline Dumbbell Curls", "image": "assets/images/ex_bicep4.png"},
        ];
      case "LATIHAN FOREARM":
        return [
          {"title": "Dumbbell Wrist Curls", "image": "assets/images/ex_forearm1.png"},
          {"title": "Dumbbell Reverse Curl", "image": "assets/images/ex_forearm2.png"},
          {"title": "Dumbbell Wrist Extension", "image": "assets/images/ex_forearm3.png"},
          {"title": "Dumbbell Hammer Curls", "image": "assets/images/ex_forearm4.png"},
        ];
      case "LATIHAN LEG":
        return [
          {"title": "Leg Press Machine", "image": "assets/images/ex_leg1.png"},
          {"title": "Bulgarian Split Squat", "image": "assets/images/ex_leg2.png"},
          {"title": "Leg Curls", "image": "assets/images/ex_leg3.png"},
          {"title": "Dumbbell Sumo Squat", "image": "assets/images/ex_leg4.png"},
          {"title": "Leg Extension", "image": "assets/images/ex_leg5.png"},
          {"title": "Standing Calf Raises", "image": "assets/images/ex_leg6.png"},
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final exercises = _getExercisesByCategory();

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
          categoryTitle, 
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
          // HEADER TEKS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Daftar Gerakan",
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: primaryBlue,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Pilih gerakan di bawah ini untuk mulai mencatat dan melihat rekor grafik angkatanmu.",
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

          // LIST GERAKAN (MODERN CARDS)
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              physics: const BouncingScrollPhysics(),
              itemCount: exercises.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final exercise = exercises[index];
                return _buildModernExerciseTile(
                  context,
                  title: exercise["title"]!,
                  imagePath: exercise["image"]!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET CARD MODERN 
  Widget _buildModernExerciseTile(BuildContext context, {required String title, required String imagePath}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProgressDetailPage(
                  exerciseName: title,
                  imagePath: imagePath,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // GAMBAR LATIHAN (Dengan border & soft bg)
                Container(
                  width: 75,
                  height: 60,
                  decoration: BoxDecoration(
                    color: bgSoft,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.fitness_center_rounded, color: Colors.grey[400], size: 24);
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // JUDUL LATIHAN
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: primaryBlue,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Ketuk untuk pantau rekor",
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // ICON PANAH KE KANAN (Dibuat kayak tombol bulat estetik)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primaryBlue.withValues(alpha: 0.05),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_forward_ios_rounded, color: primaryBlue, size: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}