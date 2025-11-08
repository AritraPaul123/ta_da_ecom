import 'package:flutter/material.dart';

import '../controllers/auth_controller.dart';
import '../core/errors/exceptions.dart';

class AuthProvider extends ChangeNotifier {
  final AuthController authController;

  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _error;

  AuthProvider(this.authController) {
    _isLoggedIn = authController.isLoggedIn();
  }

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get error => _error;

  String? get userName => authController.getUserName();
  String? get userEmail => authController.getUserEmail();

  Future<void> login(String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await authController.login(username, password);
      _isLoggedIn = true;
    } on AuthException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'An unexpected error occurred';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(String name, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await authController.register(name, email, password);
      _isLoggedIn = true;
    } on AuthException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'An unexpected error occurred';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await authController.logout();
    _isLoggedIn = false;
    notifyListeners();
  }
}
