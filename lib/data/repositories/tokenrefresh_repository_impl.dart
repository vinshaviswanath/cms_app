import 'package:cms/data/data_sources/token_refresh_datasource.dart';
import 'package:cms/data/models/refresh_token.dart';
import 'package:cms/domain/repositories/token_refresh_repository.dart';

class TokenRefreshRepositoryImpl implements TokenRefreshRepository {
  TokenRefreshDatasource tokenRefreshDatasource;
  TokenRefreshRepositoryImpl(this.tokenRefreshDatasource);
  @override
  Future<TokenRefreshDtos?> refreshToken() async {
    try {
      return await tokenRefreshDatasource.refreshToken();
    } catch (e) {
      print("eror token refresh..............:$e");
      throw (e);
    }
  }

  @override
  bool isTokenExpired(String? tokenExpiry) {
    return tokenRefreshDatasource.isTokenExpired(tokenExpiry);
  }
}
