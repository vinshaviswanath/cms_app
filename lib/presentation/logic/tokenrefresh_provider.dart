import 'package:cms/data/models/refresh_token.dart';
import 'package:cms/domain/repositories/token_refresh_repository.dart';
import 'package:flutter/material.dart';

class TokenRefreshProvider extends ChangeNotifier {
  final TokenRefreshRepository repository;
  TokenRefreshProvider({required this.repository});
  Future<TokenRefreshDtos?> refreshToken() async {
    try {
      final response = await repository.refreshToken();
      notifyListeners();
      return response;
    } catch (e) {
      print("error refresh toekn");
      throw (e);
    }
  }
}
