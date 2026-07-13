import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';
import 'dart:async'; 

// FIX: Pastikan import Firestore & Auth sudah ada
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 WAJIB TAMBAH INI

class ExerciseDetailPage extends StatefulWidget {
  final String title;
  final String videoPath;
  
  final List<String> breathingSteps;
  final List<String> formSteps;
  final String toolName;
  final String toolImagePath;
  final List<Map<String, String>> primaryMuscles;
  final List<Map<String, String>> secondaryMuscles;

  const ExerciseDetailPage({
    super.key,
    required this.title,
    required this.videoPath,
    required this.breathingSteps,
    required this.formSteps,
    required this.toolName,
    required this.toolImagePath,
    required this.primaryMuscles,
    required this.secondaryMuscles,
  });

  @override
  State<ExerciseDetailPage> createState() => _ExerciseDetailPageState();
}

class _ExerciseDetailPageState extends State<ExerciseDetailPage> {
  final Color primaryBlue = const Color(0xFF102C54);
  
  late VideoPlayerController _videoPlayerController;

  // 🔥 AMBIL ID LOGIN ASLI 🔥
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";

  String currentSet = "Set 1";
  String currentReps = "12 Reps";
  String currentWeight = "0 KG"; 
  bool isMuted = false;

  Timer? _timer;
  int _seconds = 0;
  bool isTimerRunning = false;
  String formattedTime = "00:00:00 START";

