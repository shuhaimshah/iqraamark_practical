import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AuthStatus { idle, loading, authenticated, error }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.idle;
  String? _errorMessage;
  String? _lastLoginTime;

  AuthStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String? get lastLoginTime => _lastLoginTime;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  AuthProvider() {
    _loadLastLoginTime();
  }

  Future<void> _loadLastLoginTime() async {
    final prefs = await SharedPreferences.getInstance();
    _lastLoginTime = prefs.getString('last_login_time');
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    // Simulate network delay for realistic auth
    await Future.delayed(const Duration(milliseconds: 1200));

    // Basic credential check (any valid email + non-empty password)
    if (email.isNotEmpty && password.isNotEmpty) {
      _status = AuthStatus.authenticated;
      await _saveLoginTime();
      notifyListeners();
      return true;
    } else {
      _status = AuthStatus.error;
      _errorMessage = 'Invalid credentials. Please try again.';
      notifyListeners();
      return false;
    }
  }

  Future<void> _saveLoginTime() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final formatted =
        '${now.day}/${now.month}/${now.year} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    await prefs.setString('last_login_time', formatted);
    _lastLoginTime = formatted;
  }

  void logout() {
    _status = AuthStatus.idle;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    if (_status == AuthStatus.error) {
      _status = AuthStatus.idle;
    }
    notifyListeners();
  }
}
