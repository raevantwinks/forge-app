import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 WAJIB BUAT SINKRON AKUN 🔥

class ProgressCuttingPage extends StatefulWidget {
  const ProgressCuttingPage({super.key});

  @override
  State<ProgressCuttingPage> createState() => _ProgressCuttingPageState();
}

class _ProgressCuttingPageState extends State<ProgressCuttingPage> {
  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA); 
  
  DateTime selectedDate = DateTime.now();
  final DateTime today = DateTime.now();
  DateTime logMonth = DateTime(DateTime.now().year, DateTime.now().month, 1);

  // 🔥 AMBIL ID LOGIN ASLI BIAR GAK NYAMPUR SAMA ORANG LAIN 🔥
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";

  String? gender;
  String? activity;
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  @override
  void dispose() {
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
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

  Future<void> _openPremiumCalendar() async {
    DateTime viewMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    DateTime todayOnly = DateTime(today.year, today.month, today.day);

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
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
                      itemBuilder: (context, index) {
                        if (index < firstWeekday - 1) return const SizedBox(); 
                        int day = index - firstWeekday + 2;
                        DateTime cellDate = DateTime(viewMonth.year, viewMonth.month, day);
                        bool isFuture = cellDate.isAfter(todayOnly);
                        bool isSelected = selectedDate.year == viewMonth.year && selectedDate.month == viewMonth.month && selectedDate.day == day;
                        bool isToday = cellDate.year == todayOnly.year && cellDate.month == todayOnly.month && cellDate.day == todayOnly.day;

                        return GestureDetector(
                          onTap: isFuture ? null : () {
                            setState(() => selectedDate = cellDate);
                            Navigator.pop(context); 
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

  bool _isFormValid() {
    return gender != null && activity != null && _ageController.text.isNotEmpty && _weightController.text.isNotEmpty && _heightController.text.isNotEmpty;
  }

  Future<void> _updateCuttingData() async {
    if (!_isFormValid()) {
      _showCustomToast("Isi semua data dulu biar akurat bro!");
      return;
    }

    double w = double.tryParse(_weightController.text.replaceAll(",", ".")) ?? 0;
    double h = double.tryParse(_heightController.text.replaceAll(",", ".")) ?? 0;
    int a = int.tryParse(_ageController.text) ?? 0;

    if (w <= 0 || h <= 0 || a <= 0) return _showCustomToast("Masukkan angka yang masuk akal ya!");

    double bmr = (10 * w) + (6.25 * h) - (5 * a);
    bmr = gender == "Pria" ? bmr + 5 : bmr - 161;

    double multiplier = 1.2; 
    if (activity == "Jalan santai, 1-3 hari/minggu") {
      multiplier = 1.375;
    } else if (activity == "Gym/Olahraga intens, 3-5 hari/minggu") multiplier = 1.55;
    else if (activity == "Atlet/Latihan fisik berat, 6-7 hari/minggu") multiplier = 1.725;
    
    double tdee = bmr * multiplier;

    int calDaily = tdee.round();
    int proDaily = (w * 1.6).round(); 
    int fatDaily = ((tdee * 0.25) / 9).round(); 

    int calCut = (tdee - 500).round(); 
    if (calCut < 1200) calCut = 1200; 
    
    int proCut = (w * 2.2).round(); 
    int fatCut = ((calCut * 0.25) / 9).round(); 
    
    double water = w * 0.033; 

    try {
      await FirebaseFirestore.instance.collection('progress_cutting').add({
        'user_id': currentUserId, // 🔥 TANDAIN PUNYA AKUNMU 🔥
        'date_string': _getDBDateString(selectedDate), 
        'month_year': _getDBMonthYearString(selectedDate),
        'timestamp': FieldValue.serverTimestamp(),
        'height_cm': h,
        'cal_daily': calDaily, 
        'pro_daily': proDaily, 
        'fat_daily': fatDaily,
        'cal_cut': calCut, 
        'pro_cut': proCut, 
        'fat_cut': fatCut,
        'water': double.parse(water.toStringAsFixed(1)), 
        'day': selectedDate.day,
      });

      _ageController.clear(); _weightController.clear(); _heightController.clear();
      setState(() { gender = null; activity = null; });
      FocusScope.of(context).unfocus();
      _showCustomToast("Data Cutting berhasil dihitung & diupdate!", isSuccess: true);
    } catch (e) {
      _showCustomToast("Gagal menyimpan data: $e");
    }
  }

  void _showGenderPicker() {
    showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24), decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text("Pilih Jenis Kelamin", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
              const SizedBox(height: 20),
              _buildSelectionTile("Pria", Icons.male_rounded, gender == "Pria", () { setState(() => gender = "Pria"); Navigator.pop(context); }),
              const SizedBox(height: 10),
              _buildSelectionTile("Wanita", Icons.female_rounded, gender == "Wanita", () { setState(() => gender = "Wanita"); Navigator.pop(context); }),
              const SizedBox(height: 20),
            ],
          ),
        );
      }
    );
  }

  void _showActivityPicker() {
    final activities = ["Kerja kantoran, banyak duduk", "Jalan santai, 1-3 hari/minggu", "Gym/Olahraga intens, 3-5 hari/minggu", "Atlet/Latihan fisik berat, 6-7 hari/minggu"];
    showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24), decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text("Tingkat Aktivitas", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
              const SizedBox(height: 15),
              ...activities.map((act) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildSelectionTile(act, Icons.directions_run_rounded, activity == act, () { setState(() => activity = act); Navigator.pop(context); }),
              )),
              const SizedBox(height: 10),
            ],
          ),
        );
      }
    );
  }

  Widget _buildSelectionTile(String text, IconData icon, bool isSelected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap, borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(color: isSelected ? primaryBlue.withValues(alpha: 0.05) : Colors.grey[50], borderRadius: BorderRadius.circular(12), border: Border.all(color: isSelected ? primaryBlue : Colors.transparent, width: 1.5)),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? primaryBlue : Colors.grey[500]),
            const SizedBox(width: 15),
            Expanded(child: Text(text, style: GoogleFonts.inter(fontSize: 14, fontWeight: isSelected ? FontWeight.bold : FontWeight.w600, color: isSelected ? primaryBlue : Colors.grey[700]))),
            if (isSelected) Icon(Icons.check_circle_rounded, color: primaryBlue),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({required String label, required IconData icon, TextEditingController? controller, String? value, VoidCallback? onTap, bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))]),
          child: TextField(
            controller: controller, enabled: onTap == null,
            keyboardType: isNumber ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
            style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: primaryBlue),
            decoration: InputDecoration(
              hintText: value ?? label,
              hintStyle: GoogleFonts.inter(fontSize: 14, fontWeight: value != null ? FontWeight.bold : FontWeight.w500, color: value != null ? primaryBlue : Colors.grey[400]),
              prefixIcon: Icon(icon, color: primaryBlue.withValues(alpha: 0.5)),
              border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
            onChanged: (v) => setState(() {}), 
          ),
        ),
      ),
    );
  }

  Widget _buildModernCard(String title, String value, String subtitle, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withValues(alpha: 0.15), shape: BoxShape.circle), child: Icon(icon, color: color, size: 18)),
              const SizedBox(width: 10),
              Text(title, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey[600])),
            ],
          ),
          const SizedBox(height: 12),
          Text(value, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w900, color: primaryBlue)),
          Text(subtitle, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey[400])),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = "${selectedDate.day} ${_getIndonesianMonth(selectedDate.month)} ${selectedDate.year}";
    String logMonthString = "${_getIndonesianMonth(logMonth.month).toUpperCase()} ${logMonth.year}";

    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        backgroundColor: bgSoft, elevation: 0, centerTitle: false,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new, color: primaryBlue, size: 20), onPressed: () => Navigator.pop(context)),
        title: Text("Kalkulator Cutting", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: _openPremiumCalendar, 
              child: Container(
                width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                decoration: BoxDecoration(color: primaryBlue, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: primaryBlue.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 5))]),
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
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Target Nutrisi Harian", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(8)), child: Text("TERBARU", style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green[700]))),
              ],
            ),
            const SizedBox(height: 15),
            
            StreamBuilder<QuerySnapshot>(
              // 🔥 FILTER TARGETNYA BIAR PUNYA KAMU SENDIRI 🔥
              stream: FirebaseFirestore.instance.collection('progress_cutting')
                  .where('user_id', isEqualTo: currentUserId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                
                var docs = snapshot.data?.docs ?? [];
                if (docs.isEmpty) {
                  return Container(
                    width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
                    child: Column(
                      children: [
                        Icon(Icons.monitor_weight_rounded, size: 40, color: Colors.grey[300]),
                        const SizedBox(height: 10),
                        Text("Belum ada target kalkulasi.", textAlign: TextAlign.center, style: GoogleFonts.inter(color: Colors.grey[500], fontSize: 13, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  );
                }

                // Sort manual biar data terbaru di atas
                docs.sort((a, b) => (b.data() as Map<String, dynamic>)['timestamp'].compareTo((a.data() as Map<String, dynamic>)['timestamp']));
                var data = docs.first.data() as Map<String, dynamic>;

                return Column(
                  children: [
                    GridView.count(
                      crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 1.2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _buildModernCard("Kalori", "${data['cal_cut']}", "Kcal / Hari", Icons.local_fire_department_rounded, Colors.orange),
                        _buildModernCard("Protein", "${data['pro_cut']}g", "Menjaga Otot", Icons.fitness_center_rounded, Colors.red),
                        _buildModernCard("Lemak", "${data['fat_cut']}g", "Lemak Sehat", Icons.water_drop_rounded, Colors.amber),
                        _buildModernCard("Air", "${data['water']}L", "Minum Harian", Icons.local_drink_rounded, Colors.blue),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Container(
                      width: double.infinity, padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline_rounded, color: Colors.blue[700], size: 20),
                          const SizedBox(width: 10),
                          Expanded(child: Text("Kalori Maintenance (Tanpa Diet): ${data['cal_daily']} Kcal", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.blue[800]))),
                        ],
                      ),
                    )
                  ],
                );
              },
            ),
            const SizedBox(height: 35),

            Text("Update Data Badan", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
            const SizedBox(height: 5),
            Text("Hitung ulang jika berat badanmu berubah.", style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 13, fontWeight: FontWeight.w500)),
            const SizedBox(height: 20),

            _buildInputField(label: "Jenis Kelamin", icon: Icons.wc_rounded, value: gender, onTap: _showGenderPicker),
            _buildInputField(label: "Umur (Tahun)", icon: Icons.cake_rounded, controller: _ageController, isNumber: true),
            _buildInputField(label: "Berat Badan (KG)", icon: Icons.scale_rounded, controller: _weightController, isNumber: true),
            _buildInputField(label: "Tinggi Badan (CM)", icon: Icons.height_rounded, controller: _heightController, isNumber: true),
            _buildInputField(label: "Aktivitas Fisik", icon: Icons.directions_run_rounded, value: activity?.split(",")[0], onTap: _showActivityPicker), 
            
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: _isFormValid() ? _updateCuttingData : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isFormValid() ? primaryBlue : Colors.grey[300], 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), 
                  elevation: _isFormValid() ? 5 : 0, shadowColor: primaryBlue.withValues(alpha: 0.4)
                ),
                child: Text("HITUNG & UPDATE", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: _isFormValid() ? Colors.white : Colors.grey[500], letterSpacing: 1)),
              ),
            ),
            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Riwayat", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
                Row(
                  children: [
                    GestureDetector(onTap: () => setState(() => logMonth = DateTime(logMonth.year, logMonth.month - 1, 1)), child: Icon(Icons.chevron_left, color: primaryBlue, size: 24)),
                    Text(logMonthString, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: primaryBlue)),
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
                stream: FirebaseFirestore.instance.collection('progress_cutting')
                    .where('user_id', isEqualTo: currentUserId)
                    .where('month_year', isEqualTo: _getDBMonthYearString(logMonth))
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                  
                  var docs = snapshot.data?.docs ?? [];
                  docs.sort((a, b) => (a['date_string'] as String).compareTo(b['date_string'] as String));

                  if (docs.isEmpty) return Center(child: Text("Kosong. Ayo catat progressmu!", style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[400], fontWeight: FontWeight.w500)));

                  return ListView.separated(
                    padding: const EdgeInsets.all(10),
                    physics: const BouncingScrollPhysics(),
                    itemCount: docs.length,
                    separatorBuilder: (context, index) => Divider(color: Colors.grey[100], height: 1),
                    itemBuilder: (context, index) {
                      var data = docs[index].data() as Map<String, dynamic>;
                      int day = data['day'] ?? 1;
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                        leading: Container(
                          padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.green.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                          child: Text(day.toString().padLeft(2, '0'), style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.green[700])),
                        ),
                        title: Text("${data['cal_cut']} Kcal", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w800, color: primaryBlue)),
                        subtitle: Text("${data['pro_cut']}g Protein • ${data['fat_cut']}g Lemak", style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[500], fontWeight: FontWeight.w500)),
                        trailing: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey[300]),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 15),

            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CuttingLogDetailPage(logMonth: logMonth, currentUserId: currentUserId))),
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

