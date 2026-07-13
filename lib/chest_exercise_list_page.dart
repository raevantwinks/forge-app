import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:gym_ray/exercise_detail_page.dart';

class ChestExerciseListPage extends StatelessWidget {
  const ChestExerciseListPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // DATABASE GERAKAN CHEST DAY (Lengkap dengan Tutorial, Alat, dan Otot)
    // =====================================================================
    final List<Map<String, dynamic>> chestExercises = [
      // 1. INCLINE DUMBBELL PRESS
      {
        "title": "Incline Dumbbell Press",
        "target": "Dada Bagian Atas",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_chest1.png",
        "video": "assets/videos/incline_dumbbell_press.mp4",
        "toolName": "Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik Napas saat kamu menurunkan dumbbell ke arah dada.",
          "Buang Napas saat kamu mendorong dumbbell ke atas hingga lengan lurus."
        ],
        "formSteps": [
          "Atur bangku di kemiringan 30-45 derajat.",
          "Pegang dumbbell dengan pegangan pronasi (telapak tangan menghadap ke depan).",
          "Turunkan dumbbell secara perlahan sampai sejajar dada atas, lalu dorong kembali.",
          "Dorong dumbbell ke atas dengan menggunakan kekuatan otot dada, bukan lengan.",
          "Jaga agar siku tetap terbuka ke samping saat menurunkan dumbbell.",
          "Jangan mengunci siku saat dumbbell berada di posisi atas."
        ],
        "primaryMuscles": [
          {"name": "Dada Atas", "percent": "45% - 50%", "image": "assets/images/muscle_upper_chest.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Depan", "percent": "25% - 30%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Trisep", "percent": "10%", "image": "assets/images/muscle_tricep.png"}
        ]
      },
      // 2. INCLINE BENCH PRESS
      {
        "title": "Incline Bench Press (opt)",
        "target": "Dada Bagian Atas",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_chest2.png",
        "video": "assets/videos/incline_bench_press.mp4",
        "toolName": "Barbell / Smith Machine",
        "toolImagePath": "assets/images/barbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat menurunkan barbell ke arah dada atas.",
          "Buang napas saat mendorong barbell ke atas hingga lengan lurus."
        ],
        "formSteps": [
          "Atur kemiringan bangku di 30–45 derajat.",
          "Berbaring dengan posisi chest up dan belikat menjepit ke belakang.",
          "Pegang barbell dengan lebar sedikit melebihi lebar bahu.",
          "Lepas barbell dari rak dan posisikan sejajar di atas dada atas.",
          "Turunkan barbell perlahan hingga hampir menyentuh dada.",
          "Jaga posisi siku agar tidak terbuka 90 derajat (arahkan sedikit ke dalam).",
          "Dorong barbell ke atas dengan kuat dan terkontrol.",
          "Hindari mengunci siku terlalu keras di posisi atas.",
          "Jaga kaki tetap menapak kokoh di lantai selama gerakan."
        ],
        "primaryMuscles": [
          {"name": "Dada Atas", "percent": "40% - 45%", "image": "assets/images/muscle_upper_chest.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Depan", "percent": "25% - 30%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Trisep", "percent": "20% - 25%", "image": "assets/images/muscle_tricep.png"},
          {"name": "Dada Tengah", "percent": "10%", "image": "assets/images/muscle_mid_chest.png"}
        ]
      },
      // 3. DUMBBELL BENCH PRESS
      {
        "title": "Dumbbell Bench Press",
        "target": "Dada Bagian Tengah",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_chest3.png",
        "video": "assets/videos/dumbbell_bench_press.mp4",
        "toolName": "Sepasang Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan dumbbell ke arah samping dada.",
          "Buang napas saat kamu mendorong dumbbell ke atas hingga lengan lurus."
        ],
        "formSteps": [
          "Berbaring telentang di bangku datar (flat bench).",
          "Posisikan kaki menapak kokoh di lantai.",
          "Busungkan dada dan jepit tulang belikat ke belakang.",
          "Mulai dengan dumbbell di atas dada, lengan lurus.",
          "Turunkan dumbbell perlahan hingga sejajar dengan dada.",
          "Jaga posisi siku sekitar 45-60 derajat dari tubuh (jangan terbuka 90 derajat).",
          "Dorong kembali dumbbell ke atas secara terkontrol.",
          "Hindari membenturkan kedua dumbbell di posisi atas.",
          "Jaga kepala tetap menempel pada bangku selama gerakan."
        ],
        "primaryMuscles": [
          {"name": "Dada Tengah", "percent": "50% - 60%", "image": "assets/images/muscle_mid_chest.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Depan", "percent": "20% - 25%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Trisep", "percent": "15% - 20%", "image": "assets/images/muscle_tricep.png"},
          {"name": "Dada Atas", "percent": "5%", "image": "assets/images/muscle_upper_chest.png"}
        ]
      },
      // 4. FLAT BENCH PRESS
      {
        "title": "Flat Bench Press (opt)",
        "target": "Dada Keseluruhan",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_chest4.png",
        "video": "assets/videos/flat_bench_press.mp4",
        "toolName": "Barbell / Smith Machine",
        "toolImagePath": "assets/images/barbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan barbell ke arah dada.",
          "Buang napas saat kamu mendorong barbell ke atas hingga lengan lurus."
        ],
        "formSteps": [
          "Berbaring telentang di bangku datar (flat bench).",
          "Posisikan kaki menapak kokoh di lantai untuk stabilitas.",
          "Busungkan dada dan jepit tulang belikat ke belakang.",
          "Pegang barbell dengan lebar sedikit melebihi lebar bahu.",
          "Lepas barbell dari rak dan posisikan sejajar di atas dada tengah.",
          "Turunkan barbell perlahan hingga hampir menyentuh dada (garis puting).",
          "Jaga posisi siku agar tidak terbuka 90 derajat (arahkan sedikit ke dalam).",
          "Dorong kembali barbell ke atas dengan kuat dan terkontrol.",
          "Jaga kepala dan pantat tetap menempel pada bangku selama gerakan."
        ],
        "primaryMuscles": [
          {"name": "Dada Tengah", "percent": "55% - 60%", "image": "assets/images/muscle_mid_chest.png"}
        ],
        "secondaryMuscles": [
          {"name": "Trisep", "percent": "20% - 25%", "image": "assets/images/muscle_tricep.png"},
          {"name": "Bahu Depan", "percent": "15% - 20%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Dada Atas", "percent": "5%", "image": "assets/images/muscle_upper_chest.png"}
        ]
      },
      // 5. PECK DECK MACHINE
      {
        "title": "Peck Deck Machine",
        "target": "Dada Bagian Tengah",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_chest5.png",
        "video": "assets/videos/peck_deck_machine.mp4",
        "toolName": "Peck Deck Machine",
        "toolImagePath": "assets/images/peck_deck_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu membuka lengan ke samping (posisi meregang).",
          "Buang napas saat kamu merapatkan kedua lengan ke tengah dada."
        ],
        "formSteps": [
          "Atur tinggi kursi hingga posisi pegangan sejajar dengan dada tengah.",
          "Duduk tegak dengan punggung menempel sepenuhnya pada sandaran.",
          "Pegang handle dengan posisi siku sedikit ditekuk (jangan lurus kaku).",
          "Gerakkan lengan ke arah tengah hingga kedua tangan hampir bertemu.",
          "Tahan 1 detik di posisi tengah dan remas otot dada sekuat tenaga.",
          "Kembalikan lengan ke posisi awal secara perlahan dan terkontrol.",
          "Jangan biarkan beban mesin menyentuh tumpukan di antara repetisi.",
          "Pastikan bahu tetap rileks dan tidak terangkat ke arah telinga."
        ],
        "primaryMuscles": [
          {"name": "Dada Tengah", "percent": "65% - 70%", "image": "assets/images/muscle_mid_chest.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Depan", "percent": "15% - 20%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Bisep", "percent": "10% - 15%", "image": "assets/images/muscle_bicep.png"}
        ]
      },
      // 6. HIGH-TO-LOW CABLE FLY
      {
        "title": "High-to-Low Cable Fly",
        "target": "Dada Bagian Bawah",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_chest6.png",
        "video": "assets/videos/high_to_low_cable_fly.mp4",
        "toolName": "Cable Machine",
        "toolImagePath": "assets/images/cable_machine_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu membuka lengan ke atas dan ke belakang (posisi meregang).",
          "Buang napas saat kamu menarik kabel ke bawah hingga tangan bertemu di depan pinggang."
        ],
        "formSteps": [
          "Atur kedua kabel pada posisi paling tinggi (di atas kepala).",
          "Berdiri di tengah mesin dengan posisi satu kaki di depan (staggered stance) agar stabil.",
          "Condongkan sedikit tubuh ke depan.",
          "Pegang handle dengan posisi siku sedikit ditekuk (posisi memeluk pohon).",
          "Tarik kabel ke bawah dan ke arah tengah hingga tangan bertemu di depan paha/pinggang.",
          "Tahan 1 detik di posisi bawah dan remas otot dada bagian bawah sekuat tenaga.",
          "Kembalikan lengan ke posisi atas secara perlahan dan terkontrol.",
          "Pastikan gerakan hanya terjadi pada sendi bahu, bukan pada siku."
        ],
        "primaryMuscles": [
          {"name": "Dada Bawah", "percent": "60% - 65%", "image": "assets/images/muscle_lower_chest.png"}
        ],
        "secondaryMuscles": [
          {"name": "Dada Tengah", "percent": "20% - 25%", "image": "assets/images/muscle_mid_chest.png"},
          {"name": "Bahu Depan", "percent": "10% - 15%", "image": "assets/images/muscle_front_delt.png"}
        ]
      },
      // 7. MID-HEIGHT CABLE FLY
      {
        "title": "Mid-Height Cable Fly (opt)",
        "target": "Dada Bagian Tengah",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_chest7.png",
        "video": "assets/videos/mid_height_cable_fly.mp4",
        "toolName": "Cable Machine",
        "toolImagePath": "assets/images/cable_machine_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu membuka lengan ke samping (posisi meregang).",
          "Buang napas saat kamu merapatkan kedua tangan ke depan dada."
        ],
        "formSteps": [
          "Atur kedua kabel pada posisi sejajar dengan bahu atau dada tengah.",
          "Berdiri di tengah mesin dengan posisi satu kaki di depan agar stabil.",
          "Pegang handle dengan posisi siku sedikit ditekuk (posisi memeluk pohon).",
          "Tarik kabel ke arah tengah secara horizontal hingga tangan hampir bertemu di depan dada.",
          "Tahan 1 detik di posisi tengah dan remas otot dada tengah sekuat tenaga.",
          "Kembalikan lengan ke posisi awal secara perlahan dan terkontrol.",
          "Jaga punggung tetap tegak dan jangan biarkan bahu ikut tertarik ke belakang.",
          "Pastikan gerakan hanya terjadi pada sendi bahu, bukan siku."
        ],
        "primaryMuscles": [
          {"name": "Dada Tengah", "percent": "65% - 70%", "image": "assets/images/muscle_mid_chest.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bahu Depan", "percent": "15% - 20%", "image": "assets/images/muscle_front_delt.png"},
          {"name": "Otot Inti", "percent": "10% - 15%", "image": "assets/images/muscle_core.png"}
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
          "LATIHAN CHEST",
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
        itemCount: chestExercises.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          thickness: 1, height: 1, indent: 20, endIndent: 20, 
        ),
        itemBuilder: (context, index) {
          final exercise = chestExercises[index];
          return _buildExerciseTile(
            context,
            exerciseData: exercise, // FIX: Lempar SEMUA data langsung dalam bentuk Map
          );
        },
      ),
    );
  }

  Widget _buildExerciseTile(BuildContext context, {required Map<String, dynamic> exerciseData}) {
    return InkWell(
      onTap: () {
        // FIX: MELEMPAR SEMUA DATA DINAMIS KE HALAMAN DETAIL LATIHAN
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
            // GAMBAR LATIHAN (KIRI)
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
            
            // TEKS INFORMASI (TENGAH)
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
            
            // ICON PANAH (KANAN)
            Icon(Icons.chevron_right, color: primaryBlue, size: 24),
          ],
        ),
      ),
    );
  }
}