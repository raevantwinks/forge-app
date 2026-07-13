import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  bool _isEnglish = false;
  bool get isEnglish => _isEnglish;

  LanguageProvider() {
    _loadFromPrefs(); // Langsung baca memori pas aplikasi nyala
  }

  // Fungsi ambil data dari memori HP
  _loadFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _isEnglish = prefs.getBool('isEnglish') ?? false;
    notifyListeners();
  }

  // Fungsi simpan data ke memori HP
  void setLanguage(bool isEng) async {
    _isEnglish = isEng;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('isEnglish', isEng); // Disimpan permanen!
  }

  // Kamus Teks
  String get homeTitle => _isEnglish ? "Home" : "Beranda";
  String get exerciseTitle => _isEnglish ? "Exercise" : "Latihan";
  String get progressTitle => _isEnglish ? "Progress" : "Progres";
  String get yappingTitle => _isEnglish ? "Yapping" : "Yapping";
  String get profileTitle => _isEnglish ? "Profile" : "Profil";
}