import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _user = await ApiService.login(email, password);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('userId', _user!.id);
      await prefs.setString('username', _user!.username);
      await prefs.setString('email', _user!.email);
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> register(
      String username, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _user = await ApiService.register(username, email, password);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('userId', _user!.id);
      await prefs.setString('username', _user!.username);
      await prefs.setString('email', _user!.email);
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }

  Future<void> autoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt('userId');
    if (id != null) {
      _user = UserModel(
        id: id,
        username: prefs.getString('username') ?? '',
        email: prefs.getString('email') ?? '',
      );
      notifyListeners();
    }
  }
}