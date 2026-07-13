import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 WAJIB BUAT SINKRON AKUN 🔥
import 'dart:math';

class ProgressProporsiPage extends StatefulWidget {
  const ProgressProporsiPage({super.key});

  @override
  State<ProgressProporsiPage> createState() => _ProgressProporsiPageState();
}

class _ProgressProporsiPageState extends State<ProgressProporsiPage> {
  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA); 
  
  final DateTime today = DateTime.now();
  late DateTime selectedMonth;

  final TextEditingController _weightController = TextEditingController();

  // 🔥 TARIK ID AKUN ASLI BIAR DATANYA GAK NYAMPUR SAMA ORANG LAIN 🔥
  late String currentUserId;

  @override
  void initState() {
    super.initState();
    currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";
    selectedMonth = DateTime(today.year, today.month, 1);
  }

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  String _getIndonesianMonth(int month) {
    const months = ["Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli", "Agustus", "September", "Oktober", "November", "Desember"];
    return months[month - 1];
  }

  String _getDBMonthYearString(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}";
  }

  String _getDBDateString(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  void _openMonthYearPicker() {
    int tempYear = selectedMonth.year;

    showDialog(
      context: context,
      builder: (BuildContext dialogCtx) {
        return StatefulBuilder(
          builder: (BuildContext stateCtx, StateSetter setStateDialog) {
            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              backgroundColor: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: Icon(Icons.chevron_left, color: primaryBlue, size: 28),
                          onPressed: () {
                            setStateDialog(() => tempYear--);
                          },
                        ),
                        Text(
                          "$tempYear",
                          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: primaryBlue),
                        ),
                        IconButton(
                          icon: Icon(Icons.chevron_right, color: primaryBlue, size: 28),
                          onPressed: () {
                            setStateDialog(() => tempYear++);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 15,
                      ),
                      itemCount: 12,
                      itemBuilder: (BuildContext gridCtx, int index) {
                        int monthNum = index + 1;
                        bool isSelected = selectedMonth.year == tempYear && selectedMonth.month == monthNum;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedMonth = DateTime(tempYear, monthNum, 1);
                            });
                            Navigator.pop(dialogCtx);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isSelected ? primaryBlue : Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                              border: isSelected ? null : Border.all(color: Colors.grey[300]!),
                            ),
                            child: Center(
                              child: Text(
                                _getIndonesianMonth(monthNum).substring(0, 3).toUpperCase(),
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                  color: isSelected ? Colors.white : primaryBlue,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showCustomToast(String message, {bool isSuccess = false}) {
    if (!mounted) return;
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (BuildContext overlayCtx) => Positioned(
        top: MediaQuery.of(context).padding.top + 20, 
        left: 24.0, right: 24.0,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder(
            duration: const Duration(milliseconds: 600), curve: Curves.elasticOut, 
            tween: Tween<double>(begin: -150, end: 0),
            builder: (BuildContext animCtx, double value, child) {
              double currentOpacity = ((value + 150) / 150).clamp(0.0, 1.0);
              return Transform.translate(offset: Offset(0, value), child: Opacity(opacity: currentOpacity, child: child));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white, 
                borderRadius: BorderRadius.circular(20), 
                border: Border.all(color: isSuccess ? Colors.green.withValues(alpha: 0.3) : Colors.red.withValues(alpha: 0.3), width: 1.5),
                boxShadow: [BoxShadow(color: isSuccess ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1), blurRadius: 20, offset: const Offset(0, 8))]
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: isSuccess ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: Icon(isSuccess ? Icons.check_circle_rounded : Icons.warning_rounded, color: isSuccess ? Colors.green[700] : Colors.red[700], size: 26),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(isSuccess ? "Berhasil!" : "Oops!", style: GoogleFonts.inter(color: isSuccess ? Colors.green[800] : Colors.red[800], fontWeight: FontWeight.w900, fontSize: 14)),
                        const SizedBox(height: 2),
                        Text(message, style: GoogleFonts.inter(color: Colors.grey[700], fontWeight: FontWeight.w600, fontSize: 12, height: 1.3)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 3), () {
      if (entry.mounted) entry.remove();
    });
  }

  Future<void> _updateWeight() async {
    String input = _weightController.text.trim();
    if (input.isEmpty) {
      _showCustomToast("Isi berat badan kamu dulu ya!");
      return;
    }

    double? weight = double.tryParse(input.replaceAll(",", "."));
    if (weight == null || weight <= 0) {
      _showCustomToast("Masukkan angka yang valid!");
      return;
    }

    try {
      await FirebaseFirestore.instance.collection('progress_berat_badan').add({
        'weight': weight,
        'date_string': _getDBDateString(today),
        'month_year': _getDBMonthYearString(today),
        'day': today.day, 
        'timestamp': FieldValue.serverTimestamp(),
        'user_id': currentUserId, // 🔥 TANDAIN KALAU INI PUNYA AKUNMU 🔥
      });

      if (!mounted) return;
      _weightController.clear();
      FocusScope.of(context).unfocus();
      _showCustomToast("Berat badan berhasil diupdate!", isSuccess: true);
    } catch (e) {
      if (!mounted) return;
      _showCustomToast("Gagal menyimpan: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    String formattedMonth = "${_getIndonesianMonth(selectedMonth.month).toUpperCase()} ${selectedMonth.year}";
    String dbMonthQuery = _getDBMonthYearString(selectedMonth);

    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new, color: primaryBlue, size: 20), onPressed: () => Navigator.pop(context)),
        title: Text(
          "Berat & Proporsi", 
          style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HERO SECTION: DATA TERKINI & UPDATE
            Container(
              width: double.infinity, padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Data Saat Ini", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w900, color: primaryBlue)),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(8)), child: Text("TERBARU", style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green[700]))),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: double.infinity, padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(gradient: LinearGradient(colors: [primaryBlue, primaryBlue.withValues(alpha: 0.8)]), borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle), child: const Icon(Icons.monitor_weight_rounded, color: Colors.white, size: 24)),
                        const SizedBox(width: 15),
                        Expanded(
                          child: StreamBuilder<QuerySnapshot>(
                            // 🔥 FILTER BIAR YANG TAMPIL CUMA PUNYAMU AJA 🔥
                            stream: FirebaseFirestore.instance.collection('progress_berat_badan')
                                .where('user_id', isEqualTo: currentUserId)
                                .snapshots(),
                            builder: (BuildContext streamCtx, AsyncSnapshot<QuerySnapshot> snapshot) {
                              String latestWeight = "--";
                              
                              // Logika sort manual (aman dari error index)
                              if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
                                var docs = snapshot.data!.docs;
                                docs.sort((a, b) => (b.data() as Map<String, dynamic>)['date_string'].compareTo((a.data() as Map<String, dynamic>)['date_string']));
                                
                                var doc = docs.first.data() as Map<String, dynamic>;
                                latestWeight = "${doc['weight']}";
                              }

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Berat Badan Kamu", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white70)),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Text(latestWeight, style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
                                      const SizedBox(width: 4),
                                      Text("KG", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white70)),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  
                  // Form Update Cepat
                  Text("Catat Progress Hari Ini", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[700])),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(color: bgSoft, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey[200]!)),
                          child: TextField(
                            controller: _weightController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w900, color: primaryBlue),
                            decoration: InputDecoration(
                              hintText: "Contoh: 65.5",
                              hintStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[400]),
                              prefixIcon: Icon(Icons.edit_rounded, size: 18, color: Colors.grey[400]),
                              border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _updateWeight,
                          style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
                          child: const Icon(Icons.check_rounded, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // ==========================================
            // BAGIAN GRAFIK PERKEMBANGAN
            // ==========================================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Grafik Bulanan", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                GestureDetector(
                  onTap: _openMonthYearPicker, 
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey[300]!)),
                    child: Row(
                      children: [
                        Icon(Icons.calendar_month_rounded, color: primaryBlue, size: 14),
                        const SizedBox(width: 8),
                        Text(formattedMonth, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w900, color: primaryBlue)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            Container(
              width: double.infinity, height: 250, padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 15, offset: const Offset(0, 5))]),
              child: StreamBuilder<QuerySnapshot>(
                // 🔥 FILTER GRAFIK BIAR CUMA PUNYAMU YANG MUNCUL 🔥
                stream: FirebaseFirestore.instance.collection('progress_berat_badan')
                    .where('month_year', isEqualTo: dbMonthQuery)
                    .where('user_id', isEqualTo: currentUserId)
                    .snapshots(),
                builder: (BuildContext streamCtx, AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                  if (snapshot.hasError) return Center(child: Text("Error memuat grafik.", style: GoogleFonts.inter(color: Colors.red)));

                  var docs = snapshot.data!.docs.toList();
                  docs.sort((a, b) => (a['date_string'] as String).compareTo(b['date_string'] as String));

                  List<Map<String, dynamic>> weightData = docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
                  int daysInMonth = DateTime(selectedMonth.year, selectedMonth.month + 1, 0).day;

                  if (weightData.isEmpty) {
                    return Center(child: Text("Belum ada data di bulan ini.", style: GoogleFonts.inter(color: Colors.grey[400], fontWeight: FontWeight.w500, fontSize: 13)));
                  }

                  return CustomPaint(painter: WeightChartPainter(data: weightData, lineColor: primaryBlue, daysInMonth: daysInMonth));
                },
              ),
            ),
            const SizedBox(height: 15),

            // TOMBOL LIHAT DETAIL FULL
            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProgressProporsiDetailPage(selectedMonth: selectedMonth))),
                icon: const Icon(Icons.open_in_full_rounded, size: 18, color: Colors.white),
                label: Text("Lihat Detail Lengkap", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white)),
                style: TextButton.styleFrom(
                  backgroundColor: primaryBlue, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 3, shadowColor: primaryBlue.withValues(alpha: 0.3)
                ),
              ),
            ),
            const SizedBox(height: 40),

            // ==========================================
            // BAGIAN MOTIVASI
            // ==========================================
            Container(
              padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/bodybuilder_scale.png',
                    width: 100, height: 100, fit: BoxFit.contain,
                    errorBuilder: (c,e,s) => Container(width: 80, height: 80, decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle), child: const Icon(Icons.fitness_center_rounded, color: Colors.white, size: 40)),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Konsisten!", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.orange[800])),
                        const SizedBox(height: 5),
                        Text("Catat beratmu minimal seminggu sekali untuk pantau progress.", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.orange[900]?.withValues(alpha: 0.7), height: 1.4)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ========================================================
// CUSTOM PAINTER: GRAFIK KECIL (HALAMAN UTAMA)
// ========================================================
class WeightChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final Color lineColor;
  final int daysInMonth;

  WeightChartPainter({required this.data, required this.lineColor, required this.daysInMonth});

  @override
  void paint(Canvas canvas, Size size) {
    final axisPaint = Paint()..color = Colors.grey[300]!..strokeWidth = 2.0..style = PaintingStyle.stroke;
    final linePaint = Paint()..color = lineColor..strokeWidth = 3.5..strokeJoin = StrokeJoin.round..strokeCap = StrokeCap.round..style = PaintingStyle.stroke;
    final textStyle = GoogleFonts.inter(color: Colors.grey[500], fontSize: 9, fontWeight: FontWeight.bold);
    final smallTextStyle = GoogleFonts.inter(color: Colors.grey[400], fontSize: 9, fontWeight: FontWeight.bold); 

    const paddingLeft = 35.0;
    const paddingBottom = 25.0;
    const paddingTop = 10.0;

    canvas.drawLine(const Offset(paddingLeft, paddingTop), Offset(paddingLeft, size.height - paddingBottom), axisPaint); 
    canvas.drawLine(Offset(paddingLeft, size.height - paddingBottom), Offset(size.width, size.height - paddingBottom), axisPaint); 

    canvas.save();
    canvas.translate(10, size.height / 2 + 15);
    canvas.rotate(-pi / 2);
    TextPainter(text: TextSpan(text: "KG", style: textStyle), textDirection: TextDirection.ltr)..layout()..paint(canvas, Offset.zero);
    canvas.restore();

    double plotWidth = size.width - paddingLeft - 10;
    double plotHeight = size.height - paddingBottom - paddingTop;

    for (int i = 1; i <= daysInMonth; i++) {
      if (i == 1 || i % 5 == 0 || i == daysInMonth) {
        double x = paddingLeft + ((i - 1) / (daysInMonth - 1)) * plotWidth;
        TextPainter(
          text: TextSpan(text: "$i", style: smallTextStyle), 
          textDirection: TextDirection.ltr
        )..layout()..paint(canvas, Offset(x - 4, size.height - paddingBottom + 8));
      }
    }

    if (data.isEmpty) return;

    double minWeight = double.infinity;
    double maxWeight = 0;
    
    for (var item in data) {
      double w = (item['weight'] ?? 0).toDouble();
      if (w < minWeight) minWeight = w;
      if (w > maxWeight) maxWeight = w;
    }

    if (maxWeight == minWeight) {
      maxWeight += 5;
      minWeight -= 5;
    } else {
      double diff = maxWeight - minWeight;
      maxWeight += diff * 0.2;
      minWeight -= diff * 0.2;
    }

    List<Offset> points = [];

    for (var item in data) {
      int day = item['day'] ?? 1;
      double weight = (item['weight'] ?? 0).toDouble();

      double x = paddingLeft + ((day - 1) / (daysInMonth - 1)) * plotWidth;
      double y = size.height - paddingBottom - (((weight - minWeight) / (maxWeight - minWeight)) * plotHeight);
      
      points.add(Offset(x, y));
    }

    if (points.length > 1) {
      Path path = Path();
      path.moveTo(points[0].dx, points[0].dy);
      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      canvas.drawPath(path, linePaint);
    } 
    
    for (var point in points) {
      canvas.drawCircle(point, 4, Paint()..color = lineColor);
      canvas.drawCircle(point, 2, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ========================================================
// HALAMAN BARU: PROGRESS PROPORSI DETAIL PAGE (FULL GRAFIK)
// ========================================================
class ProgressProporsiDetailPage extends StatefulWidget {
  final DateTime selectedMonth;
  const ProgressProporsiDetailPage({super.key, required this.selectedMonth});

  @override
  State<ProgressProporsiDetailPage> createState() => _ProgressProporsiDetailPageState();
}

class _ProgressProporsiDetailPageState extends State<ProgressProporsiDetailPage> {
  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA); 
  
  // 🔥 TAMBAHIN ID AKUN JUGA DI HALAMAN DETAIL INI 🔥
  late String currentUserId;

  @override
  void initState() {
    super.initState();
    currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";
  }

  String _getIndonesianMonth(int month) {
    const months = ["Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli", "Agustus", "September", "Oktober", "November", "Desember"];
    return months[month - 1];
  }

  String _getDBMonthYearString(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}";
  }

  void _showCustomToast(String message, {bool isSuccess = false}) {
    if (!mounted) return;
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (BuildContext overlayCtx) => Positioned(
        top: MediaQuery.of(context).padding.top + 20, 
        left: 24.0, right: 24.0,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder(
            duration: const Duration(milliseconds: 600), curve: Curves.elasticOut, 
            tween: Tween<double>(begin: -150, end: 0),
            builder: (BuildContext animCtx, double value, child) {
              double currentOpacity = ((value + 150) / 150).clamp(0.0, 1.0);
              return Transform.translate(offset: Offset(0, value), child: Opacity(opacity: currentOpacity, child: child));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(20), 
                border: Border.all(color: isSuccess ? Colors.green.withValues(alpha: 0.3) : Colors.red.withValues(alpha: 0.3), width: 1.5),
                boxShadow: [BoxShadow(color: isSuccess ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1), blurRadius: 20, offset: const Offset(0, 8))]
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: isSuccess ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: Icon(isSuccess ? Icons.check_circle_rounded : Icons.warning_rounded, color: isSuccess ? Colors.green[700] : Colors.red[700], size: 26),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(isSuccess ? "Berhasil!" : "Oops!", style: GoogleFonts.inter(color: isSuccess ? Colors.green[800] : Colors.red[800], fontWeight: FontWeight.w900, fontSize: 14)),
                        const SizedBox(height: 2),
                        Text(message, style: GoogleFonts.inter(color: Colors.grey[700], fontWeight: FontWeight.w600, fontSize: 12, height: 1.3)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 3), () {
      if (entry.mounted) entry.remove();
    });
  }

  Future<void> _deleteWeightData(String docId) async {
    try {
      await FirebaseFirestore.instance.collection('progress_berat_badan').doc(docId).delete();
      _showCustomToast("Data berat badan berhasil dihapus!", isSuccess: true);
    } catch (e) {
      _showCustomToast("Gagal menghapus data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    String formattedMonth = "${_getIndonesianMonth(widget.selectedMonth.month)} ${widget.selectedMonth.year}";
    String dbMonthQuery = _getDBMonthYearString(widget.selectedMonth);

    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft, elevation: 0, centerTitle: false,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new, color: primaryBlue, size: 20), onPressed: () => Navigator.pop(context)),
        title: Text("Detail Grafik $formattedMonth", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 16)),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // 🔥 FILTER DAFTAR RIWAYAT BIAR CUMA PUNYAMU AJA 🔥
        stream: FirebaseFirestore.instance.collection('progress_berat_badan')
            .where('month_year', isEqualTo: dbMonthQuery)
            .where('user_id', isEqualTo: currentUserId)
            .snapshots(),
        builder: (BuildContext streamCtx, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text("Error memuat data.", style: GoogleFonts.inter(color: Colors.red)));

          List<Map<String, dynamic>> weightData = snapshot.data!.docs.map((doc) {
            Map<String, dynamic> data = Map<String, dynamic>.from(doc.data() as Map<String, dynamic>);
            data['id'] = doc.id;
            return data;
          }).toList();

          weightData.sort((a, b) => (a['date_string'] as String).compareTo(b['date_string'] as String));
          int daysInMonth = DateTime(widget.selectedMonth.year, widget.selectedMonth.month + 1, 0).day;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // KOTAK GRAFIK BESAR
                Container(
                  width: double.infinity, height: 400, margin: const EdgeInsets.all(24), padding: const EdgeInsets.only(top: 30, bottom: 20, left: 10, right: 20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey[200]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))]),
                  child: weightData.isEmpty
                      ? Center(child: Text("Belum ada data di bulan ini.", style: GoogleFonts.inter(color: Colors.grey, fontWeight: FontWeight.w500)))
                      : CustomPaint(painter: DetailedWeightChartPainter(data: weightData, lineColor: primaryBlue, daysInMonth: daysInMonth)),
                ),

                // DAFTAR RIWAYAT HARIAN
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  child: Text("Riwayat Bulan Ini", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                ),
                
                weightData.isEmpty 
                ? Padding(padding: const EdgeInsets.all(24), child: Text("Belum ada riwayat berat badan.", style: GoogleFonts.inter(color: Colors.grey)))
                : ListView.separated(
                    shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: weightData.length,
                    separatorBuilder: (context, index) => const Divider(indent: 24, endIndent: 24, height: 1),
                    itemBuilder: (BuildContext listCtx, int index) {
                      final item = weightData[index];
                      String dateStr = item['date_string']; 
                      List<String> parts = dateStr.split('-');
                      String displayDate = "${parts[2]} ${_getIndonesianMonth(int.parse(parts[1]))} ${parts[0]}";

                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 5),
                        leading: Container(
                          width: 45, height: 45, decoration: BoxDecoration(color: primaryBlue.withValues(alpha: 0.05), shape: BoxShape.circle),
                          child: Icon(Icons.monitor_weight_rounded, color: primaryBlue, size: 22),
                        ),
                        title: Text(displayDate, style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: primaryBlue, fontSize: 13)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("${item['weight']} KG", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w900, color: primaryBlue)),
                            const SizedBox(width: 15),
                            IconButton(
                              icon: Icon(Icons.delete_outline_rounded, color: Colors.red[300]),
                              onPressed: () => _deleteWeightData(item['id']),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 50),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ========================================================
// CUSTOM PAINTER: GRAFIK DETAIL (Ada Angka Berat & Tgl)
// ========================================================
class DetailedWeightChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final Color lineColor;
  final int daysInMonth;

  DetailedWeightChartPainter({required this.data, required this.lineColor, required this.daysInMonth});

  @override
  void paint(Canvas canvas, Size size) {
    final axisPaint = Paint()..color = Colors.grey[300]!..strokeWidth = 2.0..style = PaintingStyle.stroke;
    final linePaint = Paint()..color = lineColor..strokeWidth = 4.0..strokeJoin = StrokeJoin.round..strokeCap = StrokeCap.round..style = PaintingStyle.stroke;
    final textStyle = GoogleFonts.inter(color: Colors.grey[500], fontSize: 10, fontWeight: FontWeight.bold);
    final labelStyle = GoogleFonts.inter(color: Colors.orange[800], fontSize: 10, fontWeight: FontWeight.w900);

    const paddingLeft = 45.0;
    const paddingBottom = 40.0;
    const paddingTop = 30.0;

    canvas.drawLine(const Offset(paddingLeft, paddingTop), Offset(paddingLeft, size.height - paddingBottom), axisPaint); 
    canvas.drawLine(Offset(paddingLeft, size.height - paddingBottom), Offset(size.width, size.height - paddingBottom), axisPaint); 

    canvas.save();
    canvas.translate(15, size.height / 2 + 30);
    canvas.rotate(-pi / 2);
    TextPainter(text: TextSpan(text: "BERAT (KG)", style: textStyle), textDirection: TextDirection.ltr)..layout()..paint(canvas, Offset.zero);
    canvas.restore();

    TextPainter(text: TextSpan(text: "TANGGAL", style: textStyle), textDirection: TextDirection.ltr)..layout()..paint(canvas, Offset(size.width / 2 - 20, size.height - 15));

    double plotWidth = size.width - paddingLeft - 20;
    double plotHeight = size.height - paddingBottom - paddingTop;

    double minWeight = double.infinity;
    double maxWeight = 0;
    for (var item in data) {
      double w = (item['weight'] ?? 0).toDouble();
      if (w < minWeight) minWeight = w;
      if (w > maxWeight) maxWeight = w;
    }

    if (maxWeight == minWeight) {
      maxWeight += 5;
      minWeight -= 5;
    } else {
      double diff = maxWeight - minWeight;
      maxWeight += diff * 0.3; 
      minWeight -= diff * 0.2;
    }

    List<Offset> points = [];
    
    for (var item in data) {
      int day = item['day'] ?? 1;
      double weight = (item['weight'] ?? 0).toDouble();

      double x = paddingLeft + ((day - 1) / (daysInMonth - 1)) * plotWidth;
      double y = size.height - paddingBottom - (((weight - minWeight) / (maxWeight - minWeight)) * plotHeight);
      
      points.add(Offset(x, y));

      TextPainter(
        text: TextSpan(text: "${weight}kg\n(Tgl $day)", style: labelStyle), 
        textAlign: TextAlign.center, textDirection: TextDirection.ltr
      )..layout()..paint(canvas, Offset(x - 20, y - 35)); 
    }

    if (points.length > 1) {
      Path path = Path();
      path.moveTo(points[0].dx, points[0].dy);
      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      canvas.drawPath(path, linePaint);
    } 
    
    for (var point in points) {
      canvas.drawCircle(point, 6, Paint()..color = Colors.orange);
      canvas.drawCircle(point, 3, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}