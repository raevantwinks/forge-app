import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🔥 WAJIB TAMBAH INI
import 'dart:math';
import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'dart:typed_data';

import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'package:photo_manager/photo_manager.dart';
import 'package:gym_ray/edit_profile_page.dart';
import 'package:gym_ray/add_yap_page.dart';
import 'package:video_player/video_player.dart';

class YappingPage extends StatefulWidget {
  const YappingPage({super.key});

  @override
  State<YappingPage> createState() => _YappingPageState();
}

class _YappingPageState extends State<YappingPage>
    with AutomaticKeepAliveClientMixin {
  final Color primaryBlue = const Color(0xFF102C54);
  final Color bgSoft = const Color(0xFFF8F9FA);

  // 🔥 UBAH INI BIAR SINKRON SAMA AKUN FIREBASE YANG LAGI LOGIN 🔥
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "user_demo_123";

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _checkAndGenerateUser();
  }

  Future<void> _checkAndGenerateUser() async {
    try {
      var doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      if (!doc.exists) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .set({
          'display_name': "Forge User",
          'username': "@user_${10000000 + Random().nextInt(89999999)}",
          'bio': "",
          'pronouns': "",
          'profile_pic': "",
          'header_pic': "",
        }, SetOptions(merge: true)); // Pakai merge biar aman
      } 
    } catch (e) {
      debugPrint("Gagal generate user: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    AddYapPage(currentUserId: currentUserId))),
        backgroundColor: primaryBlue,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      
      // 🔥 BUNGKUS PAKE STREAM BUILDER BIAR HEADER PROFIL REALTIME 🔥
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('users').doc(currentUserId).snapshots(),
        builder: (context, snapshot) {
          
          // Data Default
          String displayName = "Forge User";
          String username = "";
          String profilePicUrl = "";
          String headerPicUrl = "";
          String bio = "";
          String pronouns = "";

          if (snapshot.hasData && snapshot.data!.exists) {
            var data = snapshot.data!.data() as Map<String, dynamic>;
            displayName = data['display_name'] ?? displayName;
            username = data['username'] ?? "";
            profilePicUrl = data['profile_pic'] ?? "";
            headerPicUrl = data['header_pic'] ?? "";
            bio = data['bio'] ?? "";
            pronouns = data['pronouns'] ?? "";
          }

          return DefaultTabController(
            length: 2,
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 190,
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                height: 150,
                                color: Colors.grey[300],
                                child: headerPicUrl.isEmpty
                                    ? const Icon(Icons.image,
                                        color: Colors.grey, size: 40)
                                    : (headerPicUrl.startsWith('data:image')
                                        ? Image.memory(
                                            base64Decode(headerPicUrl
                                                .split(',')
                                                .last
                                                .replaceAll(RegExp(r'\s+'), '')),
                                            fit: BoxFit.cover,
                                            errorBuilder: (c, e, s) => const Icon(
                                                Icons.broken_image,
                                                color: Colors.grey))
                                        : Image.network(headerPicUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder: (c, e, s) => const Icon(
                                                Icons.broken_image,
                                                color: Colors.grey))),
                              ),
                              Positioned(
                                top: MediaQuery.of(context).padding.top + 10,
                                right: 15,
                                child: GestureDetector(
                                  onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const EditProfilePage())),
                                  child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          color:
                                              Colors.black.withValues(alpha: 0.5),
                                          shape: BoxShape.circle),
                                      child: const Icon(Icons.edit,
                                          color: Colors.white, size: 20)),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                left: 15,
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Colors.white, width: 3)),
                                  child: ClipOval(
                                    child: profilePicUrl.isEmpty
                                        ? Image.asset('assets/images/app_icon.png',
                                            fit: BoxFit.cover)
                                        : (profilePicUrl.startsWith('data:image')
                                            ? Image.memory(
                                                base64Decode(profilePicUrl
                                                    .split(',')
                                                    .last
                                                    .replaceAll(RegExp(r'\s+'), '')),
                                                fit: BoxFit.cover,
                                                errorBuilder: (c, e, s) =>
                                                    Image.asset(
                                                        'assets/images/app_icon.png',
                                                        fit: BoxFit.cover))
                                            : Image.network(profilePicUrl,
                                                fit: BoxFit.cover,
                                                errorBuilder: (c, e, s) =>
                                                    Image.asset(
                                                        'assets/images/app_icon.png',
                                                        fit: BoxFit.cover))),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(displayName,
                                  style: GoogleFonts.inter(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.black)),
                              const SizedBox(height: 2),
                              Text(username,
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey[600])),
                              const SizedBox(height: 12),
                              if (bio.isNotEmpty) ...[
                                Text(bio,
                                    style: GoogleFonts.inter(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black87)),
                                const SizedBox(height: 8)
                              ],
                              if (pronouns.isNotEmpty) ...[
                                Row(children: [
                                  Icon(Icons.person_outline,
                                      size: 16, color: Colors.grey[600]),
                                  const SizedBox(width: 5),
                                  Text(pronouns,
                                      style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.grey[600]))
                                ]),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _SliverAppBarDelegate(
                      TabBar(
                          labelColor: primaryBlue,
                          indicatorColor: primaryBlue,
                          tabs: const [
                            Tab(text: "Postingan"),
                            Tab(text: "Media")
                          ]),
                    ),
                  ),
                ];
              },
              body: TabBarView(children: [
                KeepAliveWrapper(
                    child: FeedListWidget(
                        isMediaOnly: false,
                        currentUserId: currentUserId,
                        myProfilePic: profilePicUrl)),
                KeepAliveWrapper(
                    child: FeedListWidget(
                        isMediaOnly: true,
                        currentUserId: currentUserId,
                        myProfilePic: profilePicUrl))
              ]),
            ),
          );
        }
      ),
    );
  }
}

