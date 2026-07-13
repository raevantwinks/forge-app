import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_ray/exercise_detail_page.dart';

class BicepExerciseListPage extends StatelessWidget {
  const BicepExerciseListPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // DATABASE GERAKAN BICEP (4 Gerakan Lengkap)
    // =====================================================================
    final List<Map<String, dynamic>> bicepExercises = [
      // 1. BICEP 21S
      {
        "title": "Bicep 21s",
        "target": "Seluruh Bicep",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_bicep1.png",
        "video": "assets/videos/bicep_21s.mp4",
        "toolName": "EZ-Bar / Straight Barbell",
        "toolImagePath": "assets/images/ez_bar_tool.png",
        "breathingSteps": [
          "Tarik napas saat menurunkan beban secara perlahan.",
          "Buang napas kuat-kuat saat mengangkat beban ke arah atas."
        ],
        "formSteps": [
          "Berdiri tegak dan pegang EZ-Bar dengan posisi telapak tangan menghadap ke atas.",
          "7 Rep Pertama (Bawah ke Tengah): Angkat beban dari posisi tangan lurus di bawah hingga siku membentuk sudut 90 derajat saja.",
          "7 Rep Kedua (Tengah ke Atas): Mulai dari posisi siku 90 derajat, angkat beban hingga maksimal ke arah bahu, lalu turunkan hanya sampai posisi tengah.",
          "7 Rep Terakhir (Penuh): Lakukan gerakan dari bawah sampai ke atas bahu secara utuh seperti Bicep Curl biasa.",
          "Jaga siku tetap menempel di samping rusuk; jangan biarkan siku maju-mundur mengikuti beban.",
          "Hindari mengayunkan pinggang untuk membantu mengangkat beban berat."
        ],
        "primaryMuscles": [
          {"name": "Bisep (Biceps Brachii)", "percent": "80% - 85%", "image": "assets/images/muscle_bicep_overall.png"}
        ],
        "secondaryMuscles": [
          {"name": "Brakialis", "percent": "10% - 15%", "image": "assets/images/muscle_brachialis.png"},
          {"name": "Lengan Bawah", "percent": "5% - 10%", "image": "assets/images/muscle_brachioradialis.png"}
        ]
      },
      // 2. CLOSE GRIP BARBELL CURL
      {
        "title": "Close Grip Barbell Curl",
        "target": "Bisep Luar",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_bicep2.png",
        "video": "assets/videos/close_grip_barbell_curl.mp4",
        "toolName": "Straight Barbell / EZ-Bar",
        "toolImagePath": "assets/images/barbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat menurunkan palang barbell ke posisi awal (lurus).",
          "Buang napas saat menekuk lengan dan mengangkat barbell ke arah bahu."
        ],
        "formSteps": [
          "Pegang barbell dengan jarak tangan lebih sempit dari lebar bahu (jarak sekitar 2-3 kepal tangan).",
          "Berdiri tegak, kencangkan otot perut, dan kunci posisi siku di samping badan.",
          "Angkat barbell ke arah atas sambil meremas otot bisep sekuat mungkin di posisi puncak.",
          "Tahan selama 1 detik di posisi atas sebelum menurunkan beban.",
          "Turunkan beban secara perlahan (fase negatif) hingga lengan benar-benar lurus.",
          "Pastikan bahu tetap rileks dan tidak ikut terangkat ke atas saat beban naik."
        ],
        "primaryMuscles": [
          {"name": "Bisep Luar (Long Head)", "percent": "70% - 75%", "image": "assets/images/muscle_bicep_long.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bisep Dalam", "percent": "15% - 20%", "image": "assets/images/muscle_bicep_short.png"},
          {"name": "Lengan Bawah Atas", "percent": "5% - 10%", "image": "assets/images/muscle_brachioradialis.png"}
        ]
      },
      // 3. WIDE-GRIP BARBELL CURLS
      {
        "title": "Wide-Grip Barbell Curls",
        "target": "Bisep Dalam",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_bicep3.png",
        "video": "assets/videos/wide_grip_barbell_curl.mp4",
        "toolName": "Straight Barbell / EZ-Bar",
        "toolImagePath": "assets/images/barbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat meluruskan tangan ke bawah secara terkontrol.",
          "Buang napas saat menarik beban ke arah atas (mendekati bahu)."
        ],
        "formSteps": [
          "Pegang barbell dengan jarak tangan yang lebih lebar dari bahu (sekitar 5-10 cm di luar garis bahu).",
          "Berdiri tegak dan pastikan dada dibusungkan agar posisi bahu tetap stabil.",
          "Angkat barbell dengan fokus menarik beban menggunakan bagian dalam lenganmu.",
          "Rasakan tarikan maksimal pada sisi dalam bisep saat beban mendekati puncak.",
          "Turunkan beban secara perlahan tanpa membiarkan beban \"jatuh\" karena gravitasi.",
          "Jaga agar badan tidak goyang atau terayun ke depan dan ke belakang."
        ],
        "primaryMuscles": [
          {"name": "Bisep Dalam (Short Head)", "percent": "70% - 75%", "image": "assets/images/muscle_bicep_short.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bisep Luar", "percent": "15% - 20%", "image": "assets/images/muscle_bicep_long.png"},
          {"name": "Brakialis", "percent": "5% - 10%", "image": "assets/images/muscle_brachialis.png"}
        ]
      },
      // 4. INCLINE DUMBBELL CURLS
      {
        "title": "Incline Dumbbell Curls",
        "target": "Bisep Luar",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_bicep4.png",
        "video": "assets/videos/incline_dumbbell_curl.mp4",
        "toolName": "Incline Bench & Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat menurunkan dumbbell hingga posisi tangan menggantung maksimal.",
          "Buang napas saat mengangkat dumbbell ke arah atas."
        ],
        "formSteps": [
          "Atur bangku miring (incline bench) pada sudut sekitar 45 – 60 derajat.",
          "Duduk dan tempelkan punggung sepenuhnya pada sandaran, biarkan lengan menggantung lurus ke bawah.",
          "Pegang sepasang dumbbell dengan posisi telapak tangan menghadap ke depan.",
          "Angkat dumbbell ke arah bahu tanpa menggerakkan posisi siku dari tempatnya (siku tetap mengarah ke lantai).",
          "Rasakan peregangan (stretch) maksimal di bagian bawah gerakan dan kontraksi kuat di atas.",
          "Turunkan beban perlahan untuk melawan gravitasi agar serat otot bekerja maksimal."
        ],
        "primaryMuscles": [
          {"name": "Bisep Luar (Long Head)", "percent": "75% - 80%", "image": "assets/images/muscle_bicep_long.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bisep Dalam", "percent": "15% - 20%", "image": "assets/images/muscle_bicep_short.png"},
          {"name": "Brakioradialis", "percent": "5%", "image": "assets/images/muscle_brachioradialis.png"}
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
          "LATIHAN BICEP",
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
        itemCount: bicepExercises.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          thickness: 1, height: 1, indent: 20, endIndent: 20, 
        ),
        itemBuilder: (context, index) {
          final exercise = bicepExercises[index];
          return _buildExerciseTile(context, exerciseData: exercise);
        },
      ),
    );
  }

  Widget _buildExerciseTile(BuildContext context, {required Map<String, dynamic> exerciseData}) {
    return InkWell(
      onTap: () {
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
            Icon(Icons.chevron_right, color: primaryBlue, size: 24),
          ],
        ),
      ),
    );
  }
}