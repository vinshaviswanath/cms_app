import 'dart:async';
import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/applied_leaves_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class AppliedLeavesDatasource {
  Future<AppliedLeavesDtos?> appliedleaves();
}

class AppliedLeavesDatasourceImpl implements AppliedLeavesDatasource {
  final http.Client client;
  AppliedLeavesDatasourceImpl({required this.client});

  Future<AppliedLeavesDtos?> appliedleaves() async {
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
        {"Key": "Method", "Value": "LeaveList"}, //LeaveList //AttendanceList
        {"Key": "UserID", "Value": userId},
        // {"Key": "FromDate", "Value": fromDate},
        // {"Key": "ToDate", "Value": toDate}
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //  print("applyleave................${jsonResponse}");
        //  print("applyleave body${body}");
        final AppliedLeavesDtos appliedLeavesDtos =
            AppliedLeavesDtos.fromJson(jsonResponse['d']);

        return appliedLeavesDtos;
      } else {}
    } catch (e) {}
    return null;
  }
}
