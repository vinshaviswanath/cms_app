import 'dart:convert';
import 'dart:io';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/data_sources/network_access.dart';
import 'package:cms/data/data_sources/response.dart';
import 'package:cms/data/models/login_BioPin_model.dart';
import 'package:cms/data/models/login_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/request/login_request.dart';

abstract class Logindatasource {
  Future<LoginDtos?> login(LoginRequest loginRequest);
  Future<LoginBioPinDtos?> loginWithBio();
  Future<LoginBioPinDtos?> loginWithPin();
}

class Logindatasourceimpl with NetworkAccessMixin implements Logindatasource {
  final http.Client client;
  Logindatasourceimpl({required this.client});

  Future<LoginDtos?> login(LoginRequest loginRequest) async {
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    //  final dbHelper = DatabaseHelper();

    try {
      final headers = {'Content-Type': 'application/json'};

      final body = jsonEncode(loginRequest.toJson());

      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //  print("login response.................${jsonResponse}");

        LoginDtos loginDtos = LoginDtos.fromJson(jsonResponse['d']);
        if (loginDtos.data != null &&
            loginDtos.data!.isNotEmpty &&
            loginDtos.data![0].token != null) {
          String acces_token = loginDtos.data![0].token!;
          int userId = loginDtos.id ?? 0;
          String tokenExpiry = loginDtos.data![0].tokenExpiry!;
          String userName = loginDtos.data![0].username ?? "!";
          int showtask = loginDtos.data![0].showTask ?? 0;
          int taskcount = loginDtos.data![0].taskCount ?? 0;
          //  print("showtask in datasource......................... $showtask");
          //  print("taskcount in datasource...................... $taskcount");
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('access_token', acces_token);
          await prefs.setInt('userId', userId);
          await prefs.setString('tokenExpiry', tokenExpiry);
          await prefs.setString('userName', userName);
          await prefs.setInt('showtask', showtask);
          await prefs.setInt('taskcount', taskcount);
          // await dbHelper.insertLoginData(
          //     userId, acces_token, userName, tokenExpiry);

          return loginDtos;
        }
      } else {
        // print("req failed with satuscode :${response.statusCode}");
      }
    } on SocketException catch (_) {
      throw NoInternetException();
    } catch (e) {
      print("Error occurred: $e");
      throw GenericException();
    }
    return null;
  }

  Future<LoginBioPinDtos?> loginWithBio() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    //   final dbHelper = DatabaseHelper();
    // final loginData = await dbHelper.getLoginData();

    // if (loginData == null) {
    //   print("No saved login data found.");
    //   return null;
    // }
    final access_token = await prefs.getString('access_token');
    final userId = await prefs.getInt('userId');
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    // print("Access Token: $access_token");
    //  print("User ID: $userId");

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $access_token'
    };

    final body = jsonEncode({
      "request": [
        {"Key": "type", "Value": "CMSApp_UserLoginPIN"},
        {"Key": "UserID", "Value": userId},
        {
          "Key": "Mode",
          "Value": "PIN" //  "BIO"
        }
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        LoginBioPinDtos loginBioPinDtos =
            LoginBioPinDtos.fromJson(jsonResponse['d']);
        if (loginBioPinDtos.data != null &&
            loginBioPinDtos.data!.isNotEmpty &&
            loginBioPinDtos.data![0].token != null) {
          String acces_token = loginBioPinDtos.data![0].token!;
          int userId = loginBioPinDtos.id ?? 0;
          String tokenExpiry = loginBioPinDtos.data![0].tokenExpiry!;

          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('access_token', acces_token);
          await prefs.setInt('userId', userId);
          await prefs.setString('tokenExpiry', tokenExpiry);

          return loginBioPinDtos;
        } else {
          print("Request failed with status: ${response.statusCode}");
          return null;
        }
      } else {}
    } catch (e) {
      print("Error during http req");
      return null;
    }
  }

  Future<LoginBioPinDtos?> loginWithPin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final access_token = await prefs.getString('access_token');
    final userId = await prefs.getInt('userId');
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $access_token'
    };

    final body = jsonEncode({
      "request": [
        {"Key": "type", "Value": "CMSApp_UserLoginPIN"},
        {"Key": "UserID", "Value": userId},
        {
          "Key": "Mode",
          "Value": "BIO" //  "BIO"
        }
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        LoginBioPinDtos loginBioPinDtos =
            LoginBioPinDtos.fromJson(jsonResponse['d']);
        if (loginBioPinDtos.data != null &&
            loginBioPinDtos.data!.isNotEmpty &&
            loginBioPinDtos.data![0].token != null) {
          String acces_token = loginBioPinDtos.data![0].token!;
          int userId = loginBioPinDtos.id ?? 0;
          String tokenExpiry = loginBioPinDtos.data![0].tokenExpiry!;

          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('access_token', acces_token);
          await prefs.setInt('userId', userId);
          await prefs.setString('tokenExpiry', tokenExpiry);

          return loginBioPinDtos;
        } else {
          print("Request failed with status: ${response.statusCode}");
          return null;
        }
      } else {}
    } catch (e) {
      print("Error during http req");
      return null;
    }
  }
}
