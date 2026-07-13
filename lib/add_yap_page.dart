import 'dart:io';
import 'dart:convert'; 
import 'dart:typed_data'; 
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:photo_manager/photo_manager.dart'; 
import 'package:video_player/video_player.dart'; 
import 'package:http/http.dart' as http; 

class AddYapPage extends StatefulWidget {
  final String currentUserId;
  final bool isReply;
  final bool isQuote;
  final String? originalPostId;

  const AddYapPage({
    super.key, 
    required this.currentUserId, 
    this.isReply = false, 
    this.isQuote = false, 
    this.originalPostId,
  });

  @override
  State<AddYapPage> createState() => _AddYapPageState();
}

class _AddYapPageState extends State<AddYapPage> {
  final Color primaryBlue = const Color(0xFF102C54);
  final TextEditingController _textController = TextEditingController();
  
  final List<File> _selectedMediaFiles = [];
  final List<AssetType> _selectedMediaTypes = [];
  final List<VideoPlayerController?> _videoControllers = []; 
  
  bool _isLoading = false;
  double _uploadProgress = 0.0; 

  @override
  void dispose() {
    _textController.dispose();
    for (var vc in _videoControllers) {
      vc?.dispose();
    }
    super.dispose();
  }

  void _removeMedia(int index) {
    setState(() {
      _selectedMediaFiles.removeAt(index);
      _selectedMediaTypes.removeAt(index);
      _videoControllers[index]?.dispose();
      _videoControllers.removeAt(index);
    });
  }

  Future<void> _openHackerGallery() async {
    if (_selectedMediaFiles.length >= 4) {
      // Notifikasi kecil di atas kalau udah kepenuhan
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Maksimal 4 media ya bosku! 😎", style: GoogleFonts.inter(fontWeight: FontWeight.bold)), backgroundColor: Colors.red, behavior: SnackBarBehavior.floating)
      );
      return;
    }

    final int sisaKuota = 4 - _selectedMediaFiles.length;

