import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/leave_balance_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class LeaveBalanceDatasource {
  Future<LeaveBalanceDtos?> fetchLeaveBalances();
}

class LeaveBalanceDatasourceImpl implements LeaveBalanceDatasource {
  final http.Client client;
  LeaveBalanceDatasourceImpl({required this.client});

  Future<LeaveBalanceDtos?> fetchLeaveBalances() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "LeaveBalance"},
        {"Key": "UserID", "Value": userId}
      ]
    });
    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //  print("leave bal..............${jsonResponse}");
        final LeaveBalanceDtos leaveBalanceDtos =
            LeaveBalanceDtos.fromJson(jsonResponse['d']);
        return leaveBalanceDtos;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
