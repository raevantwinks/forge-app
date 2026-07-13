import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; 
import 'package:http/http.dart' as http; 
import 'dart:convert';

class ProgressNutrisiPage extends StatefulWidget {
  const ProgressNutrisiPage({super.key});

  @override
  State<ProgressNutrisiPage> createState() => _ProgressNutrisiPageState();
}

class _ProgressNutrisiPageState extends State<ProgressNutrisiPage> {
  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA); 
  
  final TextEditingController _foodController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  bool isLoading = false; 
  String selectedUnit = "gr"; 
  String lastErrorMessage = ""; 

  // 🔥 AMBIL ID LOGIN ASLI 🔥
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";

  Map<String, double> currentNutrition = {
    "Kalori": 0, "Protein": 0, "Karbohidrat": 0, "Lemak": 0, "Serat": 0,
  };
  String currentFoodName = "-"; 

  @override
  void dispose() {
    _foodController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  double _parse(dynamic val) {
    if (val == null) return 0.0;
    if (val is num) return val.toDouble();
    String cleaned = val.toString().replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  Map<String, double>? _getOfflineFallback(String food, double amount) {
    String f = food.toLowerCase();
    double multiplier = selectedUnit == "gr" || selectedUnit == "ml" ? amount / 100.0 : amount; 

    Map<String, Map<String, double>> db = {
      "pizza": {"kalori": 266, "protein": 11, "karbohidrat": 33, "lemak": 10, "serat": 2},
      "burger": {"kalori": 295, "protein": 14, "karbohidrat": 24, "lemak": 14, "serat": 1},
      "ayam geprek": {"kalori": 260, "protein": 15, "karbohidrat": 10, "lemak": 15, "serat": 1},
      "pepaya": {"kalori": 43, "protein": 0.5, "karbohidrat": 11, "lemak": 0.3, "serat": 1.7},
      "jeruk": {"kalori": 47, "protein": 0.9, "karbohidrat": 12, "lemak": 0.1, "serat": 2.4},
      "nasi padang": {"kalori": 180, "protein": 5, "karbohidrat": 25, "lemak": 6, "serat": 2},
      "nasi goreng": {"kalori": 163, "protein": 3, "karbohidrat": 28, "lemak": 5, "serat": 1},
    };

    for (var key in db.keys) {
      if (f.contains(key)) {
         return {
           "Kalori": _parse((db[key]!["kalori"]! * multiplier).toStringAsFixed(1)),
           "Protein": _parse((db[key]!["protein"]! * multiplier).toStringAsFixed(1)),
           "Karbohidrat": _parse((db[key]!["karbohidrat"]! * multiplier).toStringAsFixed(1)),
           "Lemak": _parse((db[key]!["lemak"]! * multiplier).toStringAsFixed(1)),
           "Serat": _parse((db[key]!["serat"]! * multiplier).toStringAsFixed(1)),
         };
      }
    }
    return null; 
  }

  Future<Map<String, double>?> _getAiNutritionData(String foodName, double amount) async {
    lastErrorMessage = ""; 
    try {
      final prompt = '''
        Berikan estimasi nutrisi TOTAL untuk: "$foodName" sejumlah $amount $selectedUnit.
        HANYA OUTPUT JSON MURNI TANPA TEKS APAPUN.
        Key JSON: "kalori", "protein", "karbohidrat", "lemak", "serat". Angka saja.
        Contoh: {"kalori": 450, "protein": 25, "karbohidrat": 40, "lemak": 15, "serat": 4}
      ''';

      final url = Uri.parse('https://text.pollinations.ai/${Uri.encodeComponent(prompt)}');
      final response = await http.get(url).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        String textResponse = response.body;
        final RegExp jsonRegex = RegExp(r'\{[\s\S]*?\}');
        final match = jsonRegex.firstMatch(textResponse);

        if (match != null) {
          String cleanJson = match.group(0)!;
          Map<String, dynamic> data = json.decode(cleanJson);
          Map<String, dynamic> safeData = {};
          data.forEach((key, value) { safeData[key.toLowerCase().trim()] = value; });

          return {
            "Kalori": _parse(safeData["kalori"]),
            "Protein": _parse(safeData["protein"]),
            "Karbohidrat": _parse(safeData["karbohidrat"]),
            "Lemak": _parse(safeData["lemak"]),
            "Serat": _parse(safeData["serat"]),
          };
        }
      }
    } catch (e) {
      debugPrint("ERROR AI: $e");
    }
    return _getOfflineFallback(foodName, amount); 
  }

  void _showCustomToast(String message, {bool isSuccess = false}) {
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (context) => Positioned(
        top: 60.0, left: 24.0, right: 24.0,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder(
            duration: const Duration(milliseconds: 400), curve: Curves.easeOutBack, tween: Tween<double>(begin: -50, end: 0),
            builder: (context, double value, child) {
              double currentOpacity = ((value + 50) / 50).clamp(0.0, 1.0);
              return Transform.translate(offset: Offset(0, value), child: Opacity(opacity: currentOpacity, child: child));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(color: isSuccess ? Colors.green[700] : Colors.red[800], borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 15, offset: Offset(0, 5))]),
              child: Row(
                children: [
                  Icon(isSuccess ? Icons.check_circle : Icons.error_outline, color: Colors.white, size: 24),
                  const SizedBox(width: 12),
                  Expanded(child: Text(message, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 4), () => entry.remove());
  }

  // 🔥 FIX 1: TAMPILKAN ERROR JELAS KALAU AI GAGAL 🔥
  Future<void> _cekNutrisi() async {
    String food = _foodController.text.trim();
    double? amount = double.tryParse(_amountController.text.replaceAll(",", "."));

    if (food.isEmpty || amount == null || amount <= 0) {
      _showCustomToast("Isi nama dan jumlah yang bener ya sayang!");
      return;
    }

    setState(() => isLoading = true);
    Map<String, double>? hasilHitung = await _getAiNutritionData(food, amount);
    setState(() => isLoading = false); 

    if (hasilHitung != null && hasilHitung["Kalori"]! > 0) {
      setState(() {
        currentNutrition = hasilHitung;
        currentFoodName = "$food ($amount $selectedUnit)";
      });

      try {
        await FirebaseFirestore.instance.collection('progress_nutrisi').add({
          'user_id': currentUserId, 
          'food_name': food,
          'amount': amount,
          'unit': selectedUnit, 
          'calories': hasilHitung["Kalori"],
          'protein': hasilHitung["Protein"],
          'timestamp': FieldValue.serverTimestamp(),
        });
        _showCustomToast("Yeay! Nutrisi berhasil dihitung akurat!", isSuccess: true);
        _foodController.clear();
        _amountController.clear();
        FocusScope.of(context).unfocus();
      } catch (e) {
        _showCustomToast("Gagal menyimpan ke Firebase: $e");
      }
    } else {
      _showCustomToast("Aduh, sistem gagal deteksi makanan '$food'. Coba ketik lebih spesifik bosku!");
    }
  }

  bool _isFormFilled() {
    return _foodController.text.isNotEmpty && _amountController.text.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft, elevation: 0, centerTitle: false,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new, color: primaryBlue, size: 20), onPressed: () => Navigator.pop(context)),
        title: Text("Cek Nutrisi Makanan", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Ketahui apa yang masuk ke tubuhmu hari ini.", style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 25),

            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 5))]),
              child: TextField(
                controller: _foodController,
                style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: primaryBlue),
                decoration: InputDecoration(
                  hintText: "Cth: Nasi Goreng, Pizza, Apel...",
                  hintStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[400]),
                  prefixIcon: Icon(Icons.restaurant_menu_rounded, color: primaryBlue.withValues(alpha: 0.5)),
                  border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 18),
                ),
                onChanged: (v) => setState(() {}),
              ),
            ),
            const SizedBox(height: 15),
            
            Row(
              children: [
                Expanded(
                  flex: 5,
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 5))]),
                    child: TextField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: primaryBlue),
                      decoration: InputDecoration(
                        hintText: "Porsi (angka)",
                        hintStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[400]),
                        prefixIcon: Icon(Icons.scale_rounded, color: primaryBlue.withValues(alpha: 0.5)),
                        border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 18),
                      ),
                      onChanged: (v) => setState(() {}),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Container(
                  height: 55, padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 5))]),
                  child: Row(
                    children: [
                      _buildUnitToggle("gr"),
                      _buildUnitToggle("ml"),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: _isFormFilled() && !isLoading ? _cekNutrisi : null,
                style: ElevatedButton.styleFrom(backgroundColor: _isFormFilled() ? primaryBlue : Colors.grey[300], shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), elevation: _isFormFilled() ? 5 : 0),
                child: isLoading 
                  ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                  : Text("Analisis Nutrisi", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: _isFormFilled() ? Colors.white : Colors.grey[500])),
              ),
            ),
            const SizedBox(height: 40),

            if (currentFoodName != "-") ...[
              Text("Kandungan Nutrisi", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
              const SizedBox(height: 15),
              GridView.count(
                crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 1.8, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildModernNutrisiCard("Kalori", "${currentNutrition["Kalori"]}", "kcal", Icons.local_fire_department_rounded, Colors.orange),
                  _buildModernNutrisiCard("Protein", "${currentNutrition["Protein"]}", "g", Icons.fitness_center_rounded, Colors.red),
                  _buildModernNutrisiCard("Karbohidrat", "${currentNutrition["Karbohidrat"]}", "g", Icons.grain_rounded, Colors.amber),
                  _buildModernNutrisiCard("Lemak", "${currentNutrition["Lemak"]}", "g", Icons.opacity_rounded, Colors.blue),
                ],
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 5))]),
                child: Row(
                  children: [
                    Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.green.withValues(alpha: 0.1), shape: BoxShape.circle), child: const Icon(Icons.eco_rounded, color: Colors.green, size: 20)),
                    const SizedBox(width: 15),
                    Expanded(child: Text("Serat", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey[700]))),
                    Text("${currentNutrition["Serat"]} g", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                  ],
                ),
              ),
            ],
            
            const SizedBox(height: 40),

            Text("Riwayat Makanan", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
            const SizedBox(height: 15),
            Container(
              height: 220,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 5))]),
              
              // 🔥 FIX 2: HAPUS ORDER BY DAN URUTKAN MANUAL BIAR RIWAYAT MUNCUL 🔥
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('progress_nutrisi')
                    .where('user_id', isEqualTo: currentUserId)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                  
                  var docs = snapshot.data?.docs.toList() ?? [];
                  if (docs.isEmpty) return Center(child: Text("Belum ada riwayat", style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[400], fontWeight: FontWeight.w500)));

                  // Urutkan data manual berdasarkan timestamp (terbaru di atas)
                  docs.sort((a, b) {
                    Timestamp tA = (a.data() as Map<String, dynamic>)['timestamp'] ?? Timestamp.now();
                    Timestamp tB = (b.data() as Map<String, dynamic>)['timestamp'] ?? Timestamp.now();
                    return tB.compareTo(tA); 
                  });

                  return ListView.separated(
                    padding: const EdgeInsets.all(10),
                    physics: const BouncingScrollPhysics(),
                    itemCount: docs.length,
                    separatorBuilder: (context, index) => Divider(color: Colors.grey[100], height: 1),
                    itemBuilder: (context, index) {
                      var data = docs[index].data() as Map<String, dynamic>;
                      return ListTile(
                        leading: Icon(Icons.restaurant_rounded, color: primaryBlue.withOpacity(0.5)),
                        title: Text("${data['food_name']}".toUpperCase(), style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.bold)),
                        trailing: Text("${data['calories']} kcal", style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: Colors.orange[700])),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 15),

            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => NutrisiMemoDetailPage(currentUserId: currentUserId))),
                icon: const Icon(Icons.history_rounded, color: Colors.white),
                label: Text("Lihat Semua Riwayat", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white)),
                style: TextButton.styleFrom(backgroundColor: primaryBlue, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnitToggle(String unit) {
    bool isSelected = selectedUnit == unit;
    return GestureDetector(
      onTap: () => setState(() => selectedUnit = unit),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(color: isSelected ? primaryBlue : Colors.transparent, borderRadius: BorderRadius.circular(12)),
        child: Text(unit, style: GoogleFonts.inter(fontSize: 14, fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600, color: isSelected ? Colors.white : Colors.grey[500])),
      ),
    );
  }

  Widget _buildModernNutrisiCard(String title, String value, String unit, IconData icon, MaterialColor color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 5))]),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(title, style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[500])),
            Text("$value $unit", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w900, color: primaryBlue)),
          ])),
        ],
      ),
    );
  }
}

