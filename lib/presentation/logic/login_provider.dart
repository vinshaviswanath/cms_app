import 'package:cms/data/models/login_model.dart';
import 'package:cms/domain/repositories/login_repository.dart';
import 'package:cms/domain/request/login_request.dart';
import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier {
  final LoginRepository repository;

  LoginProvider({required this.repository});

  Future<LoginDtos?> login(LoginRequest loginRequest) async {
    try {
      final response = await repository.login(loginRequest);
      notifyListeners();
      return response;
    } catch (e) {
      print("error login user");
      throw (e);
    }
  }
}
