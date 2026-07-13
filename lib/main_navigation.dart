import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart'; 

import 'package:gym_ray/language_provider.dart';
import 'package:gym_ray/home_page.dart';
import 'package:gym_ray/exercise_page.dart';
import 'package:gym_ray/progress_page.dart';
import 'package:gym_ray/yapping_page.dart';
import 'package:gym_ray/profile_navigation.dart'; // 🔥 IMPORT HALAMAN PROFIL 🔥

class MainNavigationContainer extends StatefulWidget {
  const MainNavigationContainer({super.key});

  @override
  State<MainNavigationContainer> createState() => _MainNavigationContainerState();
}

class _MainNavigationContainerState extends State<MainNavigationContainer> {
  int _currentIndex = 0; 
  DateTime? currentBackPressTime; 

  final Color primaryBlue = const Color(0xFF102C54);

  final List<Widget> _pages = [
    const HomePage(),
    const ExercisePage(),
    const ProgressPage(), 
    const YappingPage(), 
    const ProfileNavigationPage(), // 🔥 PANGGIL PROFIL DI SINI 🔥
  ];

  Widget _buildCustomIcon(String path, bool isActive) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: isActive ? 28 : 24,
        height: isActive ? 28 : 24,
        child: Image.asset(
          path,
          fit: BoxFit.contain,
          color: isActive ? primaryBlue : Colors.grey[400],
          colorBlendMode: BlendMode.srcIn,
          errorBuilder: (context, error, stackTrace) => Icon(
            Icons.image_rounded, 
            size: isActive ? 28 : 24, 
            color: isActive ? primaryBlue : Colors.grey[400]
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lp = Provider.of<LanguageProvider>(context);

    return PopScope(
      canPop: false, 
      onPopInvoked: (bool didPop) {
        if (didPop) return; 

        DateTime now = DateTime.now();
        if (currentBackPressTime == null || now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
          
          currentBackPressTime = now; 
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              elevation: 0,
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.transparent,
              content: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: primaryBlue, 
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))
                  ]
                ),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/app_icon.png', 
                      width: 28, height: 28,
                      errorBuilder: (c,e,s) => const Icon(Icons.exit_to_app, color: Colors.white)
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        lp.isEnglish ? "Press back again to exit" : "Geser sekali lagi untuk keluar",
                        style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                        maxLines: 1, 
                        overflow: TextOverflow.ellipsis, 
                      ),
                    ),
                  ],
                ),
              ),
              duration: const Duration(seconds: 2), 
            ),
          );
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white, 
        
        body: IndexedStack(
          index: _currentIndex,
          children: _pages,
        ), 
        
        bottomNavigationBar: Theme(
          data: ThemeData(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey[200]!, width: 0.5),
              ),
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white, 
              elevation: 0, 
              selectedItemColor: primaryBlue,
              unselectedItemColor: Colors.grey[400],
              selectedLabelStyle: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 11), 
              unselectedLabelStyle: GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 11),
              items: [
                BottomNavigationBarItem(
                  icon: _buildCustomIcon('assets/images/nav_home.png', false),
                  activeIcon: _buildCustomIcon('assets/images/nav_home.png', true),
                  label: lp.homeTitle, 
                ),
                BottomNavigationBarItem(
                  icon: _buildCustomIcon('assets/images/nav_exercise.png', false),
                  activeIcon: _buildCustomIcon('assets/images/nav_exercise.png', true),
                  label: lp.exerciseTitle, 
                ),
                BottomNavigationBarItem(
                  icon: _buildCustomIcon('assets/images/nav_progress.png', false),
                  activeIcon: _buildCustomIcon('assets/images/nav_progress.png', true),
                  label: lp.progressTitle, 
                ),
                BottomNavigationBarItem(
                  icon: _buildCustomIcon('assets/images/nav_yapping.png', false),
                  activeIcon: _buildCustomIcon('assets/images/nav_yapping.png', true),
                  label: lp.yappingTitle, 
                ),
                BottomNavigationBarItem(
                  icon: _buildCustomIcon('assets/images/nav_profile.png', false),
                  activeIcon: _buildCustomIcon('assets/images/nav_profile.png', true),
                  label: lp.profileTitle, 
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}