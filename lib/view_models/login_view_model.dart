import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  bool _isRegistering = false;
  bool _isLoading = false;
  String _errorMessage = '';

  bool get isRegistering => _isRegistering;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  LoginViewModel() {
    _checkRegistration();
  }

  void _checkRegistration() {
    _isRegistering = _authService.needsAdminRegistration;
    notifyListeners();
  }

  void toggleMode() {
    _isRegistering = !_isRegistering;
    _errorMessage = '';
    notifyListeners();
  }
  Future<bool> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      _setErrorMessage('Please enter both username and password');
      return false;
    }

    _setLoading(true);
    final error = await _authService.login(username, password);
    _setLoading(false);

    if (error != null) {
      _setErrorMessage(error);
      return false;
    }
    return true;
  }

  Future<bool> register(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      _setErrorMessage('Please enter both username and password');
      return false;
    }

    _setLoading(true);
    final error = await _authService.register(username, password);
    _setLoading(false);

    if (error != null) {
      _setErrorMessage(error);
      return false;
    }
    return true;
  }

  void _setErrorMessage(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
