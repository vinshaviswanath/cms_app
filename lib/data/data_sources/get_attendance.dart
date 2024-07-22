import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/get_attendance.dart';

class ApiService {
  static const String url =
      'http://manvish.mnets.in/API/CommanAPIRequest.aspx/ReceiveRequest';

  Future<GetAttendanceResponse> fetchAttendance(
      String fromDate, String toDate) async {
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
          {"Key": "Method", "Value": "GetAttendance"},
          {"Key": "UserID", "Value": userId},
          {"Key": "FromDate", "Value": fromDate},
          {"Key": "ToDate", "Value": toDate}
        ]
      }),
    );

    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      try {
        final json = jsonDecode(response.body);
        if (json['d'] != null) {
          return GetAttendanceResponse.fromJson(json);
        } else {
          throw Exception('Response format is invalid');
        }
      } catch (e) {
        throw Exception('Error parsing response: $e');
      }
    } else {
      throw Exception('Failed to load attendance data: ${response.statusCode}');
    }
  }
}
