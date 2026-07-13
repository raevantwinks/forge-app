import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:convert';
import 'dart:ui';
import 'dart:io';
import 'dart:async';
import 'dart:typed_data';

import 'package:gym_ray/login_page.dart'; 
import 'package:photo_manager/photo_manager.dart';

class ProfileNavigationPage extends StatefulWidget {
  const ProfileNavigationPage({super.key});

  @override
  State<ProfileNavigationPage> createState() => _ProfileNavigationPageState();
}

class _ProfileNavigationPageState extends State<ProfileNavigationPage> with AutomaticKeepAliveClientMixin {
  final Color primaryBlue = const Color(0xFF102C54);
  final Color greyBg = const Color(0xFFF1F3F6);

  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";

  String _displayName = "Gym Ray User";
  String _username = "@user";
  String _email = "user@gymray.com";
  String _profilePicUrl = "";

  double? _latestWeightKg;
  double? _latestHeightCm;
  double? _bmiValue;
  String _bmiClassification = "-";

  double? _heightBulking;
  Timestamp? _timeBulking;
  double? _heightCutting;
  Timestamp? _timeCutting;

  StreamSubscription? _userSub;
  StreamSubscription? _weightSub;
  StreamSubscription? _bulkingSub;
  StreamSubscription? _cuttingSub;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _syncAuthAndFirestoreEmail(); 
    _setupRealtimeListeners();
  }

  @override
  void dispose() {
    _userSub?.cancel();
    _weightSub?.cancel();
    _bulkingSub?.cancel();
    _cuttingSub?.cancel();
    super.dispose();
  }

  Future<void> _syncAuthAndFirestoreEmail() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.reload(); 
        user = FirebaseAuth.instance.currentUser; 
        
        DocumentSnapshot doc = await FirebaseFirestore.instance.collection('users').doc(currentUserId).get();
        if (doc.exists) {
          String firestoreEmail = doc.get('email') ?? "";
          String actualAuthEmail = user?.email ?? "";
          
          if (actualAuthEmail.isNotEmpty && actualAuthEmail != firestoreEmail) {
            await FirebaseFirestore.instance.collection('users').doc(currentUserId).update({'email': actualAuthEmail});
            if (mounted) {
              setState(() { _email = actualAuthEmail; });
            }
          }
        }
      }
    } catch (e) {
      debugPrint("Auto-sync email error: $e");
    }
  }

  Future<void> _handleRefresh() async {
    await _syncAuthAndFirestoreEmail(); 
    _userSub?.cancel();
    _weightSub?.cancel();
    _bulkingSub?.cancel();
    _cuttingSub?.cancel();
    _setupRealtimeListeners();
    await Future.delayed(const Duration(milliseconds: 800));
  }

  void _setupRealtimeListeners() {
    _userSub = FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots().listen((doc) {
      if (doc.exists && mounted) {
        setState(() {
          var data = doc.data() as Map<String, dynamic>;
          _displayName = data['display_name'] ?? _displayName;
          _username = data['username'] ?? _username;
          _email = data['email'] ?? _email;
          _profilePicUrl = data['profile_pic'] ?? "";
        });
      }
    });

    _weightSub = FirebaseFirestore.instance.collection('progress_berat_badan')
        .where('user_id', isEqualTo: currentUserId)
        .snapshots().listen((snap) {
      if (snap.docs.isNotEmpty && mounted) {
        var docs = snap.docs;
        docs.sort((a, b) => (b.data()['timestamp'] as Timestamp? ?? Timestamp.now())
            .compareTo(a.data()['timestamp'] as Timestamp? ?? Timestamp.now()));
        setState(() {
          _latestWeightKg = docs.first.data()['weight']?.toDouble();
          _calculateBMI();
        });
      } else if (mounted) {
        setState(() { _latestWeightKg = null; _calculateBMI(); });
      }
    });

    _bulkingSub = FirebaseFirestore.instance.collection('progress_bulking')
        .where('user_id', isEqualTo: currentUserId)
        .snapshots().listen((snap) {
      if (snap.docs.isNotEmpty && mounted) {
        var docs = snap.docs;
        docs.sort((a, b) => (b.data()['timestamp'] as Timestamp? ?? Timestamp.now())
            .compareTo(a.data()['timestamp'] as Timestamp? ?? Timestamp.now()));
        var d = docs.first.data();
        setState(() {
          _heightBulking = d['height_cm']?.toDouble();
          _timeBulking = d['timestamp'];
          _resolveHeightAndBMI();
        });
      } else if (mounted) {
        setState(() { _heightBulking = null; _timeBulking = null; _resolveHeightAndBMI(); });
      }
    });

    _cuttingSub = FirebaseFirestore.instance.collection('progress_cutting')
        .where('user_id', isEqualTo: currentUserId)
        .snapshots().listen((snap) {
      if (snap.docs.isNotEmpty && mounted) {
        var docs = snap.docs;
        docs.sort((a, b) => (a.data()['timestamp'] as Timestamp? ?? Timestamp.now())
            .compareTo(b.data()['timestamp'] as Timestamp? ?? Timestamp.now()));
        var d = docs.first.data();
        setState(() {
          _heightCutting = d['height_cm']?.toDouble();
          _timeCutting = d['timestamp'];
          _resolveHeightAndBMI();
        });
      } else if (mounted) {
        setState(() { _heightCutting = null; _timeCutting = null; _resolveHeightAndBMI(); });
      }
    });
  }

  void _resolveHeightAndBMI() {
    if (_timeBulking != null && _timeCutting != null) {
      _latestHeightCm = _timeBulking!.compareTo(_timeCutting!) > 0 ? _heightBulking : _heightCutting;
    } else {
      _latestHeightCm = _heightBulking ?? _heightCutting; 
    }
    _calculateBMI();
  }

  void _calculateBMI() {
    if (_latestWeightKg != null && _latestHeightCm != null && _latestHeightCm! > 0) {
      double heightMeters = _latestHeightCm! / 100;
      _bmiValue = _latestWeightKg! / (heightMeters * heightMeters);
      if (_bmiValue! < 18.5) {
        _bmiClassification = "Berat Kurang";
      } else if (_bmiValue! < 25) _bmiClassification = "Ideal";
      else if (_bmiValue! < 30) _bmiClassification = "Berat Lebih";
      else _bmiClassification = "Obesitas";
    } else {
      _bmiValue = null;
      _bmiClassification = "-";
    }
    if (mounted) setState(() {});
  }

  Future<void> _handleUpdatePhoto() async {
    final List<AssetEntity>? selectedAssets = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CustomHackerGalleryPage(primaryColor: primaryBlue, maxCount: 1)),
    );
    if (selectedAssets != null && selectedAssets.isNotEmpty) {
      final File? file = await selectedAssets.first.file;
      if (file != null) {
        final bytes = await file.readAsBytes();
        String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";
        _updateUserField('profile_pic', base64Image);
      }
    }
  }

  Future<void> _updateUserField(String fieldName, String newValue) async {
    setState(() {
      if (fieldName == 'display_name') _displayName = newValue;
      if (fieldName == 'username') _username = newValue;
      if (fieldName == 'profile_pic') _profilePicUrl = newValue;
    });
    try {
      await FirebaseFirestore.instance.collection('users').doc(currentUserId).set({fieldName: newValue}, SetOptions(merge: true));
    } catch (e) {
      debugPrint("Update error: $e");
    }
  }

  Future<void> _handleEmailChangeRequest(String newEmail) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.verifyBeforeUpdateEmail(newEmail); 
        
        if (mounted) {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            isDismissible: false, 
            backgroundColor: Colors.transparent,
            builder: (context) => _EmailVerificationSheet(
              newEmail: newEmail,
              currentUserId: currentUserId,
              primaryBlue: primaryBlue,
              onSuccess: () {
                setState(() { _email = newEmail; });
              },
            ),
          );
        }
      }
    } catch (e) {
      debugPrint("Email error: $e");
      if (mounted) {
        // Kalau ganti email butuh reauth, arahin ke dialog password
        if (e.toString().contains('requires-recent-login')) {
           _showReauthForEmailDialog(newEmail);
        }
      }
    }
  }

  // 🔥 FUNGSI BARU: JALUR CEPAT GANTI EMAIL (TANPA LOGOUT) 🔥
  void _showReauthForEmailDialog(String newEmail) {
    final TextEditingController passwordController = TextEditingController();
    bool isVerifying = false;
    String errorMessage = "";

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => StatefulBuilder(
        builder: (context, setStateDialog) {
          return Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.security_rounded, color: Colors.orange, size: 50),
                  const SizedBox(height: 15),
                  Text("Verifikasi Keamanan", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 18, color: primaryBlue)),
                  const SizedBox(height: 10),
                  Text("Masukkan password kamu untuk mengonfirmasi perubahan email.", textAlign: TextAlign.center, style: GoogleFonts.inter(color: Colors.grey[700], fontSize: 13, height: 1.5)),
                  const SizedBox(height: 20),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Password Akun",
                      prefixIcon: const Icon(Icons.lock_outline),
                      filled: true, fillColor: greyBg,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  if (errorMessage.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(errorMessage, style: GoogleFonts.inter(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: TextButton(onPressed: () => Navigator.pop(c), child: Text("Batal", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.grey)))),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 12)),
                          onPressed: isVerifying ? null : () async {
                            setStateDialog(() { isVerifying = true; errorMessage = ""; });
                            try {
                              User? user = FirebaseAuth.instance.currentUser;
                              if (user != null && user.email != null) {
                                AuthCredential credential = EmailAuthProvider.credential(email: user.email!, password: passwordController.text.trim());
                                await user.reauthenticateWithCredential(credential);
                                
                                Navigator.pop(c); // Tutup dialog
                                _handleEmailChangeRequest(newEmail); // Ulangi request email!
                              }
                            } catch (error) {
                              setStateDialog(() { isVerifying = false; errorMessage = "Password salah bosku!"; });
                            }
                          },
                          child: isVerifying 
                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : Text("Verifikasi", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          );
        }
      )
    );
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (c) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), shape: BoxShape.circle), child: const Icon(Icons.logout_rounded, color: Colors.blue, size: 40)),
                const SizedBox(height: 20),
                Text("Log Out", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.black)),
                const SizedBox(height: 10),
                Text("Yakin mau keluar?", textAlign: TextAlign.center, style: GoogleFonts.inter(color: Colors.grey[600])),
                const SizedBox(height: 25),
                Row(
                  children: [
                    Expanded(child: TextButton(onPressed: () => Navigator.pop(c), child: Text("Batal", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.grey)))),
                    Expanded(child: ElevatedButton(
                      onPressed: () async { 
                        Navigator.pop(c); 
                        await FirebaseAuth.instance.signOut();
                        if (context.mounted) Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginPage()), (route) => false);
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 12)),
                      child: Text("Keluar", style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
                    )),
                  ],
                )
              ],
            ),
          ),
        ),
      )
    );
  }

  // 🔥 FUNGSI PEMBERSIHAN DATA TOTAL 🔥
  Future<void> _executeFullDeletion() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (c) => Center(
          child: Container(
            padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: const CircularProgressIndicator(color: Colors.red),
          )
        )
      );

      // Sapu bersih SEMUA data di koleksi progress milik user ini
      final collectionsToDelete = ['progress_berat_badan', 'progress_bulking', 'progress_cutting', 'progress_latihan', 'progress_nutrisi', 'progress_tidur'];

      for (String collectionName in collectionsToDelete) {
        var snapshots = await FirebaseFirestore.instance.collection(collectionName).where('user_id', isEqualTo: currentUserId).get();
        for (var doc in snapshots.docs) {
          await doc.reference.delete(); 
        }
      }

      await FirebaseFirestore.instance.collection('users').doc(currentUserId).delete();
      await user.delete();

      if (mounted) {
        Navigator.pop(context); 
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginPage()), (route) => false);
      }
    } catch (e) {
      if (mounted) Navigator.pop(context); 
      debugPrint("Gagal Hapus Akun: $e");
      
      // Kalau nolak karena kemanan, panggil popup password langsung!
      if (e.toString().contains('requires-recent-login')) {
        if (mounted) {
          _showReauthAndDeleteDialog(); // 🔥 PANGGIL JALUR CEPAT HAPUS AKUN 🔥
        }
      }
    }
  }

  // 🔥 FUNGSI BARU: JALUR CEPAT HAPUS AKUN (TANPA LOGOUT) 🔥
  void _showReauthAndDeleteDialog() {
    final TextEditingController passwordController = TextEditingController();
    bool isVerifying = false;
    String errorMessage = "";

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => StatefulBuilder(
        builder: (context, setStateDialog) {
          return Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.security_rounded, color: Colors.orange, size: 50),
                  const SizedBox(height: 15),
                  Text("Verifikasi Keamanan", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 18, color: primaryBlue)),
                  const SizedBox(height: 10),
                  Text("Masukkan password kamu untuk memastikan ini benar-benar kamu sebelum menghapus akun secara permanen.", textAlign: TextAlign.center, style: GoogleFonts.inter(color: Colors.grey[700], fontSize: 13, height: 1.5)),
                  const SizedBox(height: 20),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Password Akun",
                      prefixIcon: const Icon(Icons.lock_outline),
                      filled: true, fillColor: greyBg,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                  ),
                  if (errorMessage.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(errorMessage, style: GoogleFonts.inter(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: TextButton(onPressed: () => Navigator.pop(c), child: Text("Batal", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.grey)))),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 12)),
                          onPressed: isVerifying ? null : () async {
                            setStateDialog(() { isVerifying = true; errorMessage = ""; });
                            try {
                              User? user = FirebaseAuth.instance.currentUser;
                              if (user != null && user.email != null) {
                                AuthCredential credential = EmailAuthProvider.credential(email: user.email!, password: passwordController.text.trim());
                                await user.reauthenticateWithCredential(credential);
                                
                                Navigator.pop(c); // Tutup dialog
                                await _executeFullDeletion(); // Langsung hajar hapus data!
                              }
                            } catch (error) {
                              setStateDialog(() { isVerifying = false; errorMessage = "Password salah bosku!"; });
                            }
                          },
                          child: isVerifying 
                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : Text("Hapus Akun", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          );
        }
      )
    );
  }

  void _handleDeleteAccount() {
    showDialog(
      context: context,
      builder: (c) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), shape: BoxShape.circle), child: const Icon(Icons.delete_forever_rounded, color: Colors.red, size: 40)),
                const SizedBox(height: 20),
                Text("Hapus Akun?", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.black)),
                const SizedBox(height: 10),
                Text("Tindakan ini permanen bosku. Semua progres latihan kamu akan lenyap tak tersisa.", textAlign: TextAlign.center, style: GoogleFonts.inter(color: Colors.grey[600])),
                const SizedBox(height: 25),
                Row(
                  children: [
                    Expanded(child: TextButton(onPressed: () => Navigator.pop(c), child: Text("Batal", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.grey)))),
                    Expanded(child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(c);
                        await _executeFullDeletion(); 
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 12)),
                      child: Text("Hapus", style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
                    )),
                  ],
                )
              ],
            ),
          ),
        ),
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        title: Text("Profil", style: GoogleFonts.inter(fontWeight: FontWeight.w900, color: Colors.black, fontSize: 24)),
        centerTitle: false,
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh, color: primaryBlue, backgroundColor: Colors.white,
        child: ListView(
          padding: const EdgeInsets.all(20),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Center(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _handleUpdatePhoto,
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 110, height: 110,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: greyBg, border: Border.all(color: Colors.white, width: 4), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))]),
                          child: ClipOval(
                            child: _profilePicUrl.isEmpty
                              ? Image.asset('assets/images/app_icon.png', fit: BoxFit.cover)
                              : (_profilePicUrl.startsWith('data:image')
                                  ? Image.memory(base64Decode(_profilePicUrl.split(',').last), fit: BoxFit.cover)
                                  : Image.network(_profilePicUrl, fit: BoxFit.cover, errorBuilder: (c,e,s) => Image.asset('assets/images/app_icon.png', fit: BoxFit.cover))),
                          ),
                        ),
                        Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: primaryBlue, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)), child: const Icon(Icons.camera_alt, color: Colors.white, size: 16))
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(_displayName, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black)),
                  Text(_username, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey[600])),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [primaryBlue, const Color(0xFF1B3D70)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: primaryBlue.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Status Tubuh", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 0.5)),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)), child: Row(children: [const Icon(Icons.sync_rounded, color: Colors.white, size: 12), const SizedBox(width: 4), Text("Live", style: GoogleFonts.inter(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))]))
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildAestheticStatItem(Icons.height_rounded, "Tinggi", "${_latestHeightCm?.toStringAsFixed(1) ?? "-"} cm"),
                      Container(height: 40, width: 1, color: Colors.white.withValues(alpha: 0.2)), 
                      _buildAestheticStatItem(Icons.scale_rounded, "Berat", "${_latestWeightKg?.toStringAsFixed(1) ?? "-"} kg"),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity, padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      children: [
                        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle), child: const Icon(Icons.monitor_heart_rounded, color: Colors.white, size: 20)),
                        const SizedBox(width: 15),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text("Body Mass Index (BMI)", style: GoogleFonts.inter(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 2),
                          RichText(text: TextSpan(children: [
                            TextSpan(text: _bmiValue?.toStringAsFixed(1) ?? "-", style: GoogleFonts.inter(fontWeight: FontWeight.w900, fontSize: 22, color: Colors.white)),
                            TextSpan(text: "  ($_bmiClassification)", style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: _getBmiColor(_bmiClassification), fontSize: 14)),
                          ])),
                        ]))
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),
            Text("Akun & Sinkronisasi", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(color: greyBg.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(15)),
              child: Column(
                children: [
                  _buildMenuItem(Icons.person_outline, "Ubah Foto Profil", onTap: _handleUpdatePhoto),
                  _buildDivider(),
                  _buildMenuItem(Icons.edit_outlined, "Ganti Nama", subtitle: _displayName, onTap: () => _showEditBottomSheet("Ganti Nama", _displayName, "display_name")),
                  _buildDivider(),
                  _buildMenuItem(Icons.alternate_email_rounded, "Ganti Username", subtitle: _username, onTap: () => _showEditBottomSheet("Ganti Username", _username, "username")),
                  _buildDivider(),
                  _buildMenuItem(Icons.mail_outline_rounded, "Ganti Email", subtitle: _email, onTap: () => _showEditBottomSheet("Ganti Email", _email, "email", isEmail: true)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text("Aksi", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(color: greyBg.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(15)),
              child: Column(
                children: [
                  _buildMenuItem(Icons.logout_rounded, "Log Out", color: primaryBlue, onTap: _handleLogout),
                  _buildDivider(),
                  _buildMenuItem(Icons.delete_forever_outlined, "Hapus Akun", color: Colors.red, onTap: _handleDeleteAccount),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildAestheticStatItem(IconData icon, String label, String value) {
    return Column(children: [
      Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), shape: BoxShape.circle), child: Icon(icon, color: Colors.white, size: 22)),
      const SizedBox(height: 10),
      Text(value, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white)),
      const SizedBox(height: 2),
      Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.white70, fontWeight: FontWeight.w500)),
    ]);
  }

  Color _getBmiColor(String classification) {
    if (classification == "Ideal") return Colors.greenAccent;
    if (classification == "Berat Kurang") return Colors.orangeAccent;
    if (classification == "Berat Lebih" || classification == "Obesitas") return Colors.redAccent;
    return Colors.white70;
  }

  Widget _buildMenuItem(IconData icon, String title, {String? subtitle, Color? color, required VoidCallback onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: (color ?? primaryBlue).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color ?? primaryBlue)),
      title: Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: color ?? Colors.black87)),
      subtitle: subtitle != null ? Text(subtitle, style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 13)) : null,
      trailing: Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
    );
  }

  Widget _buildDivider() => const Divider(color: Colors.white, height: 1, indent: 60);

  void _showEditBottomSheet(String title, String initialValue, String firestoreField, {bool isEmail = false}) {
    final TextEditingController controller = TextEditingController(text: initialValue);
    final formKey = GlobalKey<FormState>();
    showModalBottomSheet(
      context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
          padding: const EdgeInsets.all(25),
          child: Form(
            key: formKey,
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Text(title, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: primaryBlue)),
              const SizedBox(height: 10),
              Text("Masukkan data baru bosku.", style: GoogleFonts.inter(color: Colors.grey[600])),
              const SizedBox(height: 20),
              TextFormField(
                controller: controller,
                style: GoogleFonts.inter(color: Colors.black87),
                keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
                decoration: InputDecoration(
                  prefixIcon: Icon(isEmail ? Icons.mail_outline : Icons.edit_outlined, color: primaryBlue),
                  filled: true, fillColor: greyBg,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: primaryBlue, width: 1)),
                ),
                validator: (value) => (value == null || value.trim().isEmpty) ? "Gak boleh kosong bosku" : null,
              ),
              const SizedBox(height: 25),
              SizedBox(width: double.infinity, height: 50, child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    String finalValue = controller.text.trim();
                    if (finalValue != initialValue) {
                      if (firestoreField == 'email') { 
                        Navigator.pop(context); 
                        _handleEmailChangeRequest(finalValue); 
                      } 
                      else { 
                        _updateUserField(firestoreField, finalValue); 
                        Navigator.pop(context);
                      }
                    } else {
                      Navigator.pop(context);
                    }
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: Text("Simpan Perubahan", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16)),
              )),
              const SizedBox(height: 10),
            ]),
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// 🔥 KOMPONEN BARU: UI LIVE TRACKER STATUS VERIFIKASI EMAIL 🔥
// =========================================================================
class _EmailVerificationSheet extends StatefulWidget {
  final String newEmail;
  final String currentUserId;
  final Color primaryBlue;
  final VoidCallback onSuccess;