class CuttingLogDetailPage extends StatelessWidget {
  final DateTime logMonth;
  final String currentUserId; // 🔥 OPER ID DARI HALAMAN SEBELUMNYA 🔥
  const CuttingLogDetailPage({super.key, required this.logMonth, required this.currentUserId});

  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA);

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
        title: Text("Riwayat Cutting $monthStr", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 16)),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // 🔥 FILTER RIWAYAT DETAIL JUGA BIAR AMAN 🔥
        stream: FirebaseFirestore.instance.collection('progress_cutting')
            .where('user_id', isEqualTo: currentUserId)
            .where('month_year', isEqualTo: _getDBMonthYearString(logMonth))
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          
          var docs = snapshot.data?.docs ?? [];
          docs.sort((a, b) => (a.data() as Map<String, dynamic>)['date_string'].compareTo((b.data() as Map<String, dynamic>)['date_string']));
          
          if (docs.isEmpty) {
             return Center(child: Text("Belum ada data bulan ini.", style: GoogleFonts.inter(color: Colors.grey, fontWeight: FontWeight.w500)));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            physics: const BouncingScrollPhysics(),
            itemCount: docs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;

              return Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 5))]),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  leading: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.green.withValues(alpha: 0.1), shape: BoxShape.circle),
                    child: Text("${data['day']}", style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: Colors.green[700], fontSize: 16)),
                  ),
                  title: Text("${data['cal_cut']} Kcal", style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: primaryBlue, fontSize: 16)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text("${data['pro_cut']}g Protein • ${data['fat_cut']}g Lemak", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey[600])),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete_outline_rounded, color: Colors.red[300]),
                    onPressed: () async {
                      await FirebaseFirestore.instance.collection('progress_cutting').doc(doc.id).delete();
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