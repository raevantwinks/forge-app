import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:gym_ray/firebase_options.dart';

// Import file internal kamu
import 'package:gym_ray/language_provider.dart';
import 'package:gym_ray/welcome_page.dart';
import 'package:gym_ray/main_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Forge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
      ),
      // =========================================================
      // 🔥 PENGUNCI LAYAR VERSI "GEMBOK BAJA" 🔥
      // =========================================================
      builder: (context, child) {
        return Scaffold(
          backgroundColor: Colors.grey[900], // Background kiri-kanan jadi gelap elegan
          body: Center(
            child: Container(
              width: 450, // KUNCI MATI DI LEBAR 450 PIXEL
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 20,
                  )
                ]
              ),
              child: child,
            ),
          ),
        );
      },
      // =========================================================
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          if (snapshot.hasData) {
            return const MainNavigationContainer(); 
          }
          return const WelcomePage();
        },
      ),
    );
  }
}