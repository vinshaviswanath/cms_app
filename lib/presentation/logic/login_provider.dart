import 'package:cms/domain/repositories/login_repository.dart';
import 'package:cms/domain/request/login_request.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginProvider extends ChangeNotifier {
  final LoginRepository repository;
  String? _serverMsg;
  String? get serverMessage => _serverMsg;
  String? _username;
  String? get username => _username;

  LoginProvider({required this.repository});

  Future<bool?> login(LoginRequest loginRequest) async {
    try {
      final response = await repository.login(loginRequest);
      _serverMsg = response!.message;
      notifyListeners();
      return response.status == 1;
    } catch (e) {
      print("error login user");
    }
    return null;
  }

  Future<bool?> loginWithPin() async {
    try {
      final response = await repository.loginWithPin();
      _serverMsg = response!.message;
      notifyListeners();
      return response.status == 1;
    } catch (e) {
      print("error login user");
    }
    return null;
  }

  Future<bool?> loginWithBio() async {
    try {
      final response = await repository.loginWithBio();
      _serverMsg = response!.message;
      notifyListeners();
      return response.status == 1;
    } catch (e) {
      print("error login user");
    }
    return null;
  }

  Future<void> saveUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _username = prefs.getString('userName') ?? "!";
    notifyListeners();
  }
}
