import 'dart:io';
import 'dart:convert'; 
import 'dart:typed_data'; 
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 WAJIB TAMBAH INI
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart'; 
import 'package:photo_manager/photo_manager.dart'; 

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final Color primaryBlue = const Color(0xFF102C54);
  
  // 🔥 UBAH INI BIAR NGE-EDIT AKUN YANG BENER (BUKAN AKUN DEMO) 🔥
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123"; 

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  
  String selectedPronouns = "";
  String currentProfilePic = "";
  String currentHeaderPic = "";

  File? newProfileImage;
  File? newHeaderImage;

  bool isLoading = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadCurrentData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _loadCurrentData() async {
    setState(() => isLoading = true);
    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance.collection('users').doc(currentUserId).get();
      if (doc.exists) {
        var data = doc.data() as Map<String, dynamic>;
        _nameController.text = data['display_name'] ?? "";
        _usernameController.text = data['username']?.replaceAll("@", "") ?? ""; 
        _bioController.text = data['bio'] ?? "";
        setState(() {
          selectedPronouns = data['pronouns'] ?? "";
          currentProfilePic = data['profile_pic'] ?? "";
          currentHeaderPic = data['header_pic'] ?? "";
        });
      }
    } catch (e) {
      debugPrint("Gagal load data: $e");
    }
    setState(() => isLoading = false);
  }

  Future<void> _pickFromCamera(bool isProfile) async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      _cropSelectedImage(pickedFile.path, isProfile);
    }
  }

  Future<void> _openCustomGallery(bool isProfile) async {
    final File? selectedFile = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CustomGalleryPage(primaryColor: primaryBlue)),
    );

    if (selectedFile != null) {
      _cropSelectedImage(selectedFile.path, isProfile);
    }
  }

  Future<void> _cropSelectedImage(String filePath, bool isProfile) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: filePath,
      aspectRatio: isProfile 
          ? const CropAspectRatio(ratioX: 1, ratioY: 1) 
          : const CropAspectRatio(ratioX: 3, ratioY: 1), 
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: isProfile ? 'Potong Profil' : 'Potong Header',
          toolbarColor: primaryBlue,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: true, 
          hideBottomControls: true, 
        ),
        IOSUiSettings(
          title: isProfile ? 'Potong Profil' : 'Potong Header',
          aspectRatioLockEnabled: true,
          resetAspectRatioEnabled: false,
        ),
      ],
    );

    if (croppedFile != null) {
      setState(() {
        if (isProfile) {
          newProfileImage = File(croppedFile.path);
        } else {
          newHeaderImage = File(croppedFile.path);
        }
      });
    }
  }

  void _showImagePickerMenu(bool isProfile) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext sheetCtx) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.vertical(top: Radius.circular(24))
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text(isProfile ? "Ubah Foto Profil" : "Ubah Foto Header", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
              const SizedBox(height: 20),
              
              ListTile(
                leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: primaryBlue.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(Icons.camera_alt_rounded, color: primaryBlue)),
                title: Text("Ambil Foto dari Kamera", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87)),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  _pickFromCamera(isProfile);
                },
              ),
              
              ListTile(
                leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: primaryBlue.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(Icons.photo_library_rounded, color: primaryBlue)),
                title: Text("Pilih dari Galeri", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87)),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  _openCustomGallery(isProfile); 
                },
              ),

              if ((isProfile && (newProfileImage != null || currentProfilePic.isNotEmpty)) || 
                  (!isProfile && (newHeaderImage != null || currentHeaderPic.isNotEmpty)))
                ListTile(
                  leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), shape: BoxShape.circle), child: const Icon(Icons.delete_rounded, color: Colors.red)),
                  title: Text("Hapus Foto", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.red)),
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    setState(() {
                      if (isProfile) {
                        newProfileImage = null;
                        currentProfilePic = "";
                      } else {
                        newHeaderImage = null;
                        currentHeaderPic = "";
                      }
                    });
                  },
                ),
              const SizedBox(height: 10),
            ],
          ),
        );
      }
    );
  }

  Future<String> _convertImageToBase64(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      String base64Image = base64Encode(bytes);
      return "data:image/jpeg;base64,$base64Image"; 
    } catch (e) {
      return "";
    }
  }

  Future<void> _saveProfile() async {
    if (_nameController.text.trim().isEmpty || _usernameController.text.trim().isEmpty) {
      _showCustomToast("Nama dan Username nggak boleh kosong ya!");
      return;
    }

    setState(() => isLoading = true);

    try {
      String finalProfileUrl = currentProfilePic;
      String finalHeaderUrl = currentHeaderPic;

      if (newProfileImage != null) {
        finalProfileUrl = await _convertImageToBase64(newProfileImage!);
      }
      if (newHeaderImage != null) {
        finalHeaderUrl = await _convertImageToBase64(newHeaderImage!);
      }

      // 🔥 PAKE SET & MERGE BIAR AMAN 🔥
      await FirebaseFirestore.instance.collection('users').doc(currentUserId).set({
        'display_name': _nameController.text.trim(),
        'username': "@${_usernameController.text.trim().replaceAll("@", "").replaceAll(" ", "_").toLowerCase()}", 
        'bio': _bioController.text.trim(),
        'pronouns': selectedPronouns,
        'profile_pic': finalProfileUrl,
        'header_pic': finalHeaderUrl,
      }, SetOptions(merge: true));

      if (!mounted) return;
      Navigator.pop(context, true); 
      
    } catch (e) {
      if (!mounted) return;
      _showCustomToast("Gagal menyimpan profil: $e");
      setState(() => isLoading = false);
    }
  }

  void _showPronounsPicker() {
    final pronounsList = ["he/him", "she/her", "they/them", "he/they", "she/they", "it/its", "any pronouns", "ask me"];
    
    showModalBottomSheet(
      context: context, backgroundColor: Colors.transparent, isScrollControlled: true,
      builder: (BuildContext sheetCtx) {
        return Container(
          padding: const EdgeInsets.all(24), decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              Text("Pilih Pronouns", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w900, color: primaryBlue)),
              const SizedBox(height: 15),
              ...pronounsList.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: ListTile(
                  title: Text(p, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: primaryBlue)),
                  trailing: selectedPronouns == p ? Icon(Icons.check_circle_rounded, color: primaryBlue) : null,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  tileColor: selectedPronouns == p ? primaryBlue.withValues(alpha: 0.05) : Colors.transparent,
                  onTap: () {
                    setState(() => selectedPronouns = p);
                    Navigator.pop(sheetCtx);
                  },
                ),
              )),
              const SizedBox(height: 20),
            ],
          ),
        );
      }
    );
  }

  void _showCustomToast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message, style: GoogleFonts.inter(fontWeight: FontWeight.w600)), backgroundColor: Colors.red[700], behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0, centerTitle: false,
        leading: IconButton(icon: Icon(Icons.arrow_back, color: primaryBlue), onPressed: () => Navigator.pop(context)),
        title: Text("Edit Profil", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.w900, fontSize: 18)),
        actions: [
          TextButton(
            onPressed: isLoading ? null : _saveProfile,
            child: isLoading
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : Text("Simpan", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.bold, fontSize: 15)),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: isLoading && currentProfilePic.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 220, 
                    child: Stack(
                      children: [
                        GestureDetector(
                          onTap: () => _showImagePickerMenu(false),
                          child: Container(
                            width: double.infinity, height: 150, decoration: BoxDecoration(color: Colors.grey[300]),
                            child: newHeaderImage != null 
                              ? Image.file(newHeaderImage!, fit: BoxFit.cover)
                              : (currentHeaderPic.startsWith('data:image') 
                                  ? Image.memory(base64Decode(currentHeaderPic.split(',').last), fit: BoxFit.cover) 
                                  : Container(color: Colors.black.withValues(alpha: 0.3), child: const Center(child: Icon(Icons.add_a_photo_outlined, color: Colors.white, size: 30)))),
                          ),
                        ),
                        Positioned(
                          bottom: 20, left: 20,
                          child: GestureDetector(
                            onTap: () => _showImagePickerMenu(true),
                            child: Container(
                              width: 90, height: 90,
                              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, border: Border.all(color: Colors.white, width: 4)),
                              child: ClipOval(
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    if (newProfileImage != null)
                                      Image.file(newProfileImage!, fit: BoxFit.cover)
                                    else if (currentProfilePic.startsWith('data:image'))
                                      Image.memory(base64Decode(currentProfilePic.split(',').last), fit: BoxFit.cover)
                                    else
                                      Image.asset('assets/images/app_icon.png', fit: BoxFit.cover),
                                      
                                    Container(color: Colors.black.withValues(alpha: 0.4), child: const Center(child: Icon(Icons.add_a_photo_outlined, color: Colors.white, size: 26))),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    child: Text("Ketuk foto di atas untuk mengubahnya.", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 10),

                  _buildTextField("Nama", _nameController),
                  _buildTextField("Username", _usernameController, prefixText: "@"),
                  _buildTextField("Bio", _bioController, maxLines: 3),
                  
                  InkWell(
                    onTap: _showPronounsPicker,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Pronouns", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w500)),
                          const SizedBox(height: 8),
                          Text(selectedPronouns.isEmpty ? "Pilih Pronouns" : selectedPronouns, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w900, color: selectedPronouns.isEmpty ? Colors.grey[400] : Colors.black87)),
                          const SizedBox(height: 12),
                          Divider(color: Colors.grey[300], thickness: 1, height: 1),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {int maxLines = 1, String? prefixText}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w500)),
          TextFormField(
            controller: controller, maxLines: maxLines, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.black87),
            decoration: InputDecoration(prefixText: prefixText, prefixStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.black87), isDense: true, contentPadding: const EdgeInsets.symmetric(vertical: 10), enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey[300]!)), focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: primaryBlue, width: 2))),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// HALAMAN GALERI BUATAN SENDIRI 
