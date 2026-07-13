import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_ray/exercise_detail_page.dart';

class BackExerciseListPage extends StatelessWidget {
  const BackExerciseListPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // DATABASE GERAKAN BACK (8 Gerakan Lengkap)
    // =====================================================================
    final List<Map<String, dynamic>> backExercises = [
      // 1. WIDE GRIP LAT PULLDOWN
      {
        "title": "Wide Grip Lat Pulldown",
        "target": "Sayap Bagian Atas",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_back1.png",
        "video": "assets/videos/wide_grip_lat_pulldown.mp4",
        "toolName": "Lat Pulldown Machine (Long Bar)",
        "toolImagePath": "assets/images/lat_pulldown_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik bar ke bawah menuju dada bagian atas.",
          "Tarik napas saat kamu melepaskan bar kembali ke posisi atas secara perlahan."
        ],
        "formSteps": [
          "Genggam long bar dengan posisi telapak tangan menghadap ke depan (overhand grip).",
          "Gunakan lebar pegangan yang jauh lebih lebar dari bahu (di bagian bar yang melengkung).",
          "Duduk tegak dengan paha terkunci rapat di bawah bantalan mesin.",
          "Tarik bar ke arah dada bagian atas, bukan ke belakang leher.",
          "Fokuskan gerakan dengan menarik siku ke arah bawah dan belakang.",
          "Tahan 1 detik di posisi bawah untuk merasakan remasan maksimal pada otot sayap.",
          "Lepaskan bar ke atas secara perlahan hingga lengan lurus sepenuhnya (posisi meregang).",
          "Jaga tubuh tetap stabil; hindari mengayunkan badan ke depan-belakang untuk mencari momentum."
        ],
        "primaryMuscles": [
          {"name": "Sayap Luar (Outer Lats)", "percent": "70% - 75%", "image": "assets/images/muscle_lats_outer.png"},
          {"name": "Teres Major", "percent": "10%", "image": "assets/images/muscle_teres_major.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Belakang", "percent": "10%", "image": "assets/images/muscle_rear_delt.png"},
          {"name": "Bisep", "percent": "5%", "image": "assets/images/muscle_bicep.png"}
        ]
      },
      // 2. REVERSE GRIP LAT PULLDOWN (OPT)
      {
        "title": "Reverse Grip Lat Pulldown (opt)",
        "target": "Sayap Bagian Bawah",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_back2.png",
        "video": "assets/videos/reverse_grip_lat_pulldown.mp4",
        "toolName": "Lat Pulldown Machine (Long Bar)",
        "toolImagePath": "assets/images/lat_pulldown_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik bar ke bawah menuju dada.",
          "Tarik napas saat kamu meluruskan tangan kembali ke posisi atas secara perlahan."
        ],
        "formSteps": [
          "Genggam long bar dengan posisi telapak tangan menghadap ke arah wajahmu (underhand/reverse grip).",
          "Gunakan lebar pegangan selebar bahu (jangan terlalu lebar agar pergelangan tangan nyaman).",
          "Duduk tegak dengan paha terkunci rapat di bawah bantalan mesin.",
          "Tarik bar ke arah dada bagian atas sambil membusungkan dada.",
          "Jaga agar posisi siku tetap rapat dan mengarah ke depan tubuh (jangan dibuka ke samping).",
          "Tahan 1 detik di posisi bawah dan rasakan remasan kuat pada otot sayap bagian bawah.",
          "Kembalikan bar ke atas secara perlahan hingga otot punggung terasa tertarik maksimal.",
          "Jaga agar bahu tetap rileks dan tidak naik ke arah telinga saat beban kembali ke atas."
        ],
        "primaryMuscles": [
          {"name": "Sayap Bawah (Lower Lats)", "percent": "65%", "image": "assets/images/muscle_lats_lower.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bisep", "percent": "25%", "image": "assets/images/muscle_bicep.png"},
          {"name": "Punggung Tengah", "percent": "5%", "image": "assets/images/muscle_mid_back.png"},
          {"name": "Bahu Belakang", "percent": "5%", "image": "assets/images/muscle_rear_delt.png"}
        ]
      },
      // 3. SEATED CABLE ROW
      {
        "title": "Seated Cable Row",
        "target": "Punggung Tengah dan Sayap",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_back3.png",
        "video": "assets/videos/seated_cable_row.mp4",
        "toolName": "Seated Cable Row (V-Bar)",
        "toolImagePath": "assets/images/seated_row_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik beban ke arah perut bagian bawah.",
          "Tarik napas saat kamu meluruskan tangan kembali ke depan secara perlahan."
        ],
        "formSteps": [
          "Duduk di mesin rowing dengan telapak kaki menapak pada tumpuan (lutut sedikit ditekuk).",
          "Pegang V-bar (segitiga), duduk tegak, busungkan dada, dan kunci otot perut.",
          "Tarik handle ke arah perut bagian bawah atau pusar.",
          "Saat menarik, jepit tulang belikat ke arah tengah (bayangkan menjepit koin di punggung).",
          "Jaga agar siku tetap rapat di samping tubuh dan jangan melebar ke samping.",
          "Tahan 1 detik di posisi tarikan maksimal untuk merasakan kontraksi punggung tengah.",
          "Kembalikan beban ke depan secara perlahan hingga otot punggung terasa meregang.",
          "Penting: Jaga punggung tetap tegak; hindari mengayunkan badan ke depan-belakang."
        ],
        "primaryMuscles": [
          {"name": "Punggung Tengah", "percent": "50% - 55%", "image": "assets/images/muscle_mid_back.png"},
          {"name": "Otot Sayap", "percent": "35%", "image": "assets/images/muscle_lats_overall.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bisep", "percent": "10%", "image": "assets/images/muscle_bicep.png"},
          {"name": "Bahu Belakang", "percent": "5%", "image": "assets/images/muscle_rear_delt.png"},
          {"name": "Punggung Bawah", "percent": "5%", "image": "assets/images/muscle_lower_back.png"}
        ]
      },
      // 4. NARROW GRIP
      {
        "title": "Narrow Grip (opt)",
        "target": "Punggung Bawah dan Bisep",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_back4.png",
        "video": "assets/videos/narrow_grip_pulldown.mp4",
        "toolName": "Lat Pulldown (V-Bar/Close-Grip)",
        "toolImagePath": "assets/images/lat_pulldown_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik handle ke bawah menuju dada bagian bawah.",
          "Tarik napas saat kamu meluruskan tangan kembali ke atas secara perlahan."
        ],
        "formSteps": [
          "Gunakan alat bantu V-Bar (pegangan segitiga) pada mesin lat pulldown.",
          "Duduk tegak dengan paha terkunci rapat di bawah bantalan mesin.",
          "Pegang handle dengan posisi telapak tangan saling berhadapan (neutral grip).",
          "Tarik handle ke arah dada bagian bawah sambil membusungkan dada dan sedikit menyandarkan tubuh ke belakang.",
          "Fokuskan gerakan dengan menarik siku rapat ke arah samping tubuh.",
          "Tahan 1 detik di posisi bawah dan remas otot sayap bagian bawahmu.",
          "Kembalikan tangan ke atas secara perlahan (jangan disentak) hingga otot punggung terasa meregang maksimal.",
          "Jaga agar bahu tetap di bawah; jangan biarkan bahu ikut naik ke telinga saat beban kembali ke atas."
        ],
        "primaryMuscles": [
          {"name": "Sayap Bawah (Lower Lats)", "percent": "60%", "image": "assets/images/muscle_lats_lower.png"},
          {"name": "Bisep", "percent": "30%", "image": "assets/images/muscle_bicep.png"}
        ],
        "secondaryMuscles": [
          {"name": "Punggung Tengah", "percent": "5%", "image": "assets/images/muscle_mid_back.png"},
          {"name": "Bahu Belakang", "percent": "5%", "image": "assets/images/muscle_rear_delt.png"}
        ]
      },
      // 5. MEDIUM GRIP
      {
        "title": "Medium Grip (opt)",
        "target": "Punggung Tengah dan Atas",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_back5.png",
        "video": "assets/videos/medium_grip_pulldown.mp4",
        "toolName": "Lat Pulldown Machine (Long Bar)",
        "toolImagePath": "assets/images/lat_pulldown_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik bar ke bawah menuju dada bagian atas.",
          "Tarik napas saat kamu meluruskan tangan kembali ke atas secara perlahan."
        ],
        "formSteps": [
          "Genggam long bar dengan posisi telapak tangan menghadap ke depan (overhand grip).",
          "Gunakan lebar pegangan selebar bahu atau sedikit lebih lebar sedikit (di bagian awal lengkungan bar).",
          "Duduk tegak dengan paha terkunci rapat di bawah bantalan mesin.",
          "Tarik bar ke arah dada bagian atas sambil membusungkan dada ke arah beban.",
          "Fokuskan gerakan dengan menarik siku lurus ke bawah menuju lantai.",
          "Tahan 1 detik di posisi bawah untuk merasakan kontraksi yang merata pada seluruh otot punggung.",
          "Lepaskan bar ke atas secara terkontrol (jangan disentak) hingga lengan lurus sepenuhnya.",
          "Jaga agar punggung tetap tegak dan hindari mengayunkan badan terlalu jauh ke belakang."
        ],
        "primaryMuscles": [
          {"name": "Otot Sayap (Overall)", "percent": "65% - 70%", "image": "assets/images/muscle_lats_overall.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bisep", "percent": "15% - 20%", "image": "assets/images/muscle_bicep.png"},
          {"name": "Punggung Tengah", "percent": "10%", "image": "assets/images/muscle_mid_back.png"},
          {"name": "Bahu Belakang", "percent": "5%", "image": "assets/images/muscle_rear_delt.png"}
        ]
      },
      // 6. WIDE GRIP
      {
        "title": "Wide Grip",
        "target": "Punggung Atas",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_back6.png",
        "video": "assets/videos/wide_grip_pulldown_2.mp4",
        "toolName": "Lat Pulldown Machine (Long Bar)",
        "toolImagePath": "assets/images/lat_pulldown_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik bar ke bawah menuju dada bagian atas.",
          "Tarik napas saat kamu melepaskan bar kembali ke atas secara perlahan."
        ],
        "formSteps": [
          "Genggam long bar dengan posisi telapak tangan menghadap ke depan (overhand grip).",
          "Gunakan lebar pegangan yang jauh lebih lebar dari bahu (biasanya di bagian bar yang mulai melengkung).",
          "Duduk tegak dengan paha terkunci rapat di bawah bantalan mesin.",
          "Busungkan dada dan tarik bar ke arah dada bagian atas (bukan ke belakang leher).",
          "Fokuskan gerakan dengan menarik siku ke arah bawah dan sedikit ke belakang.",
          "Tahan 1 detik di posisi bawah untuk merasakan kontraksi maksimal pada otot sayap.",
          "Lepaskan bar ke atas secara perlahan (3 detik) hingga lengan lurus sepenuhnya.",
          "Jaga agar tubuh tetap stabil; hindari mengayunkan badan ke depan-belakang untuk mencari momentum."
        ],
        "primaryMuscles": [
          {"name": "Sayap Luar (Outer Lats)", "percent": "75%", "image": "assets/images/muscle_lats_outer.png"}
        ],
        "secondaryMuscles": [
          {"name": "Teres Major", "percent": "15%", "image": "assets/images/muscle_teres_major.png"},
          {"name": "Bahu Belakang", "percent": "5%", "image": "assets/images/muscle_rear_delt.png"},
          {"name": "Bisep", "percent": "5%", "image": "assets/images/muscle_bicep.png"}
        ]
      },
      // 7. SINGLE-ARM LAT PULLDOWN
      {
        "title": "Single-Arm Lat Pulldown",
        "target": "Sayap Bagian Bawah",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_back7.png",
        "video": "assets/videos/single_arm_lat_pulldown.mp4",
        "toolName": "Lat Pulldown Machine (D-Handle)",
        "toolImagePath": "assets/images/d_handle_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik handle ke bawah menuju arah pinggul.",
          "Tarik napas saat kamu melepaskan handle kembali ke atas secara perlahan."
        ],
        "formSteps": [
          "Gunakan pegangan D-Handle (pegangan satu tangan) pada mesin lat pulldown.",
          "Duduk tegak atau sedikit menyamping, dan kunci posisi paha di bawah bantalan.",
          "Pegang handle dengan posisi telapak tangan menghadap ke dalam (neutral grip).",
          "Tarik beban ke bawah dengan fokus mengarahkan siku menuju pinggul samping.",
          "Miringkan sedikit tubuh ke arah otot yang sedang dilatih untuk mendapatkan kontraksi maksimal.",
          "Tahan 1 detik di posisi bawah dan remas otot sayapmu sekuat mungkin.",
          "Kembalikan tangan ke atas secara perlahan hingga otot sayap terasa meregang sepenuhnya.",
          "Jaga agar tubuh tidak berputar (twist); gunakan otot perut untuk menjaga badan tetap stabil."
        ],
        "primaryMuscles": [
          {"name": "Otot Sayap (Overall)", "percent": "75% - 80%", "image": "assets/images/muscle_lats_overall.png"}
        ],
        "secondaryMuscles": [
          {"name": "Otot Inti (Core)", "percent": "10%", "image": "assets/images/muscle_core.png"},
          {"name": "Bisep", "percent": "10%", "image": "assets/images/muscle_bicep.png"},
          {"name": "Bahu Belakang", "percent": "5%", "image": "assets/images/muscle_rear_delt.png"}
        ]
      },
      // 8. BARBELL BACK ROW
      {
        "title": "Barbell Back Row",
        "target": "Punggung Tengah dan Otot Sayap",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_back8.png",
        "video": "assets/videos/barbell_back_row.mp4",
        "toolName": "Barbell (dan Weight Plates)",
        "toolImagePath": "assets/images/barbell_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik beban ke arah perut bagian atas/pusar.",
          "Tarik napas saat kamu menurunkan beban kembali ke posisi awal secara perlahan."
        ],
        "formSteps": [
          "Berdiri tegak dengan kaki selebar bahu, letakkan barbell di depanmu.",
          "Genggam barbell dengan posisi telapak tangan menghadap ke bawah (overhand grip) sedikit lebih lebar dari bahu.",
          "Tekuk lutut sedikit dan dorong pinggul ke belakang hingga punggung hampir sejajar dengan lantai (jaga punggung tetap lurus/datar, jangan membungkuk).",
          "Tarik barbell ke arah perut bagian atas/pusar dengan fokus mengarahkan siku ke belakang.",
          "Jepit tulang belikatmu sekuat mungkin di posisi atas.",
          "Turunkan barbell secara perlahan dan terkontrol hingga lengan lurus sepenuhnya (rasakan tarikan di otot punggung).",
          "Jaga agar kepala tetap netral (melihat sedikit ke depan bawah) agar leher tidak tegang."
        ],
        "primaryMuscles": [
          {"name": "Punggung Tengah", "percent": "45% - 50%", "image": "assets/images/muscle_mid_back.png"},
          {"name": "Otot Sayap", "percent": "30%", "image": "assets/images/muscle_lats_overall.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Belakang", "percent": "10%", "image": "assets/images/muscle_rear_delt.png"},
          {"name": "Bisep", "percent": "5%", "image": "assets/images/muscle_bicep.png"},
          {"name": "Punggung Bawah", "percent": "5%", "image": "assets/images/muscle_lower_back.png"}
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
          "LATIHAN BACK",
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
        itemCount: backExercises.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          thickness: 1, height: 1, indent: 20, endIndent: 20, 
        ),
        itemBuilder: (context, index) {
          final exercise = backExercises[index];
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