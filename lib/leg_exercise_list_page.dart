import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_ray/exercise_detail_page.dart';

class LegExerciseListPage extends StatelessWidget {
  const LegExerciseListPage({super.key});

  final Color primaryBlue = const Color(0xFF102C54);

  @override
  Widget build(BuildContext context) {
    // =====================================================================
    // DATABASE GERAKAN LEG (6 Gerakan Lengkap)
    // =====================================================================
    final List<Map<String, dynamic>> legExercises = [
      // 1. LEG PRESS MACHINE
      {
        "title": "Leg Press Machine",
        "target": "Otot Paha Depan",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_leg1.png",
        "video": "assets/videos/leg_press_machine.mp4",
        "toolName": "Leg Press Machine",
        "toolImagePath": "assets/images/leg_press_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan platform beban secara perlahan (posisi menekuk).",
          "Buang napas kuat-kuat saat kamu mendorong platform beban kembali ke atas."
        ],
        "formSteps": [
          "Duduk di kursi mesin dengan punggung dan bokong menempel sepenuhnya pada sandaran.",
          "Letakkan kedua kaki di platform dengan jarak selebar bahu.",
          "Lepas tuas pengaman dan pegang pegangan tangan di samping kursi untuk stabilitas.",
          "Turunkan platform secara perlahan sampai lutut membentuk sudut sekitar 90 derajat.",
          "Pastikan bokong tidak terangkat dari kursi saat beban berada di posisi bawah.",
          "Dorong platform ke atas menggunakan kekuatan seluruh telapak kaki (fokus pada tumit).",
          "PENTING: Berhenti mendorong sebelum lutut lurus sempurna (jangan sampai lutut \"mengunci\" atau lock-out).",
          "Jaga agar lutut tetap sejajar dengan arah jari kaki; jangan biarkan lutut menekuk ke arah dalam."
        ],
        "primaryMuscles": [
          {"name": "Paha Depan (Quads)", "percent": "65% - 70%", "image": "assets/images/muscle_quads.png"}
        ],
        "secondaryMuscles": [
          {"name": "Bokong (Glutes)", "percent": "15% - 20%", "image": "assets/images/muscle_glutes.png"},
          {"name": "Paha Belakang", "percent": "10% - 15%", "image": "assets/images/muscle_hamstrings.png"},
          {"name": "Betis & Paha Dalam", "percent": "5%", "image": "assets/images/muscle_calves.png"}
        ]
      },
      // 2. BULGARIAN SPLIT SQUAT
      {
        "title": "Bulgarian Split Squat",
        "target": "Otot Paha Depan dan Bokong",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_leg2.png",
        "video": "assets/videos/bulgarian_split_squat.mp4",
        "toolName": "Bench & Sepasang Dumbbell",
        "toolImagePath": "assets/images/bench_tool.png", // Atau pakai dumbbell_tool.png
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan tubuh secara perlahan (posisi jongkok).",
          "Buang napas kuat-kuat saat kamu mendorong tubuh kembali ke posisi berdiri."
        ],
        "formSteps": [
          "Berdiri membelakangi bangku (bench). Letakkan satu punggung kaki di atas bangku tersebut.",
          "Majukan kaki depanmu hingga posisi yang nyaman (sekitar 2-3 langkah kecil dari bangku).",
          "Turunkan pinggulmu secara vertikal ke bawah sampai paha depan sejajar dengan lantai.",
          "Jaga agar lutut depan tetap stabil dan tidak bergetar ke arah dalam atau luar.",
          "Dorong tubuh kembali ke atas menggunakan kekuatan tumit kaki depan, bukan kaki belakang.",
          "Pertahankan punggung tetap lurus; condongkan badan sedikit ke depan jika ingin lebih fokus pada otot bokong.",
          "Selesaikan semua repetisi pada satu kaki terlebih dahulu sebelum berganti ke kaki lainnya.",
          "Pastikan bahu tetap rileks dan pandangan lurus ke depan untuk menjaga keseimbangan."
        ],
        "primaryMuscles": [
          {"name": "Paha Depan (Quads)", "percent": "45% - 50%", "image": "assets/images/muscle_quads.png"},
          {"name": "Bokong (Glutes)", "percent": "40% - 45%", "image": "assets/images/muscle_glutes.png"}
        ],
        "secondaryMuscles": [
          {"name": "Paha Belakang", "percent": "5% - 10%", "image": "assets/images/muscle_hamstrings.png"},
          {"name": "Otot Inti (Core)", "percent": "5%", "image": "assets/images/muscle_core.png"}
        ]
      },
      // 3. LEG CURLS
      {
        "title": "Leg Curls",
        "target": "Otot Paha Belakang",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_leg3.png",
        "video": "assets/videos/leg_curls.mp4",
        "toolName": "Leg Curl Machine",
        "toolImagePath": "assets/images/leg_curl_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu meluruskan kaki ke bawah (posisi meregang).",
          "Buang napas kuat-kuat saat kamu menekuk kaki ke arah bokong (posisi kontraksi)."
        ],
        "formSteps": [
          "Atur bantalan kaki agar berada tepat di atas tumit (di bagian bawah betis).",
          "Berbaring tengkurap (atau duduk) pada mesin dengan lutut sejajar dengan engsel putar mesin.",
          "Pegang handle mesin dengan kuat agar pinggul tidak terangkat saat beban ditarik.",
          "Tekuk kaki sekuat tenaga ke arah bokong hingga otot paha belakang terasa mengencang maksimal.",
          "Tahan selama 1 detik di posisi puncak dan remas otot paha belakangmu.",
          "Turunkan beban secara perlahan dan terkontrol sampai kaki hampir lurus kembali.",
          "Pastikan tubuh bagian atas dan pinggul tetap menempel pada bantalan mesin selama gerakan.",
          "Jangan biarkan tumpukan beban saling bersentuhan di antara repetisi agar tekanan otot tetap terjaga."
        ],
        "primaryMuscles": [
          {"name": "Paha Belakang", "percent": "80% - 85%", "image": "assets/images/muscle_hamstrings.png"}
        ],
        "secondaryMuscles": [
          {"name": "Betis (Gastrocnemius)", "percent": "10% - 15%", "image": "assets/images/muscle_calves.png"},
          {"name": "Bokong (Glutes)", "percent": "5%", "image": "assets/images/muscle_glutes.png"}
        ]
      },
      // 4. DUMBBELL SUMO SQUAT
      {
        "title": "Dumbbell Sumo Squat",
        "target": "Otot Paha Dalam dan Bokong",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_leg4.png",
        "video": "assets/videos/dumbbell_sumo_squat.mp4",
        "toolName": "Satu Buah Dumbbell",
        "toolImagePath": "assets/images/dumbbell_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan pinggul ke bawah (posisi jongkok).",
          "Buang napas kuat-kuat saat kamu mendorong tubuh kembali ke posisi berdiri tegak."
        ],
        "formSteps": [
          "Berdiri dengan kaki terbuka lebih lebar dari bahu. Arahkan jari-jari kaki menyerong ke luar (sekitar 45 derajat).",
          "Pegang satu dumbbell berat menggunakan kedua tangan di depan tubuh; biarkan lengan menggantung lurus ke bawah.",
          "Jaga posisi dada tetap tegak dan punggung tetap lurus (jangan membungkuk).",
          "Turunkan pinggul ke bawah secara perlahan seolah-olah kamu ingin duduk di kursi yang sangat rendah.",
          "Pastikan lutut bergerak searah dengan jari-jari kaki; jangan biarkan lutut menekuk ke arah dalam.",
          "Berhenti saat paha sejajar dengan lantai atau sedikit lebih rendah jika fleksibilitasmu memungkinkan.",
          "Dorong tubuh kembali ke atas dengan fokus pada kekuatan tumit kaki.",
          "Remas otot bokong sekuat tenaga saat kamu sudah kembali di posisi berdiri tegak."
        ],
        "primaryMuscles": [
          {"name": "Paha Dalam (Adductors)", "percent": "40% - 45%", "image": "assets/images/muscle_adductors.png"},
          {"name": "Bokong (Glutes)", "percent": "35% - 40%", "image": "assets/images/muscle_glutes.png"}
        ],
        "secondaryMuscles": [
          {"name": "Paha Depan (Quads)", "percent": "10% - 15%", "image": "assets/images/muscle_quads.png"},
          {"name": "Paha Belakang", "percent": "5%", "image": "assets/images/muscle_hamstrings.png"},
          {"name": "Otot Inti (Core)", "percent": "5%", "image": "assets/images/muscle_core.png"}
        ]
      },
      // 5. LEG EXTENSION
      {
        "title": "Leg Extension",
        "target": "Otot Paha Depan",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_leg5.png",
        "video": "assets/videos/leg_extension.mp4",
        "toolName": "Leg Extension Machine",
        "toolImagePath": "assets/images/leg_extension_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan beban secara perlahan (posisi menekuk).",
          "Buang napas kuat-kuat saat kamu menendang/meluruskan kaki ke atas."
        ],
        "formSteps": [
          "Atur sandaran kursi hingga punggung menempel rapat dan posisi lutut berada tepat di engsel putar mesin.",
          "Letakkan kaki di bawah bantalan (pad), pastikan bantalan berada tepat di atas pergelangan kaki.",
          "Pegang tuas di samping kursi dengan kuat agar pantat tidak terangkat saat beban naik.",
          "Tendang beban ke atas hingga kaki benar-benar lurus secara perlahan.",
          "Tahan selama 1 detik di posisi atas dan remas otot paha depan sekuat tenaga.",
          "Turunkan beban kembali ke posisi awal secara perlahan dan terkontrol (jangan biarkan beban jatuh membanting).",
          "Jaga agar tumpukan beban tidak saling bersentuhan di antara repetisi agar otot tetap tegang.",
          "Pastikan jari-jari kaki tetap mengarah ke atas atau sedikit keluar untuk variasi target otot."
        ],
        "primaryMuscles": [
          {"name": "Paha Depan (Quads)", "percent": "85% - 90%", "image": "assets/images/muscle_quads.png"}
        ],
        "secondaryMuscles": [
          {"name": "Vastus Medialis", "percent": "5% - 10%", "image": "assets/images/muscle_vastus.png"},
          {"name": "Otot Inti (Core)", "percent": "5%", "image": "assets/images/muscle_core.png"}
        ]
      },
      // 6. STANDING CALF RAISES
      {
        "title": "Standing Calf Raises",
        "target": "Otot Betis",
        "sets": "3 set sampai failure",
        "image": "assets/images/ex_leg6.png",
        "video": "assets/videos/standing_calf_raises.mp4",
        "toolName": "Standing Calf Raise Machine",
        "toolImagePath": "assets/images/calf_raise_tool.png",
        "breathingSteps": [
          "Tarik napas saat kamu menurunkan tumit ke bawah (posisi meregang).",
          "Buang napas kuat-kuat saat kamu menjinjitkan kaki setinggi mungkin (posisi kontraksi)."
        ],
        "formSteps": [
          "Berdiri tegak pada mesin calf raise atau di ujung anak tangga dengan hanya bagian depan telapak kaki yang menumpu.",
          "Biarkan tumit menggantung bebas di udara agar bisa mendapatkan rentang gerak (range of motion) yang maksimal.",
          "Turunkan tumit secara perlahan sejauh mungkin hingga merasakan tarikan (peregangan) kuat di otot betis.",
          "Dorong tubuh ke atas dengan menjinjit setinggi mungkin menggunakan kekuatan ujung jari kaki.",
          "Tahan selama 1-2 detik di posisi puncak dan remas otot betis sekuat tenaga.",
          "Kembalikan tumit ke posisi bawah secara perlahan dan sangat terkontrol untuk menjaga tekanan otot.",
          "Jaga lutut tetap lurus (tapi jangan dikunci mati) agar beban tetap ditahan sepenuhnya oleh otot betis.",
          "Pastikan punggung tetap tegak dan hindari mengayunkan tubuh untuk membantu dorongan."
        ],
        "primaryMuscles": [
          {"name": "Betis Luar (Gastrocnemius)", "percent": "70% - 75%", "image": "assets/images/muscle_calves.png"}
        ],
        "secondaryMuscles": [
          {"name": "Betis Dalam (Soleus)", "percent": "20% - 25%", "image": "assets/images/muscle_calves.png"},
          {"name": "Otot Telapak Kaki", "percent": "5%", "image": "assets/images/muscle_calves.png"}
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
          "LATIHAN LEG",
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
        itemCount: legExercises.length,
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          thickness: 1, height: 1, indent: 20, endIndent: 20, 
        ),
        itemBuilder: (context, index) {
          final exercise = legExercises[index];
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