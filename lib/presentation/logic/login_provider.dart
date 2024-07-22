import 'package:cms/domain/repositories/login_repository.dart';
import 'package:cms/domain/request/login_request.dart';
import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier {
  final LoginRepository repository;
  String? _serverMsg;
  String? get serverMessage => _serverMsg;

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
}