// ============================================================================
class CustomGalleryPage extends StatefulWidget {
  final Color primaryColor;
  const CustomGalleryPage({super.key, required this.primaryColor});

  @override
  State<CustomGalleryPage> createState() => _CustomGalleryPageState();
}

class _CustomGalleryPageState extends State<CustomGalleryPage> {
  List<AssetEntity> assets = [];
  bool isLoading = true;
  bool isPermissionDenied = false; 

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _loadImages() async {
    try {
      PhotoManager.setIgnorePermissionCheck(true);

      final List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(type: RequestType.image);
      
      if (albums.isNotEmpty) {
        final List<AssetEntity> recentAssets = await albums.first.getAssetListPaged(page: 0, size: 100); 
        setState(() {
          assets = recentAssets;
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      debugPrint("Jurus hacker gagal: $e");
      setState(() {
        isLoading = false;
        isPermissionDenied = true;
      });
    }
  }

  Future<void> _useEmergencyPicker() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null && mounted) {
      Navigator.pop(context, File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.close, color: widget.primaryColor), onPressed: () => Navigator.pop(context)),
        title: Text("Pilih Foto", style: GoogleFonts.inter(color: widget.primaryColor, fontWeight: FontWeight.w900, fontSize: 18)),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: widget.primaryColor))
          : isPermissionDenied 
              ? _buildErrorState() 
              : assets.isEmpty
                  ? Center(child: Text("Tidak ada foto ditemukan.", style: GoogleFonts.inter(color: Colors.grey)))
                  : _buildGrid(),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.no_photography_rounded, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 20),
            Text("Sistem Android Super Ketat", style: GoogleFonts.inter(fontWeight: FontWeight.w900, fontSize: 20, color: widget.primaryColor)),
            const SizedBox(height: 10),
            Text("HP kamu memblokir galeri custom. Tapi santai, pakai jalur resmi di bawah ini pasti tembus!", textAlign: TextAlign.center, style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 14)),
            const SizedBox(height: 30),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: widget.primaryColor, padding: const EdgeInsets.symmetric(vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: _useEmergencyPicker,
                child: Text("Buka Galeri Bawaan HP", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(2),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, 
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: assets.length,
      itemBuilder: (context, index) {
        final asset = assets[index];
        return GestureDetector(
          onTap: () async {
            final File? file = await asset.file;
            if (file != null && mounted) {
              Navigator.pop(context, file);
            }
          },
          child: FutureBuilder<Uint8List?>(
            future: asset.thumbnailDataWithSize(const ThumbnailSize.square(200)),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done && snapshot.data != null) {
                return Image.memory(
                  snapshot.data!,
                  fit: BoxFit.cover,
                );
              }
              return Container(
                color: Colors.grey[200],
                child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              );
            },
          ),
        );
      },
    );
  }
}