// ==========================================
// HALAMAN FULL MEMO (SINKRON USER ID & FIX URUTAN)
// ==========================================
class NutrisiMemoDetailPage extends StatelessWidget {
  final String currentUserId;
  const NutrisiMemoDetailPage({super.key, required this.currentUserId});

  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft, elevation: 0,
        title: Text("Riwayat Lengkap", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 18)),
      ),
      // 🔥 FIX 3: HAPUS ORDER BY DI HALAMAN FULL JUGA 🔥
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('progress_nutrisi')
            .where('user_id', isEqualTo: currentUserId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          
          var docs = snapshot.data?.docs.toList() ?? [];
          if (docs.isEmpty) return Center(child: Text("Kosong.", style: GoogleFonts.inter(color: Colors.grey)));

          // Urutkan data manual berdasarkan timestamp (terbaru di atas)
          docs.sort((a, b) {
            Timestamp tA = (a.data() as Map<String, dynamic>)['timestamp'] ?? Timestamp.now();
            Timestamp tB = (b.data() as Map<String, dynamic>)['timestamp'] ?? Timestamp.now();
            return tB.compareTo(tA);
          });

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: docs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              return Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  title: Text("${data['food_name']}".toUpperCase(), style: GoogleFonts.inter(fontWeight: FontWeight.w900, fontSize: 15)),
                  subtitle: Text("${data['amount']} ${data['unit']} • ${data['calories']} kcal"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () => FirebaseFirestore.instance.collection('progress_nutrisi').doc(docs[index].id).delete(),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}