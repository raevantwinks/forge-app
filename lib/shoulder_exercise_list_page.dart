import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_ray/exercise_detail_page.dart';

class ShoulderExerciseListPage extends StatelessWidget {
  const ShoulderExerciseListPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // DATABASE GERAKAN SHOULDER (6 Gerakan Lengkap)
    // =====================================================================
    final List<Map<String, dynamic>> shoulderExercises = [
      // 1. CABLE FACE PULLS
      {
        "title": "Cable Face Pulls",
        "target": "Bahu Belakang",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_shoulder1.png",
        "video": "assets/videos/cable_face_pulls.mp4",
        "toolName": "Cable Machine (Rope)",
        "toolImagePath": "assets/images/rope_attachment_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu menarik tali ke arah dahi/wajah.",
          "Tarik napas saat kamu meluruskan tangan kembali ke depan secara perlahan."
        ],
        "formSteps": [
          "Atur katrol kabel setinggi mata atau sedikit lebih tinggi.",
          "Gunakan alat bantu tali (rope attachment).",
          "Pegang ujung tali dengan posisi ibu jari menghadap ke belakang (neutral/overhand grip).",
          "Mundur satu langkah hingga kabel menegang, berdiri tegak dengan satu kaki sedikit di depan untuk keseimbangan.",
          "Tarik tali ke arah dahi atau telinga sambil merentangkan kedua ujung tali ke luar.",
          "Pastikan posisi siku selalu lebih tinggi dari pergelangan tangan di akhir gerakan (seperti pose double biceps).",
          "Tahan 1 detik di posisi belakang dan jepit tulang belikatmu sekuat mungkin.",
          "Kembalikan beban secara perlahan dan rasakan regangan di bagian belakang bahu."
        ],
        "primaryMuscles": [
          {"name": "Bahu Belakang (Rear Delt)", "percent": "50% - 55%", "image": "assets/images/muscle_rear_delt.png"}
        ],
        "secondaryMuscles": [
          {"name": "Trapesium Tengah & Atas", "percent": "30%", "image": "assets/images/muscle_upper_traps.png"},
          {"name": "Rotator Cuff", "percent": "15% - 20%", "image": "assets/images/muscle_rotator_cuff.png"}
        ]
      },
      // 2. DUMBBELL LATERAL RAISE
      {
        "title": "Dumbbell Lateral Raise",
        "target": "Bahu Samping",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_shoulder2.png",
        "video": "assets/videos/dumbbell_lateral_raise.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu mengangkat dumbbell ke samping hingga setinggi bahu.",
          "Tarik napas saat kamu menurunkan dumbbell kembali ke posisi awal secara perlahan."
        ],
        "formSteps": [
          "Berdiri tegak dengan sepasang dumbbell di samping paha, telapak tangan menghadap ke dalam.",
          "Tekuk siku sedikit (jangan dikunci lurus) dan condongkan tubuh sedikit saja ke depan.",
          "Angkat dumbbell ke arah samping hingga posisi tangan sejajar dengan bahu.",
          "Penting: Pastikan posisi siku selalu sedikit lebih tinggi atau sejajar dengan pergelangan tangan.",
          "Bayangkan kamu sedang mencoba menyentuh dinding di kanan dan kirimu dengan dumbbell.",
          "Tahan 1 detik di posisi atas untuk merasakan kontraksi maksimal pada bahu samping.",
          "Turunkan dumbbell secara perlahan dan terkontrol (jangan biarkan jatuh bebas).",
          "Jaga leher tetap rileks; jangan mengangkat bahu ke arah telinga (shrugging)."
        ],
        "primaryMuscles": [
          {"name": "Bahu Samping (Lateral Delt)", "percent": "75% - 80%", "image": "assets/images/muscle_lateral_delt.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Depan", "percent": "10%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Bahu Belakang", "percent": "5%", "image": "assets/images/muscle_rear_delt.png"},
          {"name": "Trapesium Atas", "percent": "5%", "image": "assets/images/muscle_upper_traps.png"}
        ]
      },
      // 3. DUMBBELL SHOULDER PRESS
      {
        "title": "Dumbbell Shoulder Press (opt)",
        "target": "Bahu Depan",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_shoulder3.png",
        "video": "assets/videos/dumbbell_shoulder_press.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu mendorong dumbbell ke atas hingga lengan lurus.",
          "Tarik napas saat kamu menurunkan dumbbell kembali ke posisi awal di samping telinga."
        ],
        "formSteps": [
          "Duduk tegak di bangku dengan sandaran punggung yang kokoh.",
          "Pegang dumbbell setinggi telinga dengan telapak tangan menghadap ke depan (overhand grip).",
          "Pastikan posisi siku berada sedikit di depan garis bahu (bukan terbuka lebar ke samping) untuk keamanan sendi.",
          "Dorong dumbbell ke atas hingga lengan hampir lurus sepenuhnya di atas kepala.",
          "Jangan membenturkan kedua dumbbell di atas; jaga agar tetap sejajar bahu.",
          "Turunkan dumbbell secara perlahan dan terkontrol hingga sejajar dengan telinga atau dagu.",
          "Jaga agar punggung tetap menempel pada sandaran kursi; jangan melengkungkan pinggang saat mendorong beban berat."
        ],
        "primaryMuscles": [
          {"name": "Bahu Depan (Anterior Delt)", "percent": "60% - 65%", "image": "assets/images/muscle_front_delt.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Samping", "percent": "20%", "image": "assets/images/muscle_lateral_delt.png"},
          {"name": "Trisep", "percent": "10%", "image": "assets/images/muscle_tricep.png"},
          {"name": "Dada Atas & Traps", "percent": "5% - 10%", "image": "assets/images/muscle_upper_chest.png"}
        ]
      },
      // 4. ARNOLD PRESS
      {
        "title": "Arnold Press",
        "target": "Bahu Depan dan Samping",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_shoulder4.png",
        "video": "assets/videos/arnold_press.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu mendorong dumbbell ke atas sambil memutar pergelangan tangan.",
          "Tarik napas saat kamu menurunkan dumbbell kembali ke depan wajah secara perlahan."
        ],
        "formSteps": [
          "Duduk tegak di bangku dengan sandaran punggung yang kokoh.",
          "Pegang sepasang dumbbell di depan bahu dengan posisi telapak tangan menghadap ke arah wajah (supinated grip).",
          "Dorong dumbbell ke atas sambil memutar pergelangan tangan secara perlahan.",
          "Di posisi atas (lengan lurus), telapak tangan harus menghadap ke depan (pronated grip).",
          "Jangan membenturkan kedua dumbbell di atas; jaga jarak sedikit agar otot tetap tegang.",
          "Turunkan dumbbell secara perlahan sambil memutar kembali tangan ke posisi awal (telapak tangan menghadap wajah).",
          "Jaga agar punggung tetap menempel pada sandaran kursi selama melakukan gerakan."
        ],
        "primaryMuscles": [
          {"name": "Bahu Depan (Anterior Delt)", "percent": "50%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Bahu Samping", "percent": "30%", "image": "assets/images/muscle_lateral_delt.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Belakang", "percent": "10%", "image": "assets/images/muscle_rear_delt.png"},
          {"name": "Trisep", "percent": "5%", "image": "assets/images/muscle_tricep.png"},
          {"name": "Trapesium Atas", "percent": "5%", "image": "assets/images/muscle_upper_traps.png"}
        ]
      },
      // 5. REAR DELT FLY
      {
        "title": "Rear Delt Fly",
        "target": "Bahu Belakang",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_shoulder5.png",
        "video": "assets/videos/rear_delt_fly.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu merentangkan tangan ke samping (posisi terbang).",
          "Tarik napas saat kamu menurunkan dumbbell kembali ke bawah secara perlahan."
        ],
        "formSteps": [
          "Duduk di ujung bangku (bench) atau berdiri dengan posisi badan membungkuk (punggung hampir sejajar lantai).",
          "Pegang sepasang dumbbell dengan posisi telapak tangan saling berhadapan.",
          "Jaga punggung tetap lurus dan kunci otot inti (core).",
          "Rentangkan kedua tangan ke arah samping hingga sejajar dengan bahu.",
          "Penting: Tekuk sedikit siku kamu (jangan dikunci lurus) dan bayangkan kamu sedang mencoba menyentuh dinding di sampingmu.",
          "Tahan 1 detik di posisi atas dan remas otot bahu belakangmu sekuat mungkin.",
          "Turunkan dumbbell secara perlahan dan terkontrol ke posisi semula.",
          "Jaga agar leher tetap netral (melihat ke bawah) agar tidak terjadi ketegangan pada leher."
        ],
        "primaryMuscles": [
          {"name": "Bahu Belakang (Rear Delt)", "percent": "70% - 75%", "image": "assets/images/muscle_rear_delt.png"}
        ],
        "secondaryMuscles": [
          {"name": "Traps Tengah & Bawah", "percent": "15%", "image": "assets/images/muscle_mid_back.png"},
          {"name": "Rhomboids", "percent": "10%", "image": "assets/images/muscle_mid_back.png"},
          {"name": "Infraspinatus", "percent": "5%", "image": "assets/images/muscle_infraspinatus.png"}
        ]
      },
      // 6. PLATE FRONT RAISE
      {
        "title": "Plate Front Raise",
        "target": "Bahu Depan",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_shoulder6.png",
        "video": "assets/videos/plate_front_raise.mp4",
        "toolName": "Weight Plate",
        "toolImagePath": "assets/images/weight_plate_tool.png",
        "breathingSteps": [
          "Buang napas saat kamu mengangkat plate ke depan hingga setinggi mata.",
          "Tarik napas saat kamu menurunkan plate kembali ke posisi awal secara perlahan."
        ],
        "formSteps": [
          "Berdiri tegak dengan kaki selebar bahu dan kunci otot perut (core).",
          "Pegang plate di kedua sisi (posisi jam 3 dan jam 9) di depan paha.",
          "Jaga lengan tetap lurus dengan sedikit tekukan pada siku agar sendi tidak terkunci.",
          "Angkat plate ke depan secara terkontrol hingga setinggi mata atau sedikit di atas bahu.",
          "Tahan 1 detik di posisi atas dan rasakan tekanan maksimal pada bahu depan.",
          "Turunkan plate secara perlahan (jangan biarkan jatuh bebas) ke posisi semula.",
          "Jaga punggung tetap tegak; hindari mengayunkan tubuh ke depan-belakang untuk membantu angkatan.",
          "Fokuskan kekuatan pada bahu, bukan pada leher atau pergelangan tangan."
        ],
        "primaryMuscles": [
          {"name": "Bahu Depan (Anterior Delt)", "percent": "75% - 80%", "image": "assets/images/muscle_front_delt.png"}
        ],
        "secondaryMuscles": [
          {"name": "Dada Atas", "percent": "15%", "image": "assets/images/muscle_upper_chest.png"},
          {"name": "Serratus Anterior", "percent": "5%", "image": "assets/images/muscle_serratus.png"},
          {"name": "Trapesium Atas", "percent": "5%", "image": "assets/images/muscle_upper_traps.png"}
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
          "LATIHAN SHOULDER",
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
        itemCount: shoulderExercises.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          thickness: 1, height: 1, indent: 20, endIndent: 20, 
        ),
        itemBuilder: (context, index) {
          final exercise = shoulderExercises[index];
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