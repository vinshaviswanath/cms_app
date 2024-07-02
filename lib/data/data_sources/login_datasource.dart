import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/data_sources/network_access.dart';
import 'package:cms/data/models/login_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/request/login_request.dart';

abstract class Logindatasource {
  Future<LoginDtos?> login(LoginRequest loginRequest);
}

class Logindatasourceimpl with NetworkAccessMixin implements Logindatasource {
  final http.Client client;
  Logindatasourceimpl({required this.client});
  Future<LoginDtos?> login(LoginRequest loginRequest) async {
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {'Content-Type': 'application/json'};

    final body = jsonEncode(loginRequest.toJson());
    try {
      final response = await client.post(url, headers: headers, body: body);
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        //
        final jsonResponse = json.decode(response.body);

        LoginDtos loginDtos = LoginDtos.fromJson(jsonResponse['d']);
        if (loginDtos.data != null &&
            loginDtos.data!.isNotEmpty &&
            loginDtos.data![0].isNotEmpty &&
            loginDtos.data![0][0].token != null) {
          String acces_token = loginDtos.data![0][0].token!;
          int userId = loginDtos.id ?? 0;
          String tokenExpiry = loginDtos.data![0][0].tokenExpiry!;

          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('access_token', acces_token);
          await prefs.setInt('userId', userId);
          await prefs.setString('tokenExpiry', tokenExpiry);

          print(jsonResponse);
          return loginDtos;
        }
      }
    } catch (e) {
      print("error during http request:$e");
    }
    return null;
  }
}
