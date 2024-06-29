import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String url =
      'http://manvish.mnets.in/API/CommanAPIRequest.aspx/ReceiveRequest';

  Future<List<LeaveBalance>> fetchLeaveBalances() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        "request": [
          {"Key": "type", "Value": "CMSAppAPI"},
          {"Key": "Method", "Value": "LeaveBalance"},
          {"Key": "UserID", "Value": userId}
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['d']['DATA'][0] as List;
      return data.map((json) => LeaveBalance.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load leave balances');
    }
  }
}

class LeaveBalance {
  final int id;
  final String leaveType;
  final double leaveBalance;

  LeaveBalance(
      {required this.id, required this.leaveType, required this.leaveBalance});

  factory LeaveBalance.fromJson(Map<String, dynamic> json) {
    return LeaveBalance(
      id: json['ID'],
      leaveType: json['LeaveType'],
      leaveBalance: json['LeaveBalance'],
    );
  }
}
