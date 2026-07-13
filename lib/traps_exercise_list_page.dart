import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:gym_ray/exercise_detail_page.dart';

class TrapsExerciseListPage extends StatelessWidget {
  const TrapsExerciseListPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // DATABASE GERAKAN TRAPS (Lengkap dengan Tutorial, Alat, dan Otot)
    // =====================================================================
    final List<Map<String, dynamic>> trapsExercises = [
      // 1. DUMBBELL SHRUGS
      {
        "title": "Dumbbell Shrugs",
        "target": "Trapesium Bagian Atas",
        "sets": "3 set sampai failure", // FIX: Sesuai revisimu
        "image": "assets/images/ex_traps1.png",
        "video": "assets/videos/dumbbell_shrugs.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu mengangkat bahu ke atas (posisi kontraksi).",
          "Tarik napas saat kamu menurunkan bahu kembali ke posisi semula."
        ],
        "formSteps": [
          "Berdiri tegak dengan sepasang dumbbell di samping paha.",
          "Posisi telapak tangan menghadap ke arah tubuh (neutral grip).",
          "Angkat bahu lurus ke atas setinggi mungkin ke arah telinga.",
          "Penting: Jangan memutar bahu ke depan atau ke belakang (angkat lurus saja).",
          "Tahan 1 detik di posisi atas dan remas otot trapesium (leher) sekuat tenaga.",
          "Turunkan bahu secara perlahan dan terkontrol hingga merasakan regangan.",
          "Jaga lengan tetap lurus; jangan menekuk siku untuk membantu angkatan.",
          "Jaga kepala tetap tegak dan pandangan lurus ke depan."
        ],
        "primaryMuscles": [
          {"name": "Trapesium Atas (Upper Trap)", "percent": "75% - 80%", "image": "assets/images/muscle_upper_traps.png"}
        ],
        "secondaryMuscles": [
          {"name": "Trapesium Tengah", "percent": "10% - 15%", "image": "assets/images/muscle_middle_traps.png"},
          {"name": "Lengan Bawah (Forearms)", "percent": "10%", "image": "assets/images/muscle_forearm.png"}
        ]
      },
      // 2. WIDE-GRIP UPRIGHT ROW
      {
        "title": "Wide-Grip Upright Row",
        "target": "Otot Bahu Samping",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_traps2.png",
        "video": "assets/videos/wide_grip_upright_row.mp4",
        "toolName": "Barbell / Smith Machine",
        "toolImagePath": "assets/images/barbell_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik barbell ke arah dada atas.",
          "Tarik napas saat kamu menurunkan barbell kembali ke posisi awal."
        ],
        "formSteps": [
          "Berdiri tegak dengan kaki selebar bahu.",
          "Pegang barbell dengan posisi tangan lebih lebar dari bahu.",
          "Tarik barbell ke atas hingga setinggi dada bagian atas (jangan sampai dagu).",
          "Pastikan posisi siku selalu lebih tinggi daripada pergelangan tangan saat di atas.",
          "Jaga barbell tetap sedekat mungkin dengan tubuh selama gerakan.",
          "Tahan 1 detik di posisi atas dan rasakan kontraksi pada bahu samping.",
          "Turunkan barbell secara perlahan dan terkontrol.",
          "Hindari mengayunkan tubuh atau menggunakan momentum untuk mengangkat beban.",
          "Jaga punggung tetap tegak dan pandangan lurus ke depan."
        ],
        "primaryMuscles": [
          {"name": "Bahu Samping (Lateral Delt)", "percent": "50% - 60%", "image": "assets/images/muscle_lateral_delt.png"}
        ],
        "secondaryMuscles": [
          {"name": "Trapesium Atas (Upper Trap)", "percent": "20% - 25%", "image": "assets/images/muscle_upper_traps.png"},
          {"name": "Bahu Belakang (Rear Delt)", "percent": "10%", "image": "assets/images/muscle_rear_delt.png"},
          {"name": "Bisep", "percent": "10%", "image": "assets/images/muscle_bicep.png"}
        ]
      },
      // 3. CABLE UPRIGHT ROW (OPT)
      {
        "title": "Cable Upright Row (opt)",
        "target": "Bahu Samping & Trapesium Atas",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_traps3.png",
        "video": "assets/videos/cable_upright_row.mp4",
        "toolName": "Cable Machine (Straight / EZ-Bar)",
        "toolImagePath": "assets/images/cable_machine_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik kabel ke atas menuju dada/dagu.",
          "Tarik napas saat kamu menurunkan kabel kembali ke posisi awal."
        ],
        "formSteps": [
          "Atur katrol kabel pada posisi paling bawah.",
          "Pegang bar dengan posisi telapak tangan menghadap ke bawah (overhand grip).",
          "Berdiri tegak dengan kaki selebar bahu dan punggung lurus.",
          "Tarik bar ke atas menuju arah dada bagian atas atau dagu.",
          "Pastikan posisi siku selalu lebih tinggi daripada pergelangan tangan.",
          "Jaga kabel dan bar tetap sedekat mungkin dengan tubuh.",
          "Tahan 1 detik di posisi atas dan rasakan kontraksi pada bahu dan trapesium.",
          "Turunkan bar secara perlahan dan terkontrol (jangan dibanting).",
          "Hindari mengangkat bahu ke arah telinga sebelum mulai menarik."
        ],
        "primaryMuscles": [
          {"name": "Bahu Samping (Lateral Delt)", "percent": "45% - 50%", "image": "assets/images/muscle_lateral_delt.png"},
          {"name": "Trapesium Atas (Upper Trap)", "percent": "30% - 35%", "image": "assets/images/muscle_upper_traps.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Depan (Anterior Delt)", "percent": "10%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Bisep & Lengan Bawah", "percent": "10%", "image": "assets/images/muscle_bicep.png"} // Gabungan dummy img
        ]
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "LATIHAN TRAPS", // Sesuai desain screenshot
          style: GoogleFonts.inter(
            color: primaryBlue,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.grey[300], height: 1.0),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: trapsExercises.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          thickness: 1, height: 1, indent: 20, endIndent: 20, 
        ),
        itemBuilder: (context, index) {
          final exercise = trapsExercises[index];
          return _buildExerciseTile(
            context,
            exerciseData: exercise,
          );
        },
      ),
    );
  }

  Widget _buildExerciseTile(BuildContext context, {required Map<String, dynamic> exerciseData}) {
    return InkWell(
      onTap: () {
        // NAVIGASI KE TEMPLATE HALAMAN DETAIL LATIHAN
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExerciseDetailPage(
              title: exerciseData["title"], 
              videoPath: exerciseData["video"], 
              toolName: exerciseData["toolName"],
              toolImagePath: exerciseData["toolImagePath"],
              breathingSteps: List<String>.from(exerciseData["breathingSteps"]),
              formSteps: List<String>.from(exerciseData["formSteps"]),
              primaryMuscles: List<Map<String, String>>.from(exerciseData["primaryMuscles"]),
              secondaryMuscles: List<Map<String, String>>.from(exerciseData["secondaryMuscles"]),
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // GAMBAR LATIHAN
            Container(
              width: 90,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  exerciseData["image"],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(color: Colors.grey[200], child: const Icon(Icons.image, color: Colors.grey));
                  },
                ),
              ),
            ),
            const SizedBox(width: 15),
            
            // TEKS INFORMASI
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exerciseData["title"],
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    exerciseData["target"],
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: primaryBlue.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    exerciseData["sets"],
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: primaryBlue.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            
            // ICON PANAH
            Icon(Icons.chevron_right, color: primaryBlue, size: 24),
          ],
        ),
      ),
    );
  }
}