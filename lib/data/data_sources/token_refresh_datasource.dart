import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/refresh_token.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class TokenRefreshDatasource {
  Future<TokenRefreshDtos?> refreshToken();
  bool isTokenExpired(String? tokenExpiry);
}

class TokenRefreshDatasourceImpl extends TokenRefreshDatasource {
  final http.Client client;
  TokenRefreshDatasourceImpl({required this.client});
  Future<TokenRefreshDtos?> refreshToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final Userid = prefs.getInt('userId') ?? 0;
    final token1 = prefs.getString('access_token');
    final tokenExpiry = prefs.getString('tokenExpiry');
    //   print("Current token: $token1");
    // print("Token expiry: $tokenExpiry");

    if (token1 != null && !isTokenExpired(tokenExpiry)) {
      //  print("Token exists and not expired. No need to refresh.");
      return null;
    }

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token1',
    };

    final body = jsonEncode({
      'request': [
        {'Key': 'type', 'Value': 'CMSAppAPI'},
        {'Key': 'Method', 'Value': 'RefreshToken'},
        {'Key': 'UserID', 'Value': Userid}
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);
      // print("Response status: ${response.statusCode}");
      // print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //  print("Response body:$jsonResponse");
        if (jsonResponse.containsKey('d')) {
          TokenRefreshDtos refreshTokenDtos =
              TokenRefreshDtos.fromJson(jsonResponse['d']);

          if (refreshTokenDtos.data != null &&
              refreshTokenDtos.data!.isNotEmpty &&
              refreshTokenDtos.data!.isNotEmpty) {
            String? newToken = refreshTokenDtos.data![0].token;

            String? tokenExpiryDate = refreshTokenDtos.data![0].tokenExpiry;

            if (newToken != null && tokenExpiryDate != null) {
              await prefs.setString('access_token', newToken);
              await prefs.setString('tokenExpiry', tokenExpiryDate);
              //  print("Token date.................: $tokenExpiryDate");
              //   print("Token Refreshed Successfully: $newToken");
              return refreshTokenDtos;
            }
          } else {
            print("Token refresh failed: New token data is missing or empty.");
          }
        } else {
          print("Token refresh failed: Response does not contain 'd'.");
        }
        return null;
      } else {
        print("Request failed with status: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print('Error refreshing token: $e');
      return null;
    }
  }

  bool isTokenExpired(String? tokenExpiry) {
    if (tokenExpiry == null) {
      return true;
    }

    try {
      tokenExpiry = tokenExpiry.replaceAll(RegExp(r'\s+'), ' ');
      print("token ExpiryDate:$tokenExpiry");
      DateTime expiryDate = DateFormat("MMM dd yyyy h:mma").parse(tokenExpiry);
      return expiryDate.isBefore(DateTime.now());
    } catch (e) {
      print("Error parsing token expiry date: $e");
      return true;
    }
  }
}
