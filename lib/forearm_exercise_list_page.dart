import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_ray/exercise_detail_page.dart';

class ForearmExerciseListPage extends StatelessWidget {
  const ForearmExerciseListPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // DATABASE GERAKAN FOREARM (4 Gerakan Lengkap)
    // =====================================================================
    final List<Map<String, dynamic>> forearmExercises = [
      // 1. DUMBBELL WRIST CURLS
      {
        "title": "Dumbbell Wrist Curls",
        "target": "Lengan Bawah Dalam",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_forearm1.png",
        "video": "assets/videos/dumbbell_wrist_curls.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat menurunkan dumbbell ke bawah (posisi meregang).",
          "Buang napas saat menekuk pergelangan tangan ke arah atas (posisi kontraksi)."
        ],
        "formSteps": [
          "Duduk di ujung bangku (bench), letakkan kedua lengan bawah di atas paha dengan pergelangan tangan menggantung di ujung lutut.",
          "Pegang dumbbell dengan posisi telapak tangan menghadap ke atas (supinasi).",
          "Turunkan dumbbell perlahan hingga otot lengan bawah bagian dalam terasa meregang maksimal (kamu bisa membiarkan dumbbell sedikit bergulir ke ujung jari).",
          "Tekuk pergelangan tangan ke arah atas setinggi mungkin hanya menggunakan kekuatan otot lengan bawah.",
          "Tahan selama 1 detik di posisi atas dan remas otot lengan bawah sekuat tenaga.",
          "Kembalikan pergelangan tangan ke posisi awal secara perlahan dan terkontrol.",
          "Pastikan seluruh bagian lengan bawah tetap menempel pada paha selama gerakan berlangsung.",
          "Jangan menggunakan bantuan gerakan bahu atau siku untuk mengangkat beban."
        ],
        "primaryMuscles": [
          {"name": "Lengan Bawah Dalam", "percent": "75% - 80%", "image": "assets/images/muscle_wrist_flexors.png"}
        ],
        "secondaryMuscles": [
          {"name": "Otot Jari (Grip)", "percent": "15% - 20%", "image": "assets/images/muscle_finger_muscles.png"},
          {"name": "Brakioradialis", "percent": "5%", "image": "assets/images/muscle_brachioradialis.png"}
        ]
      },
      // 2. DUMBBELL REVERSE CURL
      {
        "title": "Dumbbell Reverse Curl",
        "target": "Lengan Bawah Atas",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_forearm2.png",
        "video": "assets/videos/dumbbell_reverse_curl.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan dumbbell ke posisi awal secara perlahan.",
          "Buang napas kuat-kuat saat kamu mengangkat dumbbell ke arah bahu."
        ],
        "formSteps": [
          "Berdiri tegak dengan sepasang dumbbell di depan paha.",
          "Pegang dumbbell dengan posisi telapak tangan menghadap ke bawah (pronasi).",
          "Kunci posisi siku agar tetap menempel rapat di samping rusuk selama gerakan.",
          "Angkat dumbbell ke arah bahu dengan hanya menggerakkan lengan bawah.",
          "Tahan 1 detik di posisi puncak dan remas otot lengan bawah bagian atas sekuat tenaga.",
          "Turunkan dumbbell secara sangat perlahan untuk menjaga tekanan pada otot.",
          "Pastikan pergelangan tangan tetap lurus dan tidak \"menekuk\" saat beban naik.",
          "Hindari mengayunkan badan atau menggunakan bahu untuk membantu mengangkat beban."
        ],
        "primaryMuscles": [
          {"name": "Brakioradialis", "percent": "65% - 70%", "image": "assets/images/muscle_brachioradialis.png"}
        ],
        "secondaryMuscles": [
          {"name": "Brakialis", "percent": "20% - 25%", "image": "assets/images/muscle_brachialis.png"},
          {"name": "Bisep", "percent": "10% - 15%", "image": "assets/images/muscle_bicep_overall.png"}
        ]
      },
      // 3. DUMBBELL WRIST EXTENSION
      {
        "title": "Dumbbell Wrist Extension",
        "target": "Lengan Bawah Luar",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_forearm3.png",
        "video": "assets/videos/dumbbell_wrist_extension.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat menurunkan dumbbell ke bawah (posisi meregang).",
          "Buang napas saat menekuk pergelangan tangan ke arah atas (posisi kontraksi)."
        ],
        "formSteps": [
          "Duduk di ujung bangku (bench), letakkan kedua lengan bawah di atas paha dengan posisi telapak tangan menghadap ke bawah (pronasi).",
          "Pegang dumbbell dengan posisi pergelangan tangan menggantung bebas di ujung lutut.",
          "Tekuk pergelangan tangan ke arah atas (menuju langit-langit) setinggi mungkin yang kamu bisa.",
          "Tahan selama 1 detik di posisi puncak untuk merasakan \"gigitan\" di bagian luar lengan bawah.",
          "Turunkan dumbbell kembali ke posisi awal secara perlahan dan sangat terkontrol.",
          "Pastikan lengan bawah tetap menempel rapat pada paha selama gerakan; jangan biarkan siku atau bahu ikut membantu mengangkat beban.",
          "Jaga agar gerakan tetap halus dan tidak menghentak pergelangan tangan secara tiba-tiba.",
          "Pastikan bahu tetap rileks dan tidak terangkat ke arah telinga saat beban mulai terasa berat."
        ],
        "primaryMuscles": [
          {"name": "Lengan Bawah Luar", "percent": "75% - 80%", "image": "assets/images/muscle_wrist_extensors.png"}
        ],
        "secondaryMuscles": [
          {"name": "Brakioradialis", "percent": "15% - 20%", "image": "assets/images/muscle_brachioradialis.png"},
          {"name": "Otot Jari (Grip)", "percent": "5%", "image": "assets/images/muscle_finger_muscles.png"}
        ]
      },
      // 4. DUMBBELL HAMMER CURLS
      {
        "title": "Dumbbell Hammer Curls",
        "target": "Lengan Bawah & Brakialis",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_forearm4.png",
        "video": "assets/videos/dumbbell_hammer_curls.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan dumbbell ke posisi awal secara perlahan.",
          "Buang napas kuat-kuat saat kamu mengangkat dumbbell ke arah bahu."
        ],
        "formSteps": [
          "Berdiri tegak dengan sepasang dumbbell di samping paha.",
          "Pegang dumbbell dengan posisi telapak tangan saling berhadapan (neutral grip), seperti memegang palu.",
          "Jaga posisi siku agar tetap menempel rapat di samping badan selama gerakan berlangsung.",
          "Angkat dumbbell ke arah bahu tanpa memutar pergelangan tangan sama sekali.",
          "Tahan 1 detik di posisi puncak dan remas otot lengan bawah serta bisep sekuat tenaga.",
          "Kembalikan dumbbell ke posisi awal secara perlahan dan terkontrol untuk menjaga tekanan otot.",
          "Pastikan tubuh tetap stabil; jangan mengayunkan pinggang untuk membantu mengangkat beban.",
          "Jaga bahu tetap rileks dan jangan biarkan bahu ikut terangkat saat repetisi mulai terasa berat."
        ],
        "primaryMuscles": [
          {"name": "Brakioradialis", "percent": "40% - 45%", "image": "assets/images/muscle_brachioradialis.png"},
          {"name": "Brakialis", "percent": "35% - 40%", "image": "assets/images/muscle_brachialis.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bisep Luar", "percent": "15% - 20%", "image": "assets/images/muscle_bicep_long.png"},
          {"name": "Otot Jari (Grip)", "percent": "5%", "image": "assets/images/muscle_finger_muscles.png"}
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
          "LATIHAN FOREARM",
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
        itemCount: forearmExercises.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          thickness: 1, height: 1, indent: 20, endIndent: 20, 
        ),
        itemBuilder: (context, index) {
          final exercise = forearmExercises[index];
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