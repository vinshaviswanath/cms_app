import 'package:cms/data/models/reset_password_model.dart';
import 'package:cms/domain/repositories/reset_password_repository.dart';
import 'package:flutter/material.dart';

class ResetPasswordProvider with ChangeNotifier {
  final ResetPasswordRepository repository;
  ResetPasswordProvider({required this.repository});

  ResetPasswordDtos? _resetPassword;
  ResetPasswordDtos? get resetpassword => _resetPassword;

  String? _serverMsg;
  String? get serverMessage => _serverMsg;

  Future<bool?> resetPassword(String Username) async {
    try {
      final response = await repository.resetpassword(Username);

      if (response != null) {
        _serverMsg = response.message;
        _resetPassword = response;

        notifyListeners();
        return response.status == 1;
      } else {
        print("resetpassword error: response is null");
        _serverMsg = "Failed to reset password: no response from server.";
        notifyListeners();
        return false;
      }
    } catch (e) {
      print("resetpassword error");
      throw (e);
    }
  }
}