  const _EmailVerificationSheet({
    required this.newEmail,
    required this.currentUserId,
    required this.primaryBlue,
    required this.onSuccess,
  });

  @override
  State<_EmailVerificationSheet> createState() => _EmailVerificationSheetState();
}

class _EmailVerificationSheetState extends State<_EmailVerificationSheet> {
  bool isVerified = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startChecking();
  }

  void _startChecking() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.reload(); 
        user = FirebaseAuth.instance.currentUser; 
        
        if (user?.email == widget.newEmail) {
          timer.cancel(); 
          
          if (mounted) {
            setState(() { isVerified = true; });
          }
          
          await FirebaseFirestore.instance.collection('users').doc(widget.currentUserId).update({'email': widget.newEmail});
          widget.onSuccess();
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25))
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 25),
          Icon(Icons.mark_email_unread_rounded, color: widget.primaryBlue, size: 60),
          const SizedBox(height: 15),
          Text("Cek Email Kamu!", style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black)),
          const SizedBox(height: 10),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.inter(color: Colors.grey[700], fontSize: 14, height: 1.5),
              children: [
                const TextSpan(text: "Link verifikasi telah dikirim ke\n"),
                TextSpan(text: widget.newEmail, style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: widget.primaryBlue)),
                const TextSpan(text: ".\n\nSilakan cek Inbox atau folder Spam kamu dan klik link tersebut untuk menyetujui perubahan."),
              ]
            ),
          ),
          const SizedBox(height: 25),
          
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isVerified ? Colors.green.withValues(alpha: 0.1) : Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isVerified ? Colors.green : Colors.orange.shade300, width: 1.5),
            ),
            child: Row(
              children: [
                Icon(
                  isVerified ? Icons.check_circle_rounded : Icons.pending_actions_rounded, 
                  color: isVerified ? Colors.green : Colors.orange[700]
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    isVerified ? "Sudah Diverifikasi!" : "Belum Terverifikasi...", 
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold, 
                      color: isVerified ? Colors.green[800] : Colors.orange[800]
                    )
                  ),
                ),
                if (!isVerified) 
                  SizedBox(
                    width: 20, height: 20, 
                    child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.orange[700])
                  )
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity, height: 50,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: isVerified ? Colors.green : Colors.grey[200], 
                foregroundColor: isVerified ? Colors.white : Colors.black87,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: isVerified ? 2 : 0,
              ),
              child: Text(isVerified ? "Selesai" : "Tutup Nanti Saja", style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// 🔥 FIX TOTAL: KODE GALLERY PAKAI FUTURE BUILDER (ANTI-MERAH) 🔥
// =========================================================================
class CustomHackerGalleryPage extends StatefulWidget {
  final Color primaryColor;
  final int maxCount;
  const CustomHackerGalleryPage({super.key, required this.primaryColor, required this.maxCount});

  @override
  State<CustomHackerGalleryPage> createState() => _CustomHackerGalleryPageState();
}

class _CustomHackerGalleryPageState extends State<CustomHackerGalleryPage> {
  List<AssetEntity> assets = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchAssets();
  }

  _fetchAssets() async {
    // 1. Minta izin akses
    final PermissionState ps = await PhotoManager.requestPermissionExtend();
    if (ps.isAuth) {
      // 2. Ambil album terbaru
      List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(onlyAll: true);
      if (albums.isNotEmpty) {
        // 3. Ambil 100 foto
        List<AssetEntity> recentAssets = await albums[0].getAssetListRange(start: 0, end: 100);
        if (mounted) {
          setState(() {
            assets = recentAssets;
            isLoading = false;
          });
        }
      } else {
        if (mounted) setState(() => isLoading = false);
      }
    } else {
      PhotoManager.openSetting();
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Pilih Foto", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: isLoading 
        ? const Center(child: CircularProgressIndicator())
        : assets.isEmpty
            ? const Center(child: Text("Galeri Kosong / Izin Ditolak"))
            : GridView.builder(
                padding: const EdgeInsets.all(2),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2,
                ),
                itemCount: assets.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => Navigator.pop(context, [assets[index]]),
                    child: FutureBuilder<Uint8List?>(
                      // Mengambil data gambar secara manual (Tahan banting terhadap error)
                      future: assets[index].thumbnailDataWithSize(const ThumbnailSize.square(250)), 
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done && snapshot.data != null) {
                          // Jika gambar sudah siap, tampilkan
                          return Image.memory(
                            snapshot.data!,
                            fit: BoxFit.cover,
                          );
                        }
                        // Loading state saat gambar sedang diproses
                        return Container(
                          color: Colors.grey[200],
                          child: const Center(
                            child: SizedBox(
                              width: 20, height: 20, 
                              child: CircularProgressIndicator(strokeWidth: 2)
                            )
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
    );
  }
}