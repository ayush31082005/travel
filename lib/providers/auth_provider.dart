import 'package:flutter/material.dart';

import '../core/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();

  bool isLoading = false;
  bool isLoggedIn = false;

  Future<bool> login(String email, String password) async {
    isLoading = true;
    notifyListeners();
    final result = await _service.login(email: email, password: password);
    isLoggedIn = result;
    isLoading = false;
    notifyListeners();
    return result;
  }

  Future<bool> register(String name, String email, String password) async {
    isLoading = true;
    notifyListeners();
    final result = await _service.register(
      name: name,
      email: email,
      password: password,
    );
    isLoggedIn = result;
    isLoading = false;
    notifyListeners();
    return result;
  }

  void logout() {
    isLoggedIn = false;
    notifyListeners();
  }
}
