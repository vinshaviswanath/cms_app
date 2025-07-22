import 'dart:convert';

import 'package:cms/data/models/reset_password_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';

abstract class ResetPasswordDatasource {
  Future<ResetPasswordDtos?> resetpassword(String Username);
}

class ResetPasswordDatasourceImpl implements ResetPasswordDatasource {
  final http.Client client;
  ResetPasswordDatasourceImpl({required this.client});

  @override
  Future<ResetPasswordDtos?> resetpassword(String Username) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "ResetPassword"},
        {"Key": "Username", "Value": Username}
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        // print("Resetpassword response..............${jsonResponse}");

        ResetPasswordDtos resetPasswordDtos =
            ResetPasswordDtos.fromJson(jsonResponse['d']);
        return resetPasswordDtos;
      } else {
        print('req faild with status ${response.statusCode}');

        return null;
      }
    } catch (e) {
      print("error during http req $e");
    }
    return null;
  }
}
