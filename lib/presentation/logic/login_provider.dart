import 'package:cms/data/data_sources/response.dart';
import 'package:cms/domain/repositories/login_repository.dart';
import 'package:cms/domain/request/login_request.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginProvider extends ChangeNotifier {
  String? token;
  final LoginRepository repository;
  String? _serverMsg;
  String? get serverMessage => _serverMsg;
  String? _username;
  String? get username => _username;

  int? _showtask;
  int? get showtask => _showtask;
  int? _taskcount;
  int? get taskcount => _taskcount;

  LoginProvider({required this.repository});

  Future<bool?> login(LoginRequest loginRequest) async {
    try {
      final response = await repository.login(loginRequest);

      if (response == null) {
        _serverMsg = "No response from the server.";

        notifyListeners();
        return null;
      }

      _serverMsg = response.message;
      notifyListeners();

      return response.status == 1;
    } on NoInternetException catch (e) {
      _serverMsg = e.message;
      notifyListeners();
      print("error login user");
      throw (e);
    } catch (e) {
      _serverMsg = "An unexpected error occurred.";
      notifyListeners();
      print("Unexpected error: $e");
      return null;
    }
  }

  Future<bool?> loginWithPin() async {
    try {
      final response = await repository.loginWithPin();
      _serverMsg = response!.message;
      notifyListeners();
      return response.status == 1;
    } catch (e) {
      print("error login user");
    }
    return null;
  }

  Future<bool?> loginWithBio() async {
    try {
      final response = await repository.loginWithBio();
      print("Response: $response");

      if (response != null) {
        _serverMsg = response.message;
        notifyListeners();
        return response.status == 1;
      } else {
        print("No response from server");
        return false;
      }
    } catch (e) {
      print("error login user");
      throw (e);
    }
  }

  Future<void> saveUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _username = prefs.getString('userName') ?? "";
    notifyListeners();
  }

  Future<void> saveshowtask() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _showtask = prefs.getInt('showtask') ?? 0;

    notifyListeners();
  }

  Future<void> saveTaskcount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _taskcount = prefs.getInt('taskcount') ?? 0;
    notifyListeners();
  }
}