// ============================================================================
// WIDGET FEED LIST DENGAN PULL TO REFRESH 🔥
// ============================================================================
class FeedListWidget extends StatefulWidget {
  final bool isMediaOnly;
  final String currentUserId;
  final String myProfilePic;

  const FeedListWidget(
      {super.key,
      required this.isMediaOnly,
      required this.currentUserId,
      required this.myProfilePic});

  @override
  State<FeedListWidget> createState() => _FeedListWidgetState();
}

class _FeedListWidgetState extends State<FeedListWidget> {
  List<DocumentSnapshot> _docs = [];
  bool _isLoading = true;
  StreamSubscription? _sub;

  @override
  void initState() {
    super.initState();
    _fetchFeed();
  }

  void _fetchFeed() {
    _sub = FirebaseFirestore.instance
        .collection('yaps')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .listen((snapshot) {
      if (!mounted) return;
      
      // 🔥 FILTER UTAMA: CUMA NAMPILIN POSTINGAN MILIK SENDIRI 🔥
      var rawDocs = snapshot.docs.where((doc) {
        var data = doc.data();
        return data['user_id'] == widget.currentUserId; // Cek KTP di sini
      }).toList();

      if (widget.isMediaOnly) {
        rawDocs = rawDocs.where((doc) {
          var d = doc.data();
          List urls = d['media_urls'] ?? [];
          return urls.isNotEmpty ||
              (d['image_url'] != null &&
                  d['image_url'].toString().isNotEmpty);
        }).toList();
      }

      setState(() {
        _docs = rawDocs;
        _isLoading = false;
      });
    });
  }

  // FUNGSI PULL TO REFRESH
  Future<void> _handleRefresh() async {
    // Restart pencarian data
    _sub?.cancel();
    setState(() => _isLoading = true);
    _fetchFeed();
    // Beri sedikit delay estetika loading
    await Future.delayed(const Duration(milliseconds: 700));
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_docs.isEmpty) {
      return RefreshIndicator(
        onRefresh: _handleRefresh,
        color: const Color(0xFF102C54),
        // Membungkus text kosong dengan SingleChildScrollView biar tetap bisa ditarik
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.5,
            child: Center(
              child: Text(
                  widget.isMediaOnly
                      ? "Belum ada media."
                      : "Belum ada postingan.",
                  style: GoogleFonts.inter(
                      color: Colors.grey, fontWeight: FontWeight.w500))),
          ),
        ),
      );
    }

    // MEMBUNGKUS LISTVIEW DENGAN REFRESH INDICATOR
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      color: const Color(0xFF102C54), // primaryBlue
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(), // Wajib agar bisa di-scroll walaupun list pendek
        padding: const EdgeInsets.only(top: 10, bottom: 80),
        itemCount: _docs.length,
        separatorBuilder: (context, index) => Divider(color: Colors.grey[200]),
        itemBuilder: (context, index) {
          var data = _docs[index].data() as Map<String, dynamic>;
          String docId = _docs[index].id;

          return YapCardWidget(
            key: ValueKey(docId),
            docId: docId,
            data: data,
            currentUserId: widget.currentUserId,
            myProfilePic: widget.myProfilePic,
          );
        },
      ),
    );
  }
}

