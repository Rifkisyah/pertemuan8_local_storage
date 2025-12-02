import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UsernameProvider extends ChangeNotifier{
  String _username = 'user001';

  String get username => _username;

  void saveUsername(String newUsername) async {
    final prefs = await SharedPreferences.getInstance();
    _username = newUsername.isEmpty ? 'user001' : newUsername;
    await prefs.setString('username', _username);

    notifyListeners();
  }

  void resetUsername() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    _username = 'user001';
    notifyListeners();
  }

  Future<void> loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    _username = prefs.getString('username') ?? 'user001';
    notifyListeners();
  }
}