    final List<AssetEntity>? newAssets = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CustomHackerGalleryPage(primaryColor: primaryBlue, maxCount: sisaKuota)),
    );

    if (newAssets != null && newAssets.isNotEmpty) {
      for (var asset in newAssets) {
        final File? file = await asset.file;
        if (file != null) {
          _selectedMediaFiles.add(file);
          _selectedMediaTypes.add(asset.type);

          if (asset.type == AssetType.video) {
            VideoPlayerController vc = VideoPlayerController.file(file);
            _videoControllers.add(vc);
            
            vc.initialize().then((_) {
              if (mounted) {
                setState(() {}); 
                vc.setVolume(0); 
                vc.setLooping(true);
                vc.play(); 
              }
            });
          } else {
            _videoControllers.add(null); 
          }
        }
      }
      setState(() {});
    }
  }

  Future<void> _postYap() async {
    if (_textController.text.trim().isEmpty && _selectedMediaFiles.isEmpty) return;

    setState(() {
      _isLoading = true;
      _uploadProgress = 0.05; 
    });

    List<String> mediaUrls = [];
    List<String> mediaTypesStr = [];

    try {
      if (_selectedMediaFiles.isNotEmpty) {
        final String cloudName = "dlgb43v2h"; 
        final String uploadPreset = "gymray_preset"; 
        final Uri apiUrl = Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/auto/upload");

        for (int i = 0; i < _selectedMediaFiles.length; i++) {
          var request = http.MultipartRequest("POST", apiUrl);
          request.fields['upload_preset'] = uploadPreset;

          var fileStream = http.ByteStream(_selectedMediaFiles[i].openRead());
          var length = await _selectedMediaFiles[i].length();

          var multipartFile = http.MultipartFile(
            'file', fileStream, length,
            filename: _selectedMediaFiles[i].path.split('/').last,
          );
          request.files.add(multipartFile);

          final responseStream = await request.send();
          final response = await http.Response.fromStream(responseStream);
          
          if (response.statusCode == 200) {
            var jsonMap = jsonDecode(response.body);
            mediaUrls.add(jsonMap['secure_url']);
            mediaTypesStr.add(_selectedMediaTypes[i] == AssetType.video ? "video" : "image");
            
            setState(() {
              _uploadProgress = 0.05 + (0.9 * ((i + 1) / _selectedMediaFiles.length));
            });
          } else {
            throw Exception("Gagal upload media ke-$i");
          }
        }
      }

      setState(() => _uploadProgress = 1.0); 

      await FirebaseFirestore.instance.collection('yaps').add({
        'user_id': widget.currentUserId, 
        'text': _textController.text.trim(),
        'image_url': mediaUrls.isNotEmpty ? mediaUrls[0] : "", 
        'media_type': mediaTypesStr.isNotEmpty ? mediaTypesStr[0] : "text_only", 
        'media_urls': mediaUrls,     
        'media_types': mediaTypesStr, 
        'timestamp': FieldValue.serverTimestamp(), 
        'likes': [], 
        'replies': 0,
        'retweets': 0,
        'views': 0,
        'is_reply': widget.isReply,
        'is_quote': widget.isQuote,
        'original_post_id': widget.originalPostId,
      });

      if (!mounted) return;
      Navigator.pop(context, true); 

    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    String titleText = "Post Yap";
    String hintText = "Apa yang lagi kamu pikirin, gym bro?";
    if (widget.isReply) { titleText = "Reply Yap"; hintText = "Post your reply..."; }
    if (widget.isQuote) { titleText = "Quote Yap"; hintText = "Add a comment..."; }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: Icon(Icons.close, color: primaryBlue), onPressed: () => Navigator.pop(context)),
        title: Text(titleText, style: GoogleFonts.inter(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15, top: 10, bottom: 10),
            child: ElevatedButton(
              onPressed: _isLoading ? null : _postYap,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue, foregroundColor: Colors.white, elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 20),
              ),
              child: _isLoading 
                ? Text("${(_uploadProgress * 100).toInt()}%", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13))
                : Text("Post", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13)),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              if (_isLoading)
                LinearProgressIndicator(
                  value: _uploadProgress == 0 ? null : _uploadProgress, 
                  backgroundColor: Colors.grey[200],
                  color: primaryBlue,
                  minHeight: 3,
                ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StreamBuilder<DocumentSnapshot>(
                            stream: FirebaseFirestore.instance.collection('users').doc(widget.currentUserId).snapshots(),
                            builder: (context, snapshot) {
                              String profilePicUrl = "";
                              if (snapshot.hasData && snapshot.data!.exists) {
                                var data = snapshot.data!.data() as Map<String, dynamic>;
                                profilePicUrl = data['profile_pic'] ?? "";
                              }
                              return CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.grey[200],
                                backgroundImage: profilePicUrl.isEmpty 
                                  ? const AssetImage('assets/images/app_icon.png') as ImageProvider
                                  : (profilePicUrl.startsWith('data:image') 
                                      ? MemoryImage(base64Decode(profilePicUrl.split(',').last.replaceAll(RegExp(r'\s+'), '')))
                                      : NetworkImage(profilePicUrl) as ImageProvider),
                              );
                            }
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _textController, maxLines: null, style: GoogleFonts.inter(fontSize: 16),
                              decoration: InputDecoration(hintText: hintText, border: InputBorder.none),
                            ),
                          ),
                        ],
                      ),
                      
                      if (_selectedMediaFiles.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: _selectedMediaFiles.length == 1 ? 1 : 2, 
                            crossAxisSpacing: 8, mainAxisSpacing: 8,
                            childAspectRatio: _selectedMediaFiles.length == 1 ? 4/3 : 1,
                          ),
                          itemCount: _selectedMediaFiles.length,
                          itemBuilder: (context, index) {
                            return Stack(
                              fit: StackFit.expand,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: _selectedMediaTypes[index] == AssetType.video && _videoControllers[index] != null && _videoControllers[index]!.value.isInitialized
                                    ? FittedBox(fit: BoxFit.cover, child: SizedBox(width: _videoControllers[index]!.value.size.width, height: _videoControllers[index]!.value.size.height, child: VideoPlayer(_videoControllers[index]!)))
                                    : Image.file(_selectedMediaFiles[index], fit: BoxFit.cover),
                                ),
                                if (_selectedMediaTypes[index] == AssetType.video)
                                  const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 30)),
                                Positioned(
                                  top: 8, right: 8,
                                  child: GestureDetector(
                                    onTap: () => _removeMedia(index),
                                    child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle), child: const Icon(Icons.close, color: Colors.white, size: 16)),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey[200]!))),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.image_outlined, color: _selectedMediaFiles.length >= 4 ? Colors.grey : primaryBlue),
                    onPressed: (_isLoading || _selectedMediaFiles.length >= 4) ? null : _openHackerGallery,
                  ),
                  const Spacer(),
                  if (_selectedMediaFiles.isNotEmpty)
                    Text("${_selectedMediaFiles.length}/4 Media", style: GoogleFonts.inter(color: primaryBlue, fontWeight: FontWeight.bold, fontSize: 13)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomHackerGalleryPage extends StatefulWidget {
  final Color primaryColor;
  final int maxCount; 
  const CustomHackerGalleryPage({super.key, required this.primaryColor, required this.maxCount});
  @override State<CustomHackerGalleryPage> createState() => _CustomHackerGalleryPageState();
}

class _CustomHackerGalleryPageState extends State<CustomHackerGalleryPage> {
  List<AssetEntity> assets = [];
  final List<AssetEntity> _selectedAssets = []; 
  bool isLoading = true;

  @override void initState() { super.initState(); _loadImagesHackerWay(); }

  Future<void> _loadImagesHackerWay() async {
    try {
      await PhotoManager.requestPermissionExtend();
      PhotoManager.setIgnorePermissionCheck(true);
      final List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(type: RequestType.common);
      if (albums.isNotEmpty) {
        final List<AssetEntity> recentAssets = await albums.first.getAssetListPaged(page: 0, size: 100); 
        setState(() { assets = recentAssets; isLoading = false; });
      } else { setState(() => isLoading = false); }
    } catch (e) { setState(() => isLoading = false); }
  }

  void _toggleSelection(AssetEntity asset) {
    setState(() {
      if (_selectedAssets.contains(asset)) {
        _selectedAssets.remove(asset);
      } else {
        if (_selectedAssets.length < widget.maxCount) {
          _selectedAssets.add(asset);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Sisa kuota cuma ${widget.maxCount} bosku! ✌️"), backgroundColor: Colors.red, duration: const Duration(seconds: 1)));
        }
      }
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pilih Media", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16)), 
        backgroundColor: Colors.white, elevation: 0, foregroundColor: Colors.black,
        actions: [
          if (_selectedAssets.isNotEmpty)
            TextButton(
              onPressed: () => Navigator.pop(context, _selectedAssets),
              child: Text("Selesai (${_selectedAssets.length})", style: GoogleFonts.inter(color: widget.primaryColor, fontWeight: FontWeight.w900)),
            )
        ],
      ),
      body: isLoading ? const Center(child: CircularProgressIndicator()) : GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 2, mainAxisSpacing: 2),
        itemCount: assets.length,
        itemBuilder: (context, index) {
          final asset = assets[index];
          final isSelected = _selectedAssets.contains(asset);
          final selectedIndex = _selectedAssets.indexOf(asset) + 1;

          return GestureDetector(
            onTap: () => _toggleSelection(asset),
            child: Stack(
              fit: StackFit.expand,
              children: [
                FutureBuilder<Uint8List?>(
                  future: asset.thumbnailDataWithSize(const ThumbnailSize.square(250)),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done && snapshot.data != null) {
                      return Image.memory(snapshot.data!, fit: BoxFit.cover);
                    }
                    return Container(color: Colors.grey[200], child: const Center(child: CircularProgressIndicator(strokeWidth: 2)));
                  },
                ),
                
                if (asset.type == AssetType.video)
                  Positioned(
                    bottom: 4, right: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(4)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.play_arrow, color: Colors.white, size: 14),
                          const SizedBox(width: 2),
                          Text(_formatDuration(asset.videoDuration), style: GoogleFonts.inter(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),

                if (isSelected)
                  Container(
                    color: widget.primaryColor.withValues(alpha: 0.4),
                    alignment: Alignment.topRight,
                    padding: const EdgeInsets.all(6),
                    child: Container(
                      width: 24, height: 24,
                      decoration: BoxDecoration(color: widget.primaryColor, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                      child: Center(child: Text("$selectedIndex", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}