  void _startTimer() {
    if (_timer != null) _timer!.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _seconds++;
          _updateFormattedTime("RUNNING");
        });
      }
    });
    setState(() => isTimerRunning = true);
  }

  void _pauseTimer() {
    if (_timer != null) _timer!.cancel();
    setState(() {
      isTimerRunning = false;
      _updateFormattedTime("PAUSE");
    });
  }

  void _resetTimer() {
    if (_timer != null) _timer!.cancel();
    setState(() {
      _seconds = 0;
      isTimerRunning = false;
      formattedTime = "00:00:00 START";
    });
    _showCustomToast("Timer di-reset ke 0!", isSuccess: true);
  }

  void _updateFormattedTime(String status) {
    int h = (_seconds / 3600).truncate();
    int m = ((_seconds % 3600) / 60).truncate();
    int s = (_seconds % 60).truncate();

    String hours = h.toString().padLeft(2, '0');
    String minutes = m.toString().padLeft(2, '0');
    String seconds = s.toString().padLeft(2, '0');

    formattedTime = "$hours:$minutes:$seconds $status";
  }

  final TextEditingController _repsInputController = TextEditingController();
  final TextEditingController _weightInputController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    _videoPlayerController = VideoPlayerController.asset(widget.videoPath)
      ..initialize().then((_) {
        _videoPlayerController.setLooping(true);
        _videoPlayerController.setVolume(isMuted ? 0.0 : 1.0);
        _videoPlayerController.play();
        if (mounted) setState(() {});
      });
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _timer?.cancel(); 
    _repsInputController.dispose();
    _weightInputController.dispose();
    super.dispose();
  }

  void _toggleMute() {
    setState(() {
      isMuted = !isMuted;
      _videoPlayerController.setVolume(isMuted ? 0.0 : 1.0);
    });
  }

  void _showCustomToast(String message, {bool isSuccess = false}) {
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (context) => Positioned(
        top: 60.0, 
        left: 20.0,
        right: 20.0,
        child: Material(
          color: Colors.transparent,
          child: TweenAnimationBuilder(
            duration: const Duration(milliseconds: 300),
            tween: Tween<double>(begin: -50, end: 0),
            builder: (context, double value, child) {
              return Transform.translate(
                offset: Offset(0, value),
                child: Opacity(opacity: (value + 50) / 50, child: child),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isSuccess ? Colors.green[600] : primaryBlue, 
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))],
              ),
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

  // ==========================================
  // FIX: FUNGSI DATABASE FIREBASE (DENGAN USER ID)
  // ==========================================
  Future<void> _kirimDataLatihan() async {
    if (_seconds == 0) {
      _showCustomToast("Kamu belum memulai latihan! Tekan START pada timer.");
      return;
    }
    if (isTimerRunning) {
      _showCustomToast("Stop/Pause timer dulu sebelum mengirim data!");
      return;
    }

    String durasiLatihan = formattedTime.replaceAll(" PAUSE", "");
    
    double bebanAngka = 0.0;
    try {
      bebanAngka = double.parse(currentWeight.replaceAll(" KG", ""));
    } catch (e) {
      bebanAngka = 0.0;
    }

    DateTime now = DateTime.now();
    String dateString = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

    try {
      // KIRIM KE FIRESTORE DENGAN IDENTITAS! 🚀
      await FirebaseFirestore.instance.collection('progress_latihan').add({
        'user_id': currentUserId, // 🔥 SEKARANG DATA ADA PEMILIKNYA 🔥
        'exercise_name': widget.title,
        'set': currentSet,
        'reps': currentReps,
        'time': durasiLatihan,
        'load': bebanAngka,
        'date_string': dateString,
        'created_at': FieldValue.serverTimestamp(),
      });

      _showCustomToast("Berhasil! $currentSet ($currentReps) tersimpan ke Database!", isSuccess: true);
    } catch (e) {
      _showCustomToast("Gagal menyimpan data: $e");
    }
  }

  void _kirimDataBeban() {
    if (currentWeight == "0 KG" || currentWeight.isEmpty) {
      _showCustomToast("Ketik berat beban dulu sebelum mengirim!");
      return;
    }
    _showCustomToast("Berat beban $currentWeight disiapkan untuk Set ini!", isSuccess: true);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            SizedBox(
              height: 350, 
              width: double.infinity,
              child: ClipRect(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (_videoPlayerController.value.isInitialized)
                      SizedBox.expand(
                        child: FittedBox(
                          fit: BoxFit.cover,
                          child: SizedBox(
                            width: _videoPlayerController.value.size.width,
                            height: _videoPlayerController.value.size.height,
                            child: VideoPlayer(_videoPlayerController),
                          ),
                        ),
                      )
                    else
                      Container(color: Colors.grey[200], child: const Center(child: CircularProgressIndicator())),

                    Positioned(
                      top: 50, left: 20,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: Icon(Icons.arrow_back, color: primaryBlue, size: 24)),
                      ),
                    ),

                    Positioned(
                      top: 50, right: 20,
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: _toggleMute,
                            child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(8)), child: Icon(isMuted ? Icons.volume_off : Icons.volume_up, color: primaryBlue, size: 22)),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => FullScreenVideoPortraitPage(controller: _videoPlayerController)));
                            },
                            child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(8)), child: Icon(Icons.fullscreen, color: primaryBlue, size: 24)),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
                      bottom: 20, left: 15, right: 15,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              _buildOverlayBox(
                                iconLeft: Icons.access_time_filled_sharp, text: formattedTime, iconRight: isTimerRunning ? Icons.pause : Icons.play_arrow,
                                onTap: () { if (isTimerRunning) { _pauseTimer(); } else { _startTimer(); } },
                              ),
                              if (_seconds > 0 && !isTimerRunning)
                                GestureDetector(
                                  onTap: _resetTimer,
                                  child: Container(margin: const EdgeInsets.only(left: 6), height: 35, width: 35, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.refresh, color: Colors.redAccent, size: 18)),
                                ),
                            ],
                          ),
                          _buildOverlayBox(text: currentSet, onTap: _showSetBottomSheet),
                          _buildOverlayBox(text: currentReps, onTap: _showRepsBottomSheet),
                          GestureDetector(onTap: _kirimDataLatihan, child: const Icon(Icons.send, color: Colors.white, size: 30)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              color: Colors.white,
              child: Container(
                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey[300]!, width: 1))),
                child: TabBar(
                  labelColor: primaryBlue, unselectedLabelColor: Colors.grey, indicatorColor: primaryBlue, indicatorWeight: 3,
                  labelStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
                  tabs: const [Tab(text: "Tutorial"), Tab(text: "Detail")],
                ),
              ),
            ),

            Expanded(
              child: Container(
                color: Colors.white,
                child: TabBarView(
                  children: [
                    _buildTutorialContent(),
                    _buildDetailContent(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverlayBox({String? text, IconData? iconLeft, IconData? iconRight, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 35, margin: const EdgeInsets.only(right: 6), padding: const EdgeInsets.symmetric(horizontal: 8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (iconLeft != null) Icon(iconLeft, color: primaryBlue, size: 14),
            if (iconLeft != null && text != null) const SizedBox(width: 4),
            if (text != null) Text(text, style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.bold, fontSize: 11)),
            if (iconRight != null && text != null) const SizedBox(width: 4),
            if (iconRight != null) Icon(iconRight, color: primaryBlue, size: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildTutorialContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title.toUpperCase(), style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w900, color: primaryBlue)),
          const SizedBox(height: 25),
          
          Text("Teknik Pernapasan", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: primaryBlue)),
          const SizedBox(height: 10),
          _buildTextContentBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.breathingSteps.asMap().entries.map((entry) {
                return Padding(
                  padding: EdgeInsets.only(bottom: entry.key == widget.breathingSteps.length - 1 ? 0 : 8),
                  child: _buildNumberedText("${entry.key + 1}.", entry.value),
                );
              }).toList(),
            ),
          ),
          
          const SizedBox(height: 25),
          Text("Form", style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: primaryBlue)),
          const SizedBox(height: 10),
          _buildTextContentBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.formSteps.asMap().entries.map((entry) {
                return Padding(
                  padding: EdgeInsets.only(bottom: entry.key == widget.formSteps.length - 1 ? 0 : 8),
                  child: _buildNumberedText("${entry.key + 1}.", entry.value),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildNumberedText(String number, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(number, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.bold, color: primaryBlue)),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: GoogleFonts.inter(fontSize: 13, color: primaryBlue, fontWeight: FontWeight.w500, height: 1.5))),
      ],
    );
  }

  Widget _buildTextContentBox({required Widget child}) {
    return Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Colors.grey[400]!), borderRadius: BorderRadius.circular(8)), child: child);
  }

  Widget _buildDetailContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Alat yang digunakan", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: primaryBlue)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                  decoration: BoxDecoration(border: Border.all(color: Colors.grey[400]!), borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      Image.asset(widget.toolImagePath, width: 40, height: 40, fit: BoxFit.contain, errorBuilder: (c,e,s) => const Icon(Icons.fitness_center)),
                      const SizedBox(width: 10),
                      Expanded(child: Text(widget.toolName, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: primaryBlue))),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 3,
                child: GestureDetector(
                  onTap: _showWeightBottomSheet,
                  child: Container(height: 66, decoration: BoxDecoration(border: Border.all(color: Colors.grey[400]!), borderRadius: BorderRadius.circular(8)), child: Center(child: Text(currentWeight, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: primaryBlue)))),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: _kirimDataBeban, 
                child: Container(height: 66, width: 66, decoration: BoxDecoration(color: primaryBlue, borderRadius: BorderRadius.circular(8)), child: const Center(child: Icon(Icons.send, color: Colors.white, size: 28))),
              ),
            ],
          ),
          const SizedBox(height: 25),
          
          Text("Otot yang dilatih", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: primaryBlue)),
          const SizedBox(height: 15),
          
          if (widget.primaryMuscles.isNotEmpty) ...[
            Text("Primer", style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: primaryBlue)),
            const SizedBox(height: 10),
            Column(
              children: widget.primaryMuscles.map((muscle) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _buildMuscleBox(muscle["name"]!, muscle["percent"]!, muscle["image"]!),
                );
              }).toList(),
            ),
            const SizedBox(height: 5),
          ],
          
          if (widget.secondaryMuscles.isNotEmpty) ...[
            Text("Sekunder", style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: primaryBlue)),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.5),
              itemCount: widget.secondaryMuscles.length,
              itemBuilder: (context, index) {
                final muscle = widget.secondaryMuscles[index];
                return _buildMuscleBox(muscle["name"]!, muscle["percent"]!, muscle["image"]!);
              },
            ),
          ],
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMuscleBox(String title, String percent, String imgPath) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[400]!), borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Container(width: 30, height: 30, color: Colors.grey[200], child: Image.asset(imgPath, fit: BoxFit.cover, errorBuilder: (c,e,s) => const Icon(Icons.image, size: 15))),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: primaryBlue), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(percent, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: primaryBlue)),
              ],
            ),
          )
        ],
      ),
    );
  }

  void _showSetBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
                  const SizedBox(height: 20),
                  Text("Sekarang Kamu Lagi Di Set Ke Berapa?", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primaryBlue)),
                  const SizedBox(height: 20),
                  _buildRadioOption("Set 1", currentSet, (val) { setState(() => currentSet = val!); setModalState((){}); Navigator.pop(context); }),
                  const Divider(),
                  _buildRadioOption("Set 2", currentSet, (val) { setState(() => currentSet = val!); setModalState((){}); Navigator.pop(context); }),
                  const Divider(),
                  _buildRadioOption("Set 3", currentSet, (val) { setState(() => currentSet = val!); setModalState((){}); Navigator.pop(context); }),
                  const Divider(),
                  _buildRadioOption("Set 4", currentSet, (val) { setState(() => currentSet = val!); setModalState((){}); Navigator.pop(context); }),
                ],
              ),
            );
          }
        );
      }
    );
  }

  void _showRepsBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(left: 24, right: 24, top: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 20),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text("Berapa Repetisi yang kamu lakukan?", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primaryBlue)),
              const SizedBox(height: 25),
              _buildManualInputField(_repsInputController, "Masukkan jumlah Reps (misal: 9)", "Reps"),
              const SizedBox(height: 15),
              _buildBottomSheetSaveButton(() {
                if (_repsInputController.text.isNotEmpty) {
                  setState(() => currentReps = "${_repsInputController.text} Reps");
                  _repsInputController.clear();
                  Navigator.pop(context);
                }
              }),
              const SizedBox(height: 15),
              const Divider(),
              ListTile(
                title: Text("Sampai Failure", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: primaryBlue)),
                trailing: currentReps == "Failure" ? Icon(Icons.check_circle, color: primaryBlue) : const Icon(Icons.circle_outlined, color: Colors.grey),
                onTap: () {
                  setState(() => currentReps = "Failure");
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      }
    );
  }

  void _showWeightBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(left: 24, right: 24, top: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 20),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text("Berapa Banyak Beban yang kamu lakukan?", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primaryBlue)),
              const SizedBox(height: 25),
              _buildManualInputField(_weightInputController, "Masukkan berat (misal: 5)", "KG"),
              const SizedBox(height: 15),
              _buildBottomSheetSaveButton(() {
                if (_weightInputController.text.isNotEmpty) {
                  setState(() => currentWeight = "${_weightInputController.text} KG");
                  _weightInputController.clear();
                  Navigator.pop(context);
                }
              }),
            ],
          ),
        );
      }
    );
  }

  Widget _buildManualInputField(TextEditingController controller, String hintText, String suffix) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.bold),
      autofocus: true,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(color: Colors.grey, fontWeight: FontWeight.normal, fontSize: 13),
        filled: true,
        fillColor: Colors.grey[100],
        suffixText: suffix,
        suffixStyle: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.bold),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey[400]!)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: primaryBlue, width: 2)),
      ),
    );
  }

  Widget _buildBottomSheetSaveButton(VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 45,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
        child: Text("Simpan", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  Widget _buildRadioOption(String value, String groupValue, ValueChanged<String?> onChanged) {
    return RadioListTile<String>(
      title: Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: primaryBlue)),
      value: value,
      groupValue: groupValue,
      activeColor: primaryBlue,
      onChanged: onChanged,
      contentPadding: EdgeInsets.zero,
    );
  }
}

class FullScreenVideoPortraitPage extends StatefulWidget {
  final VideoPlayerController controller;
  const FullScreenVideoPortraitPage({super.key, required this.controller});
  @override
  State<FullScreenVideoPortraitPage> createState() => _FullScreenVideoPortraitPageState();
}
class _FullScreenVideoPortraitPageState extends State<FullScreenVideoPortraitPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(child: FittedBox(fit: BoxFit.contain, child: SizedBox(width: widget.controller.value.size.width, height: widget.controller.value.size.height, child: VideoPlayer(widget.controller)))),
          Positioned(top: 50, left: 20, child: GestureDetector(onTap: () => Navigator.pop(context), child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.close, color: Color(0xFF102C54), size: 28))))
        ],
      ),
    );
  }
}