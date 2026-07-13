import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:gym_ray/exercise_detail_page.dart';

class TricepExerciseListPage extends StatelessWidget {
  const TricepExerciseListPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // DATABASE GERAKAN TRICEP (Lengkap dengan Tutorial, Alat, dan Otot)
    // =====================================================================
    final List<Map<String, dynamic>> tricepExercises = [
      // 1. OVERHEAD EXTENSIONS
      {
        "title": "Overhead Extensions",
        "target": "Otot Trisep Kepala Panjang",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_tricep1.png",
        "video": "assets/videos/overhead_extensions.mp4",
        "toolName": "Cable Machine (Rope/Bar) atau Dumbbell",
        "toolImagePath": "assets/images/cable_machine_tool.png", // Atau pakai dumbbell_tool.png
        "breathingSteps": [
          "Tarik napas saat menurunkan beban ke belakang kepala (posisi meregang).",
          "Buang napas saat mendorong beban ke atas hingga lengan lurus."
        ],
        "formSteps": [
          "Berdiri tegak atau duduk dengan punggung tegak.",
          "Posisikan beban di atas kepala dengan lengan lurus.",
          "Tekuk siku secara perlahan untuk menurunkan beban ke belakang kepala.",
          "Jaga posisi siku agar tetap mengarah ke depan dan tidak terbuka lebar.",
          "Pastikan lengan atas tetap diam; hanya lengan bawah yang bergerak.",
          "Dorong kembali beban ke atas hingga lengan lurus sepenuhnya.",
          "Tahan 1 detik di posisi atas dan remas otot trisep.",
          "Hindari mengayunkan tubuh untuk membantu mengangkat beban."
        ],
        "primaryMuscles": [
          {"name": "Trisep (Long Head)", "percent": "75% - 80%", "image": "assets/images/muscle_tricep_long.png"}
        ],
        "secondaryMuscles": [
          {"name": "Trisep (Lat & Med Head)", "percent": "15% - 20%", "image": "assets/images/muscle_tricep_lat.png"},
          {"name": "Lengan Bawah (Forearms)", "percent": "5%", "image": "assets/images/muscle_forearm.png"}
        ]
      },
      // 2. DUMBBELL SKULLCRUSHERS
      {
        "title": "Dumbbell Skullcrushers",
        "target": "Ketiga Kepala Otot Trisep",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_tricep2.png",
        "video": "assets/videos/dumbbell_skullcrushers.mp4",
        "toolName": "Sepasang Dumbbell (dan Flat Bench)",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan dumbbell ke arah samping dahi/telinga.",
          "Buang napas saat kamu mendorong dumbbell kembali ke posisi atas hingga lengan lurus."
        ],
        "formSteps": [
          "Berbaring telentang di bangku datar (flat bench).",
          "Pegang dumbbell lurus di atas bahu dengan posisi telapak tangan berhadapan.",
          "Tekuk siku secara perlahan untuk menurunkan beban ke arah samping dahi atau telinga.",
          "Jaga posisi lengan atas (dari bahu ke siku) agar tetap diam dan tidak bergerak.",
          "Gunakan hanya lengan bawah untuk menggerakkan beban.",
          "Dorong kembali dumbbell ke atas hingga lengan lurus sepenuhnya.",
          "Tahan 1 detik di posisi atas dan remas otot trisep.",
          "Pastikan siku tidak melebar ke samping selama gerakan berlangsung."
        ],
        "primaryMuscles": [
          {"name": "Trisep (Semua Kepala)", "percent": "85% - 90%", "image": "assets/images/muscle_tricep_all.png"}
        ],
        "secondaryMuscles": [
          {"name": "Lengan Bawah (Forearms)", "percent": "10%", "image": "assets/images/muscle_forearm.png"},
          {"name": "Bahu Depan (Anterior Delt)", "percent": "5%", "image": "assets/images/muscle_front_delt.png"}
        ]
      },
      // 3. BAR PUSHDOWN
      {
        "title": "Bar Pushdown (opt)",
        "target": "Ketiga Kepala Otot Trisep",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_tricep3.png",
        "video": "assets/videos/bar_pushdown.mp4",
        "toolName": "Cable Machine (Straight / V-Bar)",
        "toolImagePath": "assets/images/cable_machine_tool.png",
        "breathingSteps": [
          "Tarik napas saat bar naik ke arah dada (posisi meregang).",
          "Buang napas saat mendorong bar ke bawah hingga lengan lurus."
        ],
        "formSteps": [
          "Berdiri tegak menghadap mesin kabel.",
          "Pegang bar dengan telapak tangan menghadap ke bawah (overhand grip).",
          "Tempelkan kedua siku di samping rusuk (posisi \"dikunci\").",
          "Dorong bar ke bawah hingga lengan benar-benar lurus di samping paha.",
          "Remas (squeeze) otot trisep selama 1 detik di posisi bawah.",
          "Kembalikan bar ke atas secara perlahan hingga setinggi dada.",
          "Jaga bahu tetap rileks dan jangan biarkan ikut naik ke atas.",
          "Pastikan hanya lengan bawah yang bergerak; siku tidak boleh maju-mundur."
        ],
        "primaryMuscles": [
          {"name": "Trisep (Lateral Head)", "percent": "45% - 50%", "image": "assets/images/muscle_tricep_lat.png"}
        ],
        "secondaryMuscles": [
          {"name": "Trisep (Med & Long Head)", "percent": "35% - 40%", "image": "assets/images/muscle_tricep_long.png"},
          {"name": "Lengan Bawah (Forearms)", "percent": "10%", "image": "assets/images/muscle_forearm.png"},
          {"name": "Otot Inti (Core)", "percent": "5%", "image": "assets/images/muscle_core.png"}
        ]
      },
      // 4. REVERSE BAR PUSHDOWN
      {
        "title": "Reverse Bar Pushdown",
        "target": "Ketiga Kepala Otot Trisep",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_tricep4.png",
        "video": "assets/videos/reverse_bar_pushdown.mp4",
        "toolName": "Cable Machine (Straight Bar)",
        "toolImagePath": "assets/images/cable_machine_tool.png",
        "breathingSteps": [
          "Tarik napas saat bar naik kembali ke arah dada.",
          "Buang napas saat kamu mendorong bar ke bawah hingga lengan lurus."
        ],
        "formSteps": [
          "Berdiri tegak menghadap mesin kabel.",
          "Pegang bar dengan telapak tangan menghadap ke atas (underhand/reverse grip).",
          "Tempelkan kedua siku di samping rusuk dan kunci posisinya.",
          "Dorong bar ke bawah hingga lengan benar-benar lurus di samping paha.",
          "Remas otot trisep selama 1 detik di posisi bawah.",
          "Kembalikan bar ke atas secara perlahan hingga setinggi dada.",
          "Jaga pergelangan tangan tetap kuat dan tidak menekuk.",
          "Pastikan hanya lengan bawah yang bergerak; tubuh jangan ikut mengayun."
        ],
        "primaryMuscles": [
          {"name": "Trisep (Medial Head)", "percent": "50% - 55%", "image": "assets/images/muscle_tricep_med.png"}
        ],
        "secondaryMuscles": [
          {"name": "Trisep (Lat & Long Head)", "percent": "25% - 30%", "image": "assets/images/muscle_tricep_lat.png"},
          {"name": "Lengan Bawah (Extensors)", "percent": "15% - 20%", "image": "assets/images/muscle_forearm.png"}
        ]
      },
      // 5. TRICEPS ROPE PUSHDOWN
      {
        "title": "Triceps Rope Pushdown",
        "target": "Ketiga Kepala Otot Trisep",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_tricep5.png",
        "video": "assets/videos/triceps_rope_pushdown.mp4",
        "toolName": "Cable Machine (Rope)",
        "toolImagePath": "assets/images/rope_attachment_tool.png",
        "breathingSteps": [
          "Tarik napas saat tali (rope) naik kembali ke arah dada.",
          "Buang napas saat kamu mendorong tali ke bawah hingga tangan terbuka di samping paha."
        ],
        "formSteps": [
          "Atur kabel di posisi paling tinggi dengan alat bantu tali (rope attachment).",
          "Berdiri tegak dengan posisi siku terkunci di samping tulang rusuk.",
          "Dorong tali ke bawah hingga lengan benar-benar lurus.",
          "Di posisi paling bawah, rentangkan kedua ujung tali ke arah luar (flare) untuk kontraksi maksimal.",
          "Tahan 1 detik di posisi bawah dan remas otot trisep sekuat tenaga.",
          "Kembalikan tali ke atas secara perlahan hingga setinggi dada.",
          "Jaga bahu tetap rileks dan jangan biarkan tubuh membungkuk.",
          "Pastikan hanya lengan bawah yang bergerak; jangan gunakan berat badan untuk menekan."
        ],
        "primaryMuscles": [
          {"name": "Trisep (Lateral Head)", "percent": "50% - 55%", "image": "assets/images/muscle_tricep_lat.png"}
        ],
        "secondaryMuscles": [
          {"name": "Trisep (Long & Med Head)", "percent": "35% - 40%", "image": "assets/images/muscle_tricep_long.png"},
          {"name": "Lengan Bawah (Forearms)", "percent": "5%", "image": "assets/images/muscle_forearm.png"},
          {"name": "Otot Inti (Core)", "percent": "5%", "image": "assets/images/muscle_core.png"}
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
          "LATIHAN TRICEP",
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
        itemCount: tricepExercises.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          thickness: 1, height: 1, indent: 20, endIndent: 20, 
        ),
        itemBuilder: (context, index) {
          final exercise = tricepExercises[index];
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