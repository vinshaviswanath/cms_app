import 'package:cms/data/models/refresh_token.dart';

abstract class TokenRefreshRepository {
  Future<TokenRefreshDtos?> refreshToken();
  bool isTokenExpired(String? tokenExpiry);
}
