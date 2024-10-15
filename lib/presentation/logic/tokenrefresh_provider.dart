import 'package:cms/domain/repositories/token_refresh_repository.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenRefreshProvider extends ChangeNotifier {
  final TokenRefreshRepository repository;
  TokenRefreshProvider({required this.repository});
  String? _serverMsg;
  String? get servermsg => _serverMsg;

  Future<bool?> refreshToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final tokenExpiry = prefs.getString('tokenExpiry');

    if (token != null && tokenExpiry != null && !isTokenExpired(tokenExpiry)) {
      print("token is not expired");
      return true;
    } else {
      print("token is expired");

      try {
        final response = await repository.refreshToken();
        if (response != null) {
          _serverMsg = response.message;

          notifyListeners();
          return response.status == 1;
        } else {
          print("token refresh failed response is null");
          return false;
        }
      } catch (e) {
        print("error refresh toekn");
        return false;
      }
    }
  }

  bool isTokenExpired(String? tokenExpiry) {
    return repository.isTokenExpired(tokenExpiry);
  }
}
