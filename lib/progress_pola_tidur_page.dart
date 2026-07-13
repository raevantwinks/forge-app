import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 WAJIB BUAT SINKRON AKUN 🔥
import 'package:flutter/cupertino.dart'; 

class ProgressPolaTidurPage extends StatefulWidget {
  const ProgressPolaTidurPage({super.key});

  @override
  State<ProgressPolaTidurPage> createState() => _ProgressPolaTidurPageState();
}

class _ProgressPolaTidurPageState extends State<ProgressPolaTidurPage> {
  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA); 
  final Color sleepAccent = const Color(0xFF4F46E5); 
  
  DateTime logMonth = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime inputDate = DateTime.now();
  final DateTime today = DateTime.now();

  // 🔥 TARIK ID LOGIN ASLI 🔥
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";

  TimeOfDay? sleepStartTime;
  TimeOfDay? sleepEndTime;
  String durationString = "";

  @override
  void dispose() {
    super.dispose();
  }

  String _getIndonesianMonth(int month) {
    const months = ["Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli", "Agustus", "September", "Oktober", "November", "Desember"];
    return months[month - 1];
  }

  String _getDBDateString(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  String _getDBMonthYearString(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}";
  }

  String _formatTime(TimeOfDay time) {
    String period = time.period == DayPeriod.am ? "AM" : "PM";
    int hr = time.hourOfPeriod;
    if (hr == 0) hr = 12; 
    String h = hr.toString().padLeft(2, '0');
    String m = time.minute.toString().padLeft(2, '0');
    return "$h.$m $period";
  }

  void _calculateDuration() {
    if (sleepStartTime == null || sleepEndTime == null) return;

    int startMins = sleepStartTime!.hour * 60 + sleepStartTime!.minute;
    int endMins = sleepEndTime!.hour * 60 + sleepEndTime!.minute;

    if (endMins <= startMins) {
      endMins += 24 * 60; 
    }

    int diffMins = endMins - startMins;
    int h = diffMins ~/ 60;
    int m = diffMins % 60;

    setState(() {
      durationString = "$h Jam ${m > 0 ? '$m Menit' : ''}".trim();
    });
  }

  void _openMonthYearPicker() {
    int tempYear = logMonth.year;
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
                        IconButton(icon: Icon(Icons.chevron_left, color: primaryBlue, size: 28), onPressed: () => setStateDialog(() => tempYear--)),
                        Text("$tempYear", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: primaryBlue)),
                        IconButton(icon: Icon(Icons.chevron_right, color: primaryBlue, size: 28), onPressed: () => setStateDialog(() => tempYear++)),
                      ],
                    ),
                    const SizedBox(height: 15),
                    GridView.builder(
                      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 2, crossAxisSpacing: 10, mainAxisSpacing: 15),
                      itemCount: 12,
                      itemBuilder: (BuildContext gridCtx, int index) {
                        int monthNum = index + 1;
                        bool isSelected = logMonth.year == tempYear && logMonth.month == monthNum;
                        return GestureDetector(
                          onTap: () {
                            setState(() => logMonth = DateTime(tempYear, monthNum, 1));
                            Navigator.pop(dialogCtx);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(color: isSelected ? primaryBlue : Colors.grey[50], borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey[200]!)),
                            child: Center(child: Text(_getIndonesianMonth(monthNum).substring(0, 3).toUpperCase(), style: GoogleFonts.inter(fontSize: 13, fontWeight: isSelected ? FontWeight.bold : FontWeight.w600, color: isSelected ? Colors.white : primaryBlue))),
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

  void _openDailyDatePicker() {
    DateTime viewMonth = DateTime(inputDate.year, inputDate.month, 1);
    DateTime todayOnly = DateTime(today.year, today.month, today.day);

    showDialog(
      context: context,
      builder: (BuildContext dialogCtx) {
        return StatefulBuilder(
          builder: (BuildContext stateCtx, StateSetter setStateDialog) {
            int daysInMonth = DateTime(viewMonth.year, viewMonth.month + 1, 0).day;
            int firstWeekday = viewMonth.weekday; 

            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)), backgroundColor: Colors.white,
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
                      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, childAspectRatio: 1, crossAxisSpacing: 4, mainAxisSpacing: 4),
                      itemCount: daysInMonth + firstWeekday - 1,
                      itemBuilder: (BuildContext gridCtx, int index) {
                        if (index < firstWeekday - 1) return const SizedBox(); 
                        int day = index - firstWeekday + 2;
                        DateTime cellDate = DateTime(viewMonth.year, viewMonth.month, day);
                        bool isFuture = cellDate.isAfter(todayOnly);
                        bool isSelected = inputDate.year == viewMonth.year && inputDate.month == viewMonth.month && inputDate.day == day;
                        bool isToday = cellDate.year == todayOnly.year && cellDate.month == todayOnly.month && cellDate.day == todayOnly.day;

                        return GestureDetector(
                          onTap: isFuture ? null : () {
                            setState(() => inputDate = cellDate);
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

  Future<TimeOfDay?> _showScrollTimePicker(String title, TimeOfDay initialTime) async {
    if (!mounted) return null;
    TimeOfDay pickedTime = initialTime;
    int selectedHour = initialTime.hour;
    int selectedMinute = initialTime.minute;

    await showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent,
      builder: (BuildContext sheetCtx) {
        return Container(
          height: 380, padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(
            children: [
              Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text(title, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
              const SizedBox(height: 20),
              Expanded(
                child: CupertinoTheme(
                  data: CupertinoThemeData(textTheme: CupertinoTextThemeData(dateTimePickerTextStyle: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold, color: primaryBlue))),
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.time,
                    initialDateTime: DateTime(2020, 1, 1, initialTime.hour, initialTime.minute),
                    onDateTimeChanged: (DateTime newTime) {
                      selectedHour = newTime.hour;
                      selectedMinute = newTime.minute;
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity, height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      pickedTime = TimeOfDay(hour: selectedHour, minute: selectedMinute);
                      Navigator.pop(sheetCtx);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), elevation: 3, shadowColor: primaryBlue.withValues(alpha: 0.3)),
                    child: Text("SIMPAN JAM", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1)),
                  ),
                ),
              ),
            ],
          ),
        );
      }
    );
    return pickedTime;
  }

  void _showCustomTimeMenu() {
    TimeOfDay tempStart = sleepStartTime ?? const TimeOfDay(hour: 22, minute: 0);
    TimeOfDay tempEnd = sleepEndTime ?? const TimeOfDay(hour: 6, minute: 0);

    showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
      builder: (BuildContext sheetCtx) {
        return StatefulBuilder(
          builder: (BuildContext stateCtx, StateSetter setModalState) {
            return Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
                  const SizedBox(height: 20),
                  Text("Atur Waktu Tidur", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                  const SizedBox(height: 30),

                  Container(
                    padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: bgSoft, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: sleepAccent.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(Icons.nights_stay_rounded, color: sleepAccent, size: 20)),
                            const SizedBox(width: 15),
                            Text("Mulai Tidur", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: primaryBlue)),
                          ],
                        ),
                        GestureDetector(
                          onTap: () async {
                            TimeOfDay? picked = await _showScrollTimePicker("Pilih Jam Tidur", tempStart);
                            if (picked != null) setModalState(() => tempStart = picked);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey[300]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5, offset: const Offset(0, 2))]),
                            child: Text(_formatTime(tempStart), style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w900, color: primaryBlue)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: bgSoft, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(Icons.wb_sunny_rounded, color: Colors.orange[700], size: 20)),
                            const SizedBox(width: 15),
                            Text("Bangun Tidur", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: primaryBlue)),
                          ],
                        ),
                        GestureDetector(
                          onTap: () async {
                            TimeOfDay? picked = await _showScrollTimePicker("Pilih Jam Bangun", tempEnd);
                            if (picked != null) setModalState(() => tempEnd = picked);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey[300]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5, offset: const Offset(0, 2))]),
                            child: Text(_formatTime(tempEnd), style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w900, color: primaryBlue)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity, height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          sleepStartTime = tempStart;
                          sleepEndTime = tempEnd;
                        });
                        _calculateDuration();
                        Navigator.pop(sheetCtx);
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), elevation: 3, shadowColor: primaryBlue.withValues(alpha: 0.3)),
                      child: Text("SIMPAN JADWAL", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1)),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
                ],
              ),
            );
          }
        );
      }
    );
  }

  void _showCustomToast(String message, {bool isSuccess = false}) {
    if (!mounted) return;
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (BuildContext overlayCtx) => Positioned(
        top: 60.0, left: 24.0, right: 24.0,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder(
            duration: const Duration(milliseconds: 400), curve: Curves.easeOutBack, tween: Tween<double>(begin: -50, end: 0),
            builder: (BuildContext animCtx, double value, child) {
              double currentOpacity = ((value + 50) / 50).clamp(0.0, 1.0);
              return Transform.translate(offset: Offset(0, value), child: Opacity(opacity: currentOpacity, child: child));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(color: isSuccess ? Colors.green[700] : primaryBlue, borderRadius: BorderRadius.circular(30), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 15, offset: Offset(0, 5))]),
              child: Row(
                children: [
                  Icon(isSuccess ? Icons.check_circle : Icons.error_outline, color: Colors.white, size: 24),
                  const SizedBox(width: 12),
                  Expanded(child: Text(message, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 3), () => entry.remove());
  }

  Future<void> _updateSleepData() async {
    if (sleepStartTime == null || sleepEndTime == null || durationString.isEmpty) {
      _showCustomToast("Pilih jam tidur dan bangun dulu bro!");
      return;
    }

    try {
      await FirebaseFirestore.instance.collection('progress_tidur').add({
        'user_id': currentUserId, // 🔥 TANDAIN PUNYA AKUNMU 🔥
        'date_string': _getDBDateString(inputDate), 
        'month_year': _getDBMonthYearString(inputDate),
        'timestamp': FieldValue.serverTimestamp(),
        'day': inputDate.day,
        'start_time': _formatTime(sleepStartTime!),
        'end_time': _formatTime(sleepEndTime!),
        'duration': durationString,
      });

      if (!mounted) return;

      setState(() {
        sleepStartTime = null;
        sleepEndTime = null;
        durationString = "";
      });
      _showCustomToast("Kualitas tidur berhasil dicatat!", isSuccess: true);
    } catch (e) {
      if (!mounted) return;
      _showCustomToast("Gagal menyimpan data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    String logMonthStr = "${_getIndonesianMonth(logMonth.month).toUpperCase()} ${logMonth.year}";
    String inputDateStr = "${inputDate.day} ${_getIndonesianMonth(inputDate.month).toUpperCase()} ${inputDate.year}";

    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft, elevation: 0, centerTitle: false,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new, color: primaryBlue, size: 20), onPressed: () => Navigator.pop(context)),
        title: Text("Pola Tidur", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity, padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))]),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Catat Waktu\nTidurmu", style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w900, color: primaryBlue, height: 1.2)),
                        const SizedBox(height: 8),
                        Text("Istirahat yang cukup adalah kunci otot berkembang.", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey[500], height: 1.4)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  Image.asset('assets/images/sleep_hero.png', width: 100, height: 100, fit: BoxFit.contain, errorBuilder: (c,e,s) => Container(width: 100, height: 100, decoration: BoxDecoration(color: sleepAccent.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(Icons.nights_stay_rounded, color: sleepAccent, size: 40))),
                ],
              ),
            ),
            const SizedBox(height: 30),

            Text("Input Data Hari Ini", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
            const SizedBox(height: 15),

            GestureDetector(
              onTap: _openDailyDatePicker, 
              child: Container(
                width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))]),
                child: Row(
                  children: [
                    Icon(Icons.calendar_month_rounded, color: primaryBlue, size: 20), 
                    const SizedBox(width: 15),
                    Expanded(child: Text("Tanggal Pencatatan", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey[600]))),
                    Text(inputDateStr, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w900, color: primaryBlue)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),

            GestureDetector(
              onTap: _showCustomTimeMenu, 
              child: Container(
                width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))]),
                child: Row(
                  children: [
                    Icon(Icons.access_time_rounded, color: primaryBlue, size: 20), 
                    const SizedBox(width: 15),
                    Expanded(child: Text(durationString.isEmpty ? "Atur Jam Tidur" : "${_formatTime(sleepStartTime!)} - ${_formatTime(sleepEndTime!)}", style: GoogleFonts.inter(fontSize: 14, fontWeight: durationString.isEmpty ? FontWeight.w600 : FontWeight.w900, color: durationString.isEmpty ? Colors.grey[600] : primaryBlue))),
                    Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey[400]),
                  ],
                ),
              ),
            ),
            
            if (durationString.isNotEmpty) ...[
              const SizedBox(height: 15),
              Container(
                width: double.infinity, padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(gradient: LinearGradient(colors: [sleepAccent, primaryBlue]), borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: sleepAccent.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 5))]),
                child: Row(
                  children: [
                    Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle), child: const Icon(Icons.bedtime_rounded, color: Colors.white, size: 28)),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Total Durasi Tidur", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white70)),
                          Text(durationString, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: durationString.isEmpty ? null : _updateSleepData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: durationString.isEmpty ? Colors.grey[300] : primaryBlue, 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), 
                  elevation: durationString.isEmpty ? 0 : 5, shadowColor: primaryBlue.withValues(alpha: 0.4)
                ),
                child: Text("CATAT SEKARANG", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: durationString.isEmpty ? Colors.grey[500] : Colors.white, letterSpacing: 1)),
              ),
            ),
            const SizedBox(height: 40),

            // ==========================================
            // RIWAYAT (FILTERED BY USER ID) 🔥
            // ==========================================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Riwayat", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                Row(
                  children: [
                    GestureDetector(onTap: () => setState(() => logMonth = DateTime(logMonth.year, logMonth.month - 1, 1)), child: Icon(Icons.chevron_left, color: primaryBlue, size: 24)),
                    GestureDetector(
                      onTap: _openMonthYearPicker,
                      child: Text(logMonthStr, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: primaryBlue)),
                    ),
                    GestureDetector(onTap: () => setState(() => logMonth = DateTime(logMonth.year, logMonth.month + 1, 1)), child: Icon(Icons.chevron_right, color: primaryBlue, size: 24)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),

            Container(
              height: 250, 
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 5))]),
              child: StreamBuilder<QuerySnapshot>(
                // 🔥 FILTER RIWAYAT BIAR PUNYA KAMU SENDIRI 🔥
                stream: FirebaseFirestore.instance.collection('progress_tidur')
                    .where('user_id', isEqualTo: currentUserId)
                    .where('month_year', isEqualTo: _getDBMonthYearString(logMonth))
                    .snapshots(),
                builder: (BuildContext streamCtx, AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                  
                  var docs = snapshot.data?.docs ?? [];
                  docs.sort((a, b) => (a['date_string'] as String).compareTo(b['date_string'] as String));

                  if (docs.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.bedtime_off_rounded, color: Colors.grey[300], size: 40),
                          const SizedBox(height: 10),
                          Text("Belum ada catatan bulan ini.", style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[400], fontWeight: FontWeight.w500)),
                        ],
                      )
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(10),
                    physics: const BouncingScrollPhysics(),
                    itemCount: docs.length,
                    separatorBuilder: (context, index) => Divider(color: Colors.grey[100], height: 1),
                    itemBuilder: (BuildContext listCtx, int index) {
                      var data = docs[index].data() as Map<String, dynamic>;
                      int day = data['day'] ?? 1;
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                        leading: Container(
                          padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: sleepAccent.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                          child: Text(day.toString().padLeft(2, '0'), style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w900, color: sleepAccent)),
                        ),
                        title: Text("${data['duration']}", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w800, color: primaryBlue)),
                        subtitle: Text("${data['start_time']} - ${data['end_time']}", style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[500], fontWeight: FontWeight.w500)),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                          onPressed: () async {
                            await FirebaseFirestore.instance.collection('progress_tidur').doc(docs[index].id).delete();
                            if (!mounted) return;
                            _showCustomToast("Data dihapus", isSuccess: true);
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 15),

            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SleepLogDetailPage(logMonth: logMonth, currentUserId: currentUserId))),
                icon: const Icon(Icons.open_in_full_rounded, size: 18, color: Colors.white),
                label: Text("Buka Semua Riwayat", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white)),
                style: TextButton.styleFrom(
                  backgroundColor: primaryBlue, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 3, shadowColor: primaryBlue.withValues(alpha: 0.3)
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class SleepLogDetailPage extends StatelessWidget {
  final DateTime logMonth;
  final String currentUserId; // 🔥 OPER ID DARI HALAMAN SEBELUMNYA 🔥
  const SleepLogDetailPage({super.key, required this.logMonth, required this.currentUserId});

  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA);
  final Color sleepAccent = const Color(0xFF4F46E5);

  String _getIndonesianMonth(int month) {
    const months = ["Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli", "Agustus", "September", "Oktober", "November", "Desember"];
    return months[month - 1];
  }

  String _getDBMonthYearString(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    String monthStr = "${_getIndonesianMonth(logMonth.month)} ${logMonth.year}";

    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft, elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new, color: primaryBlue, size: 20), onPressed: () => Navigator.pop(context)),
        title: Text("Riwayat Tidur $monthStr", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 16)),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // 🔥 FILTER DETAIL JUGA BIAR AMAN 🔥
        stream: FirebaseFirestore.instance.collection('progress_tidur')
            .where('user_id', isEqualTo: currentUserId)
            .where('month_year', isEqualTo: _getDBMonthYearString(logMonth))
            .snapshots(),
        builder: (BuildContext streamCtx, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text("Error.", style: GoogleFonts.inter(color: Colors.red)));

          var docs = snapshot.data!.docs.toList();
          docs.sort((a, b) => (a['date_string'] as String).compareTo(b['date_string'] as String));
          
          if (docs.isEmpty) {
             return Center(child: Text("Belum ada data bulan ini.", style: GoogleFonts.inter(color: Colors.grey, fontWeight: FontWeight.w500)));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            physics: const BouncingScrollPhysics(),
            itemCount: docs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (BuildContext listCtx, int index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;

              return Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 5))]),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  leading: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: sleepAccent.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: Text("${data['day']}", style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: sleepAccent, fontSize: 16)),
                  ),
                  title: Text("${data['duration']}", style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: primaryBlue, fontSize: 16)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text("${data['start_time']} - ${data['end_time']}", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey[500])),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete_outline_rounded, color: Colors.red[300]),
                    onPressed: () async {
                      await FirebaseFirestore.instance.collection('progress_tidur').doc(doc.id).delete();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data tanggal ${data['day']} dihapus."), backgroundColor: Colors.red[600], behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))));
                    },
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