import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart'; 
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:video_player/video_player.dart'; 

import 'package:gym_ray/language_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color primaryBlue = const Color(0xFF102C54);
  String _timeString = "";
  DateTime _focusedDate = DateTime.now();
  
  DateTime _selectedDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // 🔥 AMBIL UID DENGAN PASTI 🔥
  late String _uid;

  final Map<String, String> _activityMap = {};
  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();
    // Tarik ID Asli user
    _uid = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";

    Timer.periodic(const Duration(seconds: 1), (Timer t) => _updateTime());

    _videoController = VideoPlayerController.asset('assets/videos/animasi.mp4')
      ..initialize().then((_) {
        _videoController.setVolume(0.0);
        _videoController.setLooping(true);
        _videoController.play();
        setState(() {});
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  void _updateTime() {
    final String formattedTime = DateFormat('hh.mm a').format(DateTime.now());
    if (mounted) setState(() => _timeString = formattedTime);
  }

  void _changeMonth(int offset) {
    setState(() {
      _focusedDate = DateTime(_focusedDate.year, _focusedDate.month + offset);
    });
  }

  Future<void> _saveActivity(String activityType) async {
    String dateId = DateFormat('yyyy-MM-dd').format(_selectedDate);

    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('activities')
        .doc(dateId)
        .set({
      'type': activityType,
      'date': Timestamp.fromDate(_selectedDate),
    }, SetOptions(merge: true));
  }

  Widget _getActivityIcon(String? type, bool isSelected) {
    if (type == null) return const SizedBox(height: 22); 

    String imageName;
    switch (type) {
      case 'Chest': imageName = 'chest_workout.png'; break;
      case 'Back':  imageName = 'back_workout.png'; break;
      case 'Leg':   imageName = 'leg_workout.png'; break;
      case 'Rest':  imageName = 'rest_day.png'; break;
      case 'Sakit': imageName = 'sick_day.png'; break;
      default:      imageName = 'chest_workout.png';
    }

    return Image.asset(
      'assets/images/$imageName',
      width: 22, 
      height: 22,
      color: isSelected ? Colors.white.withValues(alpha: 0.8) : null,
      colorBlendMode: isSelected ? BlendMode.modulate : null,
    );
  }

  void _showActivitySheet() {
    String dateKey = DateFormat('yyyy-MM-dd').format(_selectedDate);
    String? currentSelectedType = _activityMap[dateKey];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text("Apa yang kamu lakukan hari ini?",
                  style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryBlue)),
              const SizedBox(height: 15),
              _buildActivityOption("Latihan Chest", "Chest", "chest_workout.png", currentSelectedType),
              _buildActivityOption("Latihan Back", "Back", "back_workout.png", currentSelectedType),
              _buildActivityOption("Latihan Leg", "Leg", "leg_workout.png", currentSelectedType),
              _buildActivityOption("Istirahat", "Rest", "rest_day.png", currentSelectedType),
              _buildActivityOption("Sakit", "Sakit", "sick_day.png", currentSelectedType),
              const SizedBox(height: 15),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActivityOption(String title, String value, String img, String? currentSelectedType) {
    bool isSelected = currentSelectedType == value;

    return ListTile(
      leading: Image.asset('assets/images/$img', width: 40),
      title: Text(title,
          style: GoogleFonts.inter(
              fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
              color: isSelected ? primaryBlue : Colors.black87)),
      trailing: isSelected 
          ? Icon(Icons.check_circle, color: primaryBlue)
          : const Icon(Icons.circle_outlined, color: Colors.grey),
      onTap: () {
        _saveActivity(value);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final lp = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: primaryBlue,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 🔥 NAMA SEKARANG JAMINAN MUTU 1000% SINKRON 🔥
            StreamBuilder<DocumentSnapshot>(
              stream: _firestore.collection('users').doc(_uid).snapshots(),
              builder: (context, snapshot) {
                // Jangan kasih default aneh-aneh biar keliatan jelas kalo lagi loading
                String displayName = "..."; 
                if (snapshot.hasData && snapshot.data!.data() != null) {
                  var data = snapshot.data!.data() as Map<String, dynamic>;
                  displayName = data['display_name'] ?? "Gym Bro"; // Kalau kosong banget baru kasih ini
                }
                return _buildElegantHeader(displayName, lp);
              }
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
                child: Column(
                  children: [
                    _buildCalendarBox(),
                    const SizedBox(height: 10),
                    Expanded(child: _buildActivitySection(lp)),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ======================================================================
  // 🔥 HEADER MINIMALIS PREMIUM (FIX NAMA LENGKAP) 🔥
  // ======================================================================
  Widget _buildElegantHeader(String name, LanguageProvider lp) {
    String greeting = lp.isEnglish ? "GOOD NIGHT" : "SELAMAT MALAM";
    String subtitle = lp.isEnglish ? "Time to rest and recover" : "Waktunya istirahat & pemulihan";

    final hour = DateTime.now().hour;
    if (hour < 11) {
      greeting = lp.isEnglish ? "GOOD MORNING" : "SELAMAT PAGI";
      subtitle = lp.isEnglish ? "Ready to crush your goals today?" : "Siap hancurkan targetmu hari ini?";
    } else if (hour < 15) {
      greeting = lp.isEnglish ? "GOOD AFTERNOON" : "SELAMAT SIANG";
      subtitle = lp.isEnglish ? "Keep the energy up!" : "Tetap semangat dan fokus!";
    } else if (hour < 19) {
      greeting = lp.isEnglish ? "GOOD EVENING" : "SELAMAT SORE";
      subtitle = lp.isEnglish ? "Great work today!" : "Kerja bagus hari ini!";
    }

    // 🔥 FIX: Panggil nama aslinya, gak usah dipotong-potong lagi!
    String fullName = name;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 15, 24, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4), 
                      ),
                      child: Text(
                        greeting, 
                        style: GoogleFonts.inter(
                          color: Colors.white.withValues(alpha: 0.8), 
                          fontSize: 10, 
                          fontWeight: FontWeight.w800, 
                          letterSpacing: 1.5
                        )
                      ),
                    ),
                    const SizedBox(height: 10),
                    // 🔥 FIX: Tampilkan fullName di sini
                    Text(
                      fullName, 
                      maxLines: 1, 
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900, letterSpacing: 0.5)
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildTranslateBtn(lp),
                  const SizedBox(height: 16),
                  Text(
                    _timeString,
                    style: GoogleFonts.inter(color: Colors.white.withValues(alpha: 0.9), fontSize: 15, fontWeight: FontWeight.w800, letterSpacing: 1.5)
                  ),
                ],
              )
            ],
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: GoogleFonts.inter(color: Colors.white.withValues(alpha: 0.6), fontSize: 13, fontWeight: FontWeight.w500)
          ),
        ],
      ),
    );
  }

  Widget _buildTranslateBtn(LanguageProvider lp) {
    return GestureDetector(
      onTap: _showLanguageSheet,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.3))),
        child: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: Image.network(
                lp.isEnglish ? "https://flagcdn.com/w40/us.png" : "https://flagcdn.com/w40/id.png",
                width: 16,
                height: 12,
                fit: BoxFit.cover),
          ),
          const SizedBox(width: 6),
          Text(lp.isEnglish ? "ENG" : "IDN",
              style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 10)),
          const SizedBox(width: 2),
          const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 14),
        ]),
      ),
    );
  }

  Widget _buildCalendarBox() {
    return StreamBuilder<QuerySnapshot>(
        stream: _firestore.collection('users').doc(_uid).collection('activities').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            _activityMap.clear();
            for (var doc in snapshot.data!.docs) {
              _activityMap[doc.id] = doc['type'];
            }
          }

          final daysInMonth = DateTime(_focusedDate.year, _focusedDate.month + 1, 0).day;
          final firstDayWeekday = DateTime(_focusedDate.year, _focusedDate.month, 1).weekday;
          final offset = firstDayWeekday == 7 ? 0 : firstDayWeekday;
          final DateTime today = DateTime.now();

          return Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)]),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                IconButton(icon: const Icon(Icons.chevron_left, size: 18), padding: EdgeInsets.zero, constraints: const BoxConstraints(), onPressed: () => _changeMonth(-1)),
                const SizedBox(width: 10),
                Text(DateFormat('MMMM yyyy').format(_focusedDate).toUpperCase(),
                    style: GoogleFonts.inter(fontWeight: FontWeight.w900, fontSize: 13)),
                const SizedBox(width: 10),
                IconButton(icon: const Icon(Icons.chevron_right, size: 18), padding: EdgeInsets.zero, constraints: const BoxConstraints(), onPressed: () => _changeMonth(1)),
              ]),
              const SizedBox(height: 5),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ["S", "M", "T", "W", "T", "F", "S"]
                      .map((d) => Text(d, style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: primaryBlue, fontSize: 12)))
                      .toList()),
              const SizedBox(height: 5),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 42,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 0, 
                  crossAxisSpacing: 0,
                  childAspectRatio: 1.0, 
                ),
                itemBuilder: (context, index) {
                  int dayNum = index - offset + 1;
                  if (dayNum < 1 || dayNum > daysInMonth) return const SizedBox();
                  
                  DateTime dateAtGrid = DateTime(_focusedDate.year, _focusedDate.month, dayNum);
                  String dateKey = DateFormat('yyyy-MM-dd').format(dateAtGrid);
                  
                  bool isSelected = dayNum == _selectedDate.day && _focusedDate.month == _selectedDate.month && _focusedDate.year == _selectedDate.year;
                  bool isToday = dayNum == today.day && _focusedDate.month == today.month && _focusedDate.year == today.year;

                  return GestureDetector(
                    onTap: () => setState(() => _selectedDate = dateAtGrid),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _getActivityIcon(_activityMap[dateKey], isSelected),
                        const SizedBox(height: 2),
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: isSelected ? primaryBlue.withValues(alpha: 0.2) : Colors.transparent,
                            shape: BoxShape.circle,
                            border: isToday && !isSelected ? Border.all(color: primaryBlue, width: 1.5) : null,
                          ),
                          child: Center(
                              child: Text("$dayNum",
                                  style: GoogleFonts.inter(
                                      color: primaryBlue, 
                                      fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.w500,
                                      fontSize: 10))),
                        ),
                      ],
                    ),
                  );
                },
              )
            ]),
          );
        });
  }

  Widget _buildActivitySection(LanguageProvider lp) {
    DateTime now = DateTime.now();
    DateTime todayStart = DateTime(now.year, now.month, now.day);
    
    DateTime selectedStart = DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day);
    bool isFutureDate = selectedStart.isAfter(todayStart);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch, 
      children: [
        Expanded(
          flex: 2, 
          child: _videoController.value.isInitialized
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _videoController.value.size.width,
                      height: _videoController.value.size.height,
                      child: VideoPlayer(_videoController),
                    ),
                  )
                )
              : const Center(child: CircularProgressIndicator()),
        ),
        const SizedBox(width: 15),
        Expanded(
          flex: 3, 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, 
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              Text(DateFormat('dd MMMM yyyy').format(_selectedDate),
                  style: GoogleFonts.inter(color: Colors.blueGrey[300], fontWeight: FontWeight.w600, fontSize: 12)),
              const SizedBox(height: 5),
              
              Text(
                  isFutureDate
                    ? (lp.isEnglish ? "You can't plan the future yet!" : "Belum waktunya latihan!")
                    : (lp.isEnglish ? "What are you doing today?" : "Apa yang kamu lakukan hari ini?"),
                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w900, color: primaryBlue, height: 1.1)),
              
              if (!isFutureDate) ...[
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: _showActivitySheet,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: primaryBlue, width: 1.2)),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text("Rest? Chest day?", style: GoogleFonts.inter(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.w600)),
                      Icon(Icons.keyboard_arrow_right, color: primaryBlue, size: 16),
                    ]),
                  ),
                )
              ]
            ]
          )
        )
      ]
    );
  }

  void _showLanguageSheet() {
    final lp = Provider.of<LanguageProvider>(context, listen: false);
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(
              child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)))),
          const SizedBox(height: 24),
          Text(lp.isEnglish ? "Select Language" : "Pilih Bahasa",
              style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: primaryBlue)),
          const SizedBox(height: 20),
          _buildLangOption("Indonesia", "https://flagcdn.com/w80/id.png", !lp.isEnglish, () => lp.setLanguage(false)),
          const Divider(),
          _buildLangOption("English (United States)", "https://flagcdn.com/w80/us.png", lp.isEnglish, () => lp.setLanguage(true)),
          const SizedBox(height: 20),
        ]),
      ),
    );
  }

  Widget _buildLangOption(String name, String url, bool isSelected, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(borderRadius: BorderRadius.circular(4), child: Image.network(url, width: 32, height: 22, fit: BoxFit.cover)),
      title: Text(name,
          style: GoogleFonts.inter(
              color: isSelected ? primaryBlue : Colors.grey[600],
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      trailing: Radio<bool>(
          value: true,
          groupValue: isSelected,
          activeColor: primaryBlue,
          onChanged: (_) {
            onTap();
            Navigator.pop(context);
          }),
      onTap: () {
        onTap();
        Navigator.pop(context);
      },
    );
  }
}