import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MpinAuthSetProvider extends ChangeNotifier {
  String? _userName;
  String? get userName => _userName;
  String? _company;
  String? get company => _company;
  String? _email;
  String? get email => _email;
  String? _mobile;
  String? get mobile => _mobile;
  bool _isMpinSet = false;
  bool get isMpinSet => _isMpinSet;
  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  bool _showUsernamePassword = false;
  bool get showUsernamePassword => _showUsernamePassword;

  final LocalAuthentication _localAuthentication = LocalAuthentication();

  Future<void> checkAuthStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _isAuthenticated = prefs.getBool('isAuthenticated') ?? false;
    notifyListeners();
  }

  Future<void> saveUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString("userName") ?? "";
    notifyListeners();
  }

  Future<void> checkMpinStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _isMpinSet = prefs.getString('pin') != null;
    notifyListeners();
  }

  Future<void> viewUsernameandPassword() async {
    _showUsernamePassword = true;
    notifyListeners();
  }

  Future<void> removeUsernameandPassword() async {
    _showUsernamePassword = false;
    notifyListeners();
  }

  Future<bool> authenticate() async {
    try {
      bool authenticate = await _localAuthentication.authenticate(
        options: const AuthenticationOptions(
          biometricOnly: true,
          useErrorDialogs: true,
          stickyAuth: true,
        ),
        localizedReason: 'Verify it\'s you',
      );

      if (authenticate) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isAuthenticated', true);
        _isAuthenticated = true;
      } else {
        _isAuthenticated = false;
      }
      notifyListeners();
      return authenticate;
    } on PlatformException catch (e) {
      print('Error: ${e.message}');
      _isAuthenticated = false;
      notifyListeners();
      return false;
    }
  }
}
