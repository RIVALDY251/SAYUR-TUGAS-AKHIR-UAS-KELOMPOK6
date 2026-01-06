import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _name;
  String? _email;
  int? _id;

  bool get isLoggedIn => _isLoggedIn;
  String? get name => _name;
  String? get email => _email;
  int? get id => _id;

  Future<bool> login({required String email, required String password}) async {
    final resp = await ApiService.login(email, password);
    if (resp['status'] == 'ok') {
      final user = resp['user'];
      _isLoggedIn = true;
      _email = user['email'];
      _name = user['name'];
      _id = (user['id'] is int) ? user['id'] : int.tryParse(user['id'].toString());
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user', jsonEncode(user));
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register({required String name, required String email, required String password}) async {
    final resp = await ApiService.register(name, email, password);
    if (resp['status'] == 'ok') {
      _isLoggedIn = true;
      _email = email;
      _name = name;
      final user = resp['user'] ?? {'id': 0, 'name': name, 'email': email};
      _id = (user['id'] is int) ? user['id'] : int.tryParse(user['id'].toString());
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user', jsonEncode(user));
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    _name = null;
    _email = null;
    notifyListeners();
  }
}


