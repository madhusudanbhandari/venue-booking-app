// lib/providers/auth_provider.dart
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService authService;
  User? user;

  AuthProvider(this.authService);

  Future<bool> register(
    String name,
    String email,
    String password,
    UserRole role,
  ) async {
    final u = await authService.register(name, email, password, role);
    if (u == null) return false;
    user = u;
    notifyListeners();
    return true;
  }

  bool login(String email, String password) {
    final u = authService.login(email, password);
    if (u == null) return false;
    user = u;
    notifyListeners();
    return true;
  }

  void logout() {
    user = null;
    notifyListeners();
  }

  bool get isLoggedIn => user != null;
}