class KeepAliveWrapper extends StatefulWidget {
  final Widget child;
  const KeepAliveWrapper({super.key, required this.child});
  @override
  State<KeepAliveWrapper> createState() => _KeepAliveWrapperState();
}

class _KeepAliveWrapperState extends State<KeepAliveWrapper>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);
  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
          BuildContext context, double shrinkOffset, bool overlapsContent) =>
      Container(color: Colors.white, child: _tabBar);

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}

// ============================================================================
// WIDGET POSTINGAN
// ============================================================================
class YapCardWidget extends StatefulWidget {
  final String docId;
  final Map<String, dynamic> data;
  final String currentUserId;
  final String myProfilePic;

  const YapCardWidget(
      {super.key,
      required this.docId,
      required this.data,
      required this.currentUserId,
      required this.myProfilePic});

  @override
  State<YapCardWidget> createState() => _YapCardWidgetState();
}

class _YapCardWidgetState extends State<YapCardWidget>
    with AutomaticKeepAliveClientMixin {
  final Color primaryBlue = const Color(0xFF102C54);
  final ScreenshotController _screenshotController = ScreenshotController();

  @override
  bool get wantKeepAlive => true;

  bool _isSharing = false;
  bool _hasViewed = false;
  bool _isLoadingExtras = true;

  String posterName = "Gym Ray User";
  String posterUsername = "@user";
  String posterPic = "";

  String _replyToUsername = "";
  Map<String, dynamic>? _quotedPostData;
  Map<String, dynamic>? _quotedUserData;

  late bool _isLiked;
  late int _likesCount;
  late int _repliesCount;
  late int _retweetsCount;
  late int _viewsCount;

  // 🔥 TAMBAHAN STREAM SUBSCRIPTION BIAR NAMA & FOTO POSTINGAN REALTIME 🔥
  StreamSubscription? _posterSub;

  @override
  void initState() {
    super.initState();
    _syncData();
    _fetchAllExtraData();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasViewed) {
        _hasViewed = true;
        FirebaseFirestore.instance
            .collection('yaps')
            .doc(widget.docId)
            .update({'views': FieldValue.increment(1)});
      }
    });
  }

  @override
  void didUpdateWidget(covariant YapCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncData();
  }

  void _syncData() {
    List likesList =
        widget.data['likes'] is List ? widget.data['likes'] : [];
    _isLiked = likesList.contains(widget.currentUserId);
    _likesCount = likesList.length;
    _repliesCount = widget.data['replies'] ?? 0;
    _retweetsCount = widget.data['retweets'] ?? 0;
    _viewsCount = widget.data['views'] ?? 0;
  }

  Future<void> _fetchAllExtraData() async {
    try {
      // 🔥 GANTI DARI FUTURE (.get) JADI STREAM (.listen) BIAR REALTIME 🔥
      _posterSub = FirebaseFirestore.instance
          .collection('users')
          .doc(widget.data['user_id'])
          .snapshots()
          .listen((snap) {
        if (snap.exists && mounted) {
          setState(() {
            var uData = snap.data() as Map<String, dynamic>;
            posterName = uData['display_name'] ?? posterName;
            posterUsername = uData['username'] ?? posterUsername;
            posterPic = uData['profile_pic'] ?? "";
          });
        }
      });

      if (widget.data['is_reply'] == true &&
          widget.data['original_post_id'] != null) {
        var origSnap = await FirebaseFirestore.instance
            .collection('yaps')
            .doc(widget.data['original_post_id'])
            .get();
        if (origSnap.exists) {
          String origUserId =
              (origSnap.data() as Map<String, dynamic>)['user_id'] ?? "";
          var userSnap = await FirebaseFirestore.instance
              .collection('users')
              .doc(origUserId)
              .get();
          if (userSnap.exists) {
            _replyToUsername =
                (userSnap.data() as Map<String, dynamic>)['username'] ??
                    "@user";
          }
        }
      }

      if (widget.data['is_quote'] == true &&
          widget.data['original_post_id'] != null) {
        var qSnap = await FirebaseFirestore.instance
            .collection('yaps')
            .doc(widget.data['original_post_id'])
            .get();
        if (qSnap.exists) {
          _quotedPostData = qSnap.data() as Map<String, dynamic>;
          var qUserSnap = await FirebaseFirestore.instance
              .collection('users')
              .doc(_quotedPostData!['user_id'])
              .get();
          if (qUserSnap.exists) {
            _quotedUserData = qUserSnap.data() as Map<String, dynamic>;
          }
        } else {
          _quotedPostData = {'deleted': true};
        }
      }
    } catch (e) {
      debugPrint("Gagal get extra data: $e");
    } finally {
      if (mounted) setState(() => _isLoadingExtras = false);
    }
  }

  @override
  void dispose() {
    _posterSub?.cancel();
    super.dispose();
  }

  String _timeAgo(Timestamp timestamp) {
    DateTime postTime = timestamp.toDate();
    Duration diff = DateTime.now().difference(postTime);
    if (diff.inDays > 7) {
      return "${postTime.day}/${postTime.month}/${postTime.year}";
    } else if (diff.inDays > 0)
      return "${diff.inDays}d";
    else if (diff.inHours > 0)
      return "${diff.inHours}h";
    else if (diff.inMinutes > 0)
      return "${diff.inMinutes}m";
    else
      return "Now";
  }

  String _formatCount(int count) {
    if (count <= 0) return "";
    if (count >= 1000000) return "${(count / 1000000).toStringAsFixed(1)}M";
    if (count >= 1000) return "${(count / 1000).toStringAsFixed(1)}K";
    return count.toString();
  }

  void _handleLike() {
    setState(() {
      if (_isLiked) {
        _isLiked = false;
        _likesCount -= 1;
        FirebaseFirestore.instance.collection('yaps').doc(widget.docId).update(
            {'likes': FieldValue.arrayRemove([widget.currentUserId])});
      } else {
        _isLiked = true;
        _likesCount += 1;
        FirebaseFirestore.instance.collection('yaps').doc(widget.docId).update(
            {'likes': FieldValue.arrayUnion([widget.currentUserId])});
      }
    });
  }

  void _handleReply() async {
    final bool? success = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => AddYapPage(
                currentUserId: widget.currentUserId,
                isReply: true,
                originalPostId: widget.docId)));
    if (success == true) {
      setState(() => _repliesCount += 1);
      FirebaseFirestore.instance
          .collection('yaps')
          .doc(widget.docId)
          .update({'replies': FieldValue.increment(1)});
    }
  }

  void _handleQuote() async {
    final bool? success = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => AddYapPage(
                currentUserId: widget.currentUserId,
                isQuote: true,
                originalPostId: widget.docId)));
    if (success == true) {
      setState(() => _retweetsCount += 1);
      FirebaseFirestore.instance
          .collection('yaps')
          .doc(widget.docId)
          .update({'retweets': FieldValue.increment(1)});
    }
  }

  void _showPostOptions() {
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        builder: (BuildContext sheetCtx) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10))),
                const SizedBox(height: 20),
                ListTile(
                  leading: Icon(Icons.edit_rounded, color: primaryBlue),
                  title: Text("Edit Postingan",
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold, color: primaryBlue)),
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    _showEditPostSheet();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete_outline_rounded,
                      color: Colors.red),
                  title: Text("Hapus Postingan",
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold, color: Colors.red)),
                  onTap: () async {
                    Navigator.pop(sheetCtx);
                    await FirebaseFirestore.instance
                        .collection('yaps')
                        .doc(widget.docId)
                        .delete();
                  },
                ),
              ],
            ),
          );
        });
  }

  void _showEditPostSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return EditYapSheet(
            docId: widget.docId,
            initialText: widget.data['text'] ?? "",
            initialImageUrl: widget.data['image_url'] ?? "",
            profilePicUrl: widget.myProfilePic,
            initialMediaType: widget.data['media_type'] ?? "image");
      },
    );
  }

  void _showFullScreenImage(String imageUrl) {
    if (imageUrl.isEmpty) return;
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.all(0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: Colors.black.withValues(alpha: 0.8)),
                InteractiveViewer(
                    child: imageUrl.startsWith('data:image')
                        ? Image.memory(
                            base64Decode(imageUrl.split(',').last),
                            fit: BoxFit.contain)
                        : Image.network(imageUrl, fit: BoxFit.contain)),
                Positioned(
                    top: 40,
                    right: 20,
                    child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.5),
                                shape: BoxShape.circle),
                            child: const Icon(Icons.close_rounded,
                                color: Colors.white, size: 24))))
              ],
            ),
          );
        });
  }

  Future<void> _shareToInstagramStory() async {
    setState(() => _isSharing = true);
    try {
      final Uint8List? image = await _screenshotController.capture(
          delay: const Duration(milliseconds: 10), pixelRatio: 3.0);
      if (image != null) {
        final directory = await getTemporaryDirectory();
        final imagePath = await File(
                '${directory.path}/gym_ray_share_${DateTime.now().millisecondsSinceEpoch}.png')
            .create();
        await imagePath.writeAsBytes(image);
        await SharePlus.instance.share(ShareParams(
            files: [XFile(imagePath.path)],
            text: 'Lihat postingan seru ini dari Gym Ray! 💪🔥'));
      }
    } catch (e) {
      debugPrint("Gagal share: $e");
    } finally {
      setState(() => _isSharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    List<dynamic> mediaUrls = widget.data['media_urls'] ??
        (widget.data['image_url'] != null &&
                widget.data['image_url'].toString().isNotEmpty
            ? [widget.data['image_url']]
            : []);
    List<dynamic> mediaTypes = widget.data['media_types'] ??
        [widget.data['media_type'] ?? "image"];

    return Screenshot(
      controller: _screenshotController,
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey[200],
              backgroundImage: posterPic.isEmpty
                  ? const AssetImage('assets/images/app_icon.png')
                      as ImageProvider
                  : (posterPic.startsWith('data:image')
                      ? MemoryImage(base64Decode(posterPic.split(',').last))
                      : NetworkImage(posterPic) as ImageProvider),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: RichText(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            text: TextSpan(children: [
                              TextSpan(
                                  text: "$posterName ",
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black)),
                              TextSpan(
                                  text: posterUsername,
                                  style: GoogleFonts.inter(
                                      fontSize: 13, color: Colors.grey[600])),
                              TextSpan(
                                  text:
                                      " • ${_timeAgo(widget.data['timestamp'] ?? Timestamp.now())}",
                                  style: GoogleFonts.inter(
                                      fontSize: 13, color: Colors.grey[600])),
                            ])),
                      ),
                      if (widget.currentUserId == widget.data['user_id'])
                        GestureDetector(
                            onTap: _showPostOptions,
                            child: const Icon(Icons.more_vert,
                                size: 18, color: Colors.grey))
                    ],
                  ),

                  if (widget.data['is_reply'] == true &&
                      widget.data['original_post_id'] != null &&
                      _replyToUsername.isNotEmpty)
                    Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text("Replying to $_replyToUsername",
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                color: primaryBlue,
                                fontWeight: FontWeight.w500))),

                  if ((widget.data['text'] ?? "").isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(widget.data['text'] ?? "",
                        style: GoogleFonts.inter(
                            fontSize: 14, color: Colors.black87, height: 1.4))
                  ],

                  if (mediaUrls.length == 1) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: mediaTypes[0] == 'video'
                          ? FeedVideoWidget(
                              key: ValueKey(mediaUrls[0]),
                              videoUrl: mediaUrls[0],
                              isGrid: false)
                          : GestureDetector(
                              onTap: () => _showFullScreenImage(mediaUrls[0]),
                              child: mediaUrls[0].startsWith('data:image')
                                  ? Image.memory(
                                      base64Decode(
                                          mediaUrls[0].split(',').last),
                                      fit: BoxFit.contain)
                                  : Image.network(mediaUrls[0],
                                      fit: BoxFit.contain),
                            ),
                    ),
                  ] else if (mediaUrls.length > 1) ...[
                    const SizedBox(height: 10),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                        childAspectRatio:
                            mediaUrls.length == 2 ? 8 / 9 : 1,
                      ),
                      itemCount: mediaUrls.length,
                      itemBuilder: (context, i) {
                        String url = mediaUrls[i];
                        String type =
                            (mediaTypes.length > i) ? mediaTypes[i] : 'image';
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: type == 'video'
                              ? FeedVideoWidget(
                                  key: ValueKey(url),
                                  videoUrl: url,
                                  isGrid: true)
                              : GestureDetector(
                                  onTap: () => _showFullScreenImage(url),
                                  child: url.startsWith('data:image')
                                      ? Image.memory(
                                          base64Decode(url.split(',').last),
                                          fit: BoxFit.cover)
                                      : Image.network(url, fit: BoxFit.cover),
                                ),
                        );
                      },
                    ),
                  ],

                  if (widget.data['is_quote'] == true &&
                      widget.data['original_post_id'] != null)
                    _buildCachedQuotedPost(),

                  const SizedBox(height: 12),

                  if (!_isSharing)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _twitterBtn(Icons.chat_bubble_outline,
                            _formatCount(_repliesCount), _handleReply),
                        _twitterBtn(Icons.repeat, _formatCount(_retweetsCount),
                            _handleQuote,
                            color: Colors.green, active: _retweetsCount > 0),
                        _twitterBtn(
                            _isLiked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            _formatCount(_likesCount),
                            _handleLike,
                            color: Colors.red,
                            active: _isLiked),
                        _twitterBtn(
                            Icons.bar_chart, _formatCount(_viewsCount), () {}),
                        _twitterBtn(Icons.share_outlined, "",
                            _shareToInstagramStory),
                      ],
                    )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCachedQuotedPost() {
    if (_isLoadingExtras) {
      return const SizedBox(
          height: 50, child: Center(child: CircularProgressIndicator()));
    }

    if (_quotedPostData == null || _quotedPostData!['deleted'] == true) {
      return Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(16)),
          child: Text("This post was deleted.",
              style: GoogleFonts.inter(
                  color: Colors.grey, fontStyle: FontStyle.italic)));
    }

    String qText = _quotedPostData!['text'] ?? "";
    List<dynamic> qUrls = _quotedPostData!['media_urls'] ??
        (_quotedPostData!['image_url'] != null &&
                _quotedPostData!['image_url'].toString().isNotEmpty
            ? [_quotedPostData!['image_url']]
            : []);
    List<dynamic> qTypes = _quotedPostData!['media_types'] ??
        [_quotedPostData!['media_type'] ?? "image"];

    String qName = _quotedUserData?['display_name'] ?? "User";
    String qUser = _quotedUserData?['username'] ?? "@user";
    String qPic = _quotedUserData?['profile_pic'] ?? "";

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.grey[200],
                  backgroundImage: qPic.isEmpty
                      ? const AssetImage('assets/images/app_icon.png')
                          as ImageProvider
                      : (qPic.startsWith('data:')
                          ? MemoryImage(base64Decode(qPic.split(',').last))
                          : NetworkImage(qPic) as ImageProvider)),
              const SizedBox(width: 8),
              Expanded(
                  child: RichText(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(children: [
                        TextSpan(
                            text: "$qName ",
                            style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black)),
                        TextSpan(
                            text: qUser,
                            style: GoogleFonts.inter(
                                fontSize: 13, color: Colors.grey[600]))
                      ]))),
            ],
          ),
          if (qText.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(qText,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(fontSize: 13, color: Colors.black87))
          ],
          if (qUrls.isNotEmpty && qUrls[0].toString().startsWith('http')) ...[
            const SizedBox(height: 10),
            ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: qTypes[0] == 'video'
                    ? FeedVideoWidget(
                        key: ValueKey("quote_${qUrls[0]}"),
                        videoUrl: qUrls[0],
                        isGrid: false)
                    : ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 300),
                        child: Image.network(qUrls[0],
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) => Container(
                                height: 100, color: Colors.grey[200]))))
          ]
        ],
      ),
    );
  }

  Widget _twitterBtn(IconData icon, String label, VoidCallback onTap,
      {Color? color, bool active = false}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Row(
          children: [
            Icon(icon, size: 18, color: active ? color : Colors.grey),
            const SizedBox(width: 5),
            if (label.isNotEmpty)
              Text(label,
                  style: TextStyle(
                      color: active ? color : Colors.grey, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// 🔥 VIDEO PLAYER — ROOT CAUSE FIX 🔥
// ============================================================================
class FeedVideoWidget extends StatefulWidget {
  final String videoUrl;
  final bool isGrid;

  const FeedVideoWidget(
      {super.key, required this.videoUrl, this.isGrid = false});

  @override
  State<FeedVideoWidget> createState() => _FeedVideoWidgetState();
}

class _FeedVideoWidgetState extends State<FeedVideoWidget>
    with AutomaticKeepAliveClientMixin, WidgetsBindingObserver {
  late VideoPlayerController _controller;
  bool _isInit = false;
  bool _showBtn = true;
  Timer? _hideButtonTimer;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller =
        VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
          ..initialize().then((_) {
            if (mounted) {
              setState(() => _isInit = true);
              _controller.setLooping(true);
            }
          });
  }

  @override
  void deactivate() {
    _pauseVideo();
    super.deactivate();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_isInit) return;
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden) {
      _pauseVideo();
    }
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (info.visibleFraction == 0.0) {
      _pauseVideo();
    }
  }

  void _pauseVideo() {
    if (!_isInit || !_controller.value.isPlaying) return;
    _controller.pause(); 
    _hideButtonTimer?.cancel();
    if (mounted) setState(() => _showBtn = true);
  }

  Future<void> _playVideo() async {
    if (!_isInit || _controller.value.isPlaying) return;
    await _controller.play(); 
    _startHideButtonTimer();
    if (mounted) setState(() {});
  }

  void _togglePlayPause() {
    if (!_isInit) return;
    if (_controller.value.isPlaying) {
      _pauseVideo();
    } else {
      _playVideo();
    }
  }

  void _startHideButtonTimer() {
    _hideButtonTimer?.cancel();
    _hideButtonTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showBtn = false);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _hideButtonTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (!_isInit) {
      return Container(
          height: 200,
          color: Colors.black12,
          child: const Center(child: CircularProgressIndicator()));
    }

    Widget videoChild = widget.isGrid
        ? SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            ),
          )
        : ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 400),
            child: AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            ),
          );

    return VisibilityDetector(
      key: Key('vid_${widget.videoUrl}'),
      onVisibilityChanged: _onVisibilityChanged,
      child: GestureDetector(
        onTap: _togglePlayPause,
        child: Stack(
          alignment: Alignment.center,
          children: [
            videoChild,
            AnimatedOpacity(
              opacity: _showBtn ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: Icon(
                  _controller.value.isPlaying
                      ? Icons.pause
                      : Icons.play_arrow,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// EDIT BOTTOM SHEET
// ============================================================================
class EditYapSheet extends StatefulWidget {
  final String docId;
  final String initialText;
  final String initialImageUrl;
  final String profilePicUrl;
  final String initialMediaType;

  const EditYapSheet(
      {super.key,
      required this.docId,
      required this.initialText,
      required this.initialImageUrl,
      required this.profilePicUrl,
      required this.initialMediaType});

  @override
  State<EditYapSheet> createState() => _EditYapSheetState();
}

class _EditYapSheetState extends State<EditYapSheet> {
  final Color primaryBlue = const Color(0xFF102C54);
  late TextEditingController _textController;
  String _currentImageUrl = "";
  String _currentMediaType = "";
  File? _newImage;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialText);
    _currentImageUrl = widget.initialImageUrl;
    _currentMediaType = widget.initialMediaType;
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _openHackerGallery() async {
    final List<AssetEntity>? newAssets = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => CustomHackerGalleryPage(
                primaryColor: primaryBlue, maxCount: 1)));
    if (newAssets != null && newAssets.isNotEmpty) {
      final File? file = await newAssets.first.file;
      if (file != null) {
        setState(() {
          _newImage = file;
          _currentImageUrl = "";
          _currentMediaType =
              newAssets.first.type == AssetType.video ? "video" : "image";
        });
      }
    }
  }

  Future<void> _updateYap() async {
    if (_textController.text.trim().isEmpty &&
        _currentImageUrl.isEmpty &&
        _newImage == null) {
      return;
    }
    setState(() => _isLoading = true);
    String finalImageUrl = _currentImageUrl;
    String finalMediaType = _currentMediaType;
    try {
      if (_newImage != null) {
        final bytes = await _newImage!.readAsBytes();
        finalImageUrl = "data:image/jpeg;base64,${base64Encode(bytes)}";
        finalMediaType = "image";
      }
      await FirebaseFirestore.instance
          .collection('yaps')
          .doc(widget.docId)
          .update({
        'text': _textController.text.trim(),
        'image_url': finalImageUrl,
        'media_type': finalMediaType
      });
      if (!mounted) return;
      Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                  border:
                      Border(bottom: BorderSide(color: Colors.grey[200]!))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Batal",
                          style: GoogleFonts.inter(
                              color: Colors.grey[600],
                              fontWeight: FontWeight.bold))),
                  Text("Edit Post",
                      style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Colors.black)),
                  ElevatedButton(
                      onPressed: _isLoading ? null : _updateYap,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16)),
                      child: _isLoading
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white))
                          : Text("Simpan",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold, fontSize: 13))),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.grey[200],
                            backgroundImage: widget.profilePicUrl.isEmpty
                                ? const AssetImage(
                                        'assets/images/app_icon.png')
                                    as ImageProvider
                                : (widget.profilePicUrl.startsWith('data:image')
                                    ? MemoryImage(base64Decode(widget
                                        .profilePicUrl
                                        .split(',')
                                        .last
                                        .replaceAll(RegExp(r'\s+'), '')))
                                    : NetworkImage(widget.profilePicUrl)
                                        as ImageProvider)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: TextField(
                                controller: _textController,
                                maxLines: null,
                                style: GoogleFonts.inter(
                                    fontSize: 16, color: Colors.black87),
                                decoration: InputDecoration(
                                    hintText: "Mau ngedit apa nih?",
                                    hintStyle: GoogleFonts.inter(
                                        color: Colors.grey[500]),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.zero))),
                      ],
                    ),
                    if (_currentImageUrl.isNotEmpty || _newImage != null) ...[
                      const SizedBox(height: 20),
                      Stack(
                        children: [
                          ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: _newImage != null
                                  ? Image.file(_newImage!,
                                      width: double.infinity,
                                      fit: BoxFit.cover)
                                  : (_currentMediaType == 'video'
                                      ? FeedVideoWidget(
                                          key: ValueKey(_currentImageUrl),
                                          videoUrl: _currentImageUrl)
                                      : (_currentImageUrl
                                              .startsWith('data:image')
                                          ? Image.memory(
                                              base64Decode(_currentImageUrl
                                                  .split(',')
                                                  .last
                                                  .replaceAll(
                                                      RegExp(r'\s+'), '')),
                                              width: double.infinity,
                                              fit: BoxFit.cover)
                                          : Image.network(_currentImageUrl,
                                              width: double.infinity,
                                              fit: BoxFit.cover)))),
                          Positioned(
                              top: 10,
                              right: 10,
                              child: GestureDetector(
                                  onTap: () => setState(() {
                                        _newImage = null;
                                        _currentImageUrl = "";
                                        _currentMediaType = "";
                                      }),
                                  child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                          color: Colors.black
                                              .withValues(alpha: 0.5),
                                          shape: BoxShape.circle),
                                      child: const Icon(Icons.close,
                                          color: Colors.white, size: 18)))),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    border:
                        Border(top: BorderSide(color: Colors.grey[200]!))),
                child: Row(children: [
                  GestureDetector(
                      onTap: _isLoading ? null : _openHackerGallery,
                      child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: primaryBlue.withValues(alpha: 0.1),
                              shape: BoxShape.circle),
                          child: Icon(Icons.image_outlined,
                              color: primaryBlue, size: 24)))
                ]))
          ],
        ),
      ),
    );
  }
}