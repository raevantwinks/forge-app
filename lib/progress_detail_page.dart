import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 WAJIB BUAT SINKRON AKUN 🔥
import 'dart:math';

class ProgressDetailPage extends StatefulWidget {
  final String exerciseName;
  final String imagePath;

  const ProgressDetailPage({
    super.key,
    required this.exerciseName,
    required this.imagePath,
  });

  @override
  State<ProgressDetailPage> createState() => _ProgressDetailPageState();
}

class _ProgressDetailPageState extends State<ProgressDetailPage> {
  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA); 
  
  // Tanggal yang dipilih
  DateTime selectedDate = DateTime.now();
  final DateTime today = DateTime.now();

  // 🔥 AMBIL ID LOGIN ASLI 🔥
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";

  String _getIndonesianMonth(int month) {
    const months = ["Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli", "Agustus", "September", "Oktober", "November", "Desember"];
    return months[month - 1];
  }

  String _getDBDateString(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  // =========================================================
  // KALENDER CUSTOM PREMIUM
  // =========================================================
  void _openPremiumCalendar() {
    DateTime viewMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    DateTime todayOnly = DateTime(today.year, today.month, today.day);

    showDialog(
      context: context,
      builder: (BuildContext dialogCtx) {
        return StatefulBuilder(
          builder: (BuildContext stateCtx, StateSetter setStateDialog) {
            int daysInMonth = DateTime(viewMonth.year, viewMonth.month + 1, 0).day;
            int firstWeekday = viewMonth.weekday; 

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
                        IconButton(icon: Icon(Icons.chevron_left, color: primaryBlue, size: 28), onPressed: () => setStateDialog(() => viewMonth = DateTime(viewMonth.year, viewMonth.month - 1, 1))),
                        Text("${_getIndonesianMonth(viewMonth.month)} ${viewMonth.year}", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primaryBlue)),
                        IconButton(icon: Icon(Icons.chevron_right, color: primaryBlue, size: 28), onPressed: () => setStateDialog(() => viewMonth = DateTime(viewMonth.year, viewMonth.month + 1, 1))),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: ["Sen", "Sel", "Rab", "Kam", "Jum", "Sab", "Min"].map((day) => SizedBox(width: 30, child: Center(child: Text(day, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey))))).toList(),
                    ),
                    const SizedBox(height: 10),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, childAspectRatio: 1, crossAxisSpacing: 4, mainAxisSpacing: 4),
                      itemCount: daysInMonth + firstWeekday - 1,
                      itemBuilder: (BuildContext gridCtx, int index) {
                        if (index < firstWeekday - 1) return const SizedBox(); 
                        
                        int day = index - firstWeekday + 2;
                        DateTime cellDate = DateTime(viewMonth.year, viewMonth.month, day);
                        bool isFuture = cellDate.isAfter(todayOnly);
                        bool isSelected = selectedDate.year == viewMonth.year && selectedDate.month == viewMonth.month && selectedDate.day == day;
                        bool isToday = cellDate.year == todayOnly.year && cellDate.month == todayOnly.month && cellDate.day == todayOnly.day;

                        return GestureDetector(
                          onTap: isFuture ? null : () {
                            setState(() => selectedDate = cellDate);
                            Navigator.pop(dialogCtx); 
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(color: isSelected ? primaryBlue : Colors.transparent, shape: BoxShape.circle, border: isToday && !isSelected ? Border.all(color: primaryBlue.withValues(alpha: 0.5), width: 1.5) : null),
                            child: Center(child: Text("$day", style: GoogleFonts.inter(fontSize: 14, fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.w500, color: isFuture ? Colors.grey[300] : (isSelected ? Colors.white : primaryBlue)))),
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

  Future<void> _deleteData(String docId) async {
    try {
      await FirebaseFirestore.instance.collection('progress_latihan').doc(docId).delete();
      if (!mounted) return;
      _showCustomToast("Rekor set berhasil dihapus!", isSuccess: true);
    } catch (e) {
      if (!mounted) return;
      _showCustomToast("Gagal menghapus data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = "${selectedDate.day} ${_getIndonesianMonth(selectedDate.month)} ${selectedDate.year}";
    String dbDateQuery = _getDBDateString(selectedDate);

    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new, color: primaryBlue, size: 20), onPressed: () => Navigator.pop(context)),
        title: Text("Pantau Rekor Latihan", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 16)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity, padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))]),
              child: Row(
                children: [
                  Container(
                    width: 75, height: 75,
                    decoration: BoxDecoration(color: bgSoft, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(widget.imagePath, fit: BoxFit.contain, errorBuilder: (c, e, s) => Icon(Icons.fitness_center_rounded, color: Colors.grey[400], size: 30)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.exerciseName, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue, height: 1.2)),
                        const SizedBox(height: 5),
                        Text("Catatan angkatan hari ini", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey[500])),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            GestureDetector(
              onTap: _openPremiumCalendar, 
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                decoration: BoxDecoration(
                  color: primaryBlue,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: primaryBlue.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 5))],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.calendar_month_rounded, color: Colors.white, size: 20),
                    const SizedBox(width: 12),
                    Text(formattedDate.toUpperCase(), style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 35),

            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('progress_latihan')
                  .where('user_id', isEqualTo: currentUserId) // 🔥 FILTER MILIK SENDIRI 🔥
                  .where('exercise_name', isEqualTo: widget.exerciseName)
                  .where('date_string', isEqualTo: dbDateQuery)
                  .snapshots(),
              builder: (BuildContext streamCtx, AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError || !snapshot.hasData || snapshot.data == null) {
                  return Center(child: Text("Terjadi kesalahan sistem.", style: GoogleFonts.inter(color: Colors.red)));
                }

                var docs = snapshot.data!.docs.toList();
                
                List<Map<String, dynamic>> progressData = docs.map((doc) {
                  Map<String, dynamic> data = Map<String, dynamic>.from(doc.data() as Map<String, dynamic>);
                  data['id'] = doc.id; 
                  return data;
                }).toList();

                progressData.sort((a, b) {
                  String setStrA = a['set'] ?? "0";
                  String setStrB = b['set'] ?? "0";
                  int setA = int.tryParse(setStrA.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
                  int setB = int.tryParse(setStrB.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
                  return setA.compareTo(setB);
                });

                double maxLoad = 0;
                for (var item in progressData) {
                  double load = (item["load"] ?? 0).toDouble();
                  if (load > maxLoad) maxLoad = load;
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (progressData.isNotEmpty) ...[
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))]),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.layers_rounded, color: primaryBlue, size: 16),
                                      const SizedBox(width: 8),
                                      Text("Total Set", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[600])),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text("${progressData.length} Set", style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w900, color: primaryBlue)),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))]),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.fitness_center_rounded, color: Colors.orange[700], size: 16),
                                      const SizedBox(width: 8),
                                      Text("Beban Maks", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[600])),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text("${maxLoad.toInt()} KG", style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w900, color: primaryBlue)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                    ],

                    Text("Riwayat Set Angkatan", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                    const SizedBox(height: 15),

                    progressData.isEmpty
                        ? Container(
                            width: double.infinity, padding: const EdgeInsets.all(40), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
                            child: Column(
                              children: [
                                Icon(Icons.history_rounded, size: 40, color: Colors.grey[300]),
                                const SizedBox(height: 10),
                                Text("Belum ada rekor latihan.", style: GoogleFonts.inter(color: Colors.grey[500], fontWeight: FontWeight.w500)),
                              ],
                            ),
                          )
                        : ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: progressData.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 12),
                            itemBuilder: (BuildContext listCtx, int index) {
                              final data = progressData[index];
                              return Container(
                                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[100]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))]),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 45, height: 45, decoration: BoxDecoration(color: primaryBlue.withValues(alpha: 0.08), shape: BoxShape.circle),
                                        child: Center(child: Text(data["set"]?.replaceAll(RegExp(r'[^0-9]'), '') ?? "?", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue))),
                                      ),
                                      const SizedBox(width: 15),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("${data["load"]} KG", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Icon(Icons.repeat_rounded, color: Colors.orange[700], size: 14),
                                                const SizedBox(width: 4),
                                                Text(data["reps"] ?? "0 reps", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[600])),
                                                const SizedBox(width: 12),
                                                Icon(Icons.access_time_filled, color: Colors.grey[400], size: 14),
                                                const SizedBox(width: 4),
                                                Text(data["time"] ?? "00:00:00", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey[500])),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                                        child: IconButton(
                                          icon: Icon(Icons.delete_outline_rounded, color: Colors.red[400], size: 20),
                                          onPressed: () => _deleteData(data["id"]),
                                          constraints: const BoxConstraints(), padding: const EdgeInsets.all(10),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                    const SizedBox(height: 40),

                    Text("Grafik Volume Latihan", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                    const SizedBox(height: 5),
                    Text("Perkembangan tenaga otot (Beban x Repetisi).", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey[500])),
                    const SizedBox(height: 15),

                    Container(
                      width: double.infinity, height: 280, padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))]),
                      child: progressData.isEmpty
                          ? Center(child: Text("Grafik istirahat dulu.", style: GoogleFonts.inter(color: Colors.grey, fontWeight: FontWeight.w500)))
                          : CustomPaint(
                              painter: LineChartPainter(data: progressData, lineColor: primaryBlue, exerciseName: widget.exerciseName),
                            ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ========================================================
// CUSTOM PAINTER GRAFIK: LOGIKA SAINS GYM (ADAPTIVE VOLUME)
// ========================================================
class LineChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final Color lineColor;
  final String exerciseName;

  LineChartPainter({required this.data, required this.lineColor, required this.exerciseName});

  int _extractReps(String repsText) {
    if (repsText.toLowerCase().contains("failure")) return 15; 
    int? parsed = int.tryParse(repsText.replaceAll(RegExp(r'[^0-9]'), ''));
    return parsed != null && parsed > 0 ? parsed : 1;
  }

  bool _isDumbbellExercise() {
    String name = exerciseName.toLowerCase();
    if (name.contains("dumbbell") || name.contains("sepasang") || name.contains("fly")) {
      return true;
    }
    return false;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final axisPaint = Paint()..color = Colors.grey[300]!..strokeWidth = 2.0..style = PaintingStyle.stroke;
    final linePaint = Paint()..color = lineColor..strokeWidth = 3.5..strokeJoin = StrokeJoin.round..strokeCap = StrokeCap.round..style = PaintingStyle.stroke;
    final dotPaint = Paint()..color = Colors.orange[700]!..style = PaintingStyle.fill;
    final textStyle = GoogleFonts.inter(color: Colors.grey[500], fontSize: 10, fontWeight: FontWeight.bold);

    const paddingLeft = 45.0;
    const paddingBottom = 30.0;
    const paddingTop = 25.0;

    canvas.drawLine(const Offset(paddingLeft, paddingTop), Offset(paddingLeft, size.height - paddingBottom), axisPaint); 
    canvas.drawLine(Offset(paddingLeft, size.height - paddingBottom), Offset(size.width, size.height - paddingBottom), axisPaint); 

    canvas.save();
    canvas.translate(15, size.height / 2 + 30);
    canvas.rotate(-pi / 2);
    TextPainter(text: TextSpan(text: "VOL. OTOT", style: textStyle), textDirection: TextDirection.ltr)..layout()..paint(canvas, Offset.zero);
    canvas.restore();

    TextPainter(text: TextSpan(text: "SET KE-", style: textStyle), textDirection: TextDirection.ltr)..layout()..paint(canvas, Offset(size.width / 2 - 10, size.height - 12));

    double maxVolume = 0;
    List<double> volumes = []; 

    for (var item in data) {
      double load = (item["load"] ?? 0).toDouble();
      int reps = _extractReps(item["reps"] ?? "1");
      
      if (_isDumbbellExercise()) {
        load = load * 2;
      }

      double volume = load * reps;
      volumes.add(volume);
      if (volume > maxVolume) maxVolume = volume;
    }
    maxVolume = maxVolume * 1.3; 
    if (maxVolume == 0) maxVolume = 1; 

    List<Offset> points = [];
    double xSpacing = (size.width - paddingLeft - 30) / (data.length > 1 ? data.length - 1 : 1);

    for (int i = 0; i < data.length; i++) {
      double x = data.length == 1 ? (size.width + paddingLeft) / 2 : paddingLeft + 15 + (i * xSpacing);
      double currentVolume = volumes[i];
      
      double y = size.height - paddingBottom - ((currentVolume / maxVolume) * (size.height - paddingBottom - paddingTop));
      points.add(Offset(x, y));

      TextPainter(text: TextSpan(text: "${i + 1}", style: textStyle), textDirection: TextDirection.ltr)..layout()..paint(canvas, Offset(x - 3, size.height - paddingBottom + 8));
        
      double rawLoad = (data[i]["load"] ?? 0).toDouble();
      String multiplierText = _isDumbbellExercise() ? "(2x)" : "";
      String loadText = "${rawLoad.toInt()}kg $multiplierText\nx ${_extractReps(data[i]["reps"] ?? "1")}";
      
      TextPainter(
        text: TextSpan(text: loadText, style: GoogleFonts.inter(color: Colors.orange[800], fontSize: 10, fontWeight: FontWeight.w900)), 
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr
      )..layout()..paint(canvas, Offset(x - 20, y - 30));
    }

    if (points.length > 1) {
      Path path = Path();
      path.moveTo(points[0].dx, points[0].dy);
      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      canvas.drawPath(path, linePaint);
    }
    
    for(var point in points) {
      canvas.drawCircle(point, 6, dotPaint);
      canvas.drawCircle(point, 3, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}