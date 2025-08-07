import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/attendance_list_model.dart';

abstract class AttendanceListDatsource {
  Future<AttendanceListDtos?> attendancelist();
}

class AttendanceListDatsourceImpl implements AttendanceListDatsource {
  final http.Client client;
  AttendanceListDatsourceImpl({required this.client});

  @override
  Future<AttendanceListDtos?> attendancelist() async {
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
        {"Key": "Method", "Value": "AttendanceList"},
        {"Key": "UserID", "Value": userId},
      ]
    });
    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        // print("list${jsonResponse}");
        //  print("list......${body}");
        final AttendanceListDtos attendanceListDtos =
            AttendanceListDtos.fromJson(jsonResponse['d']);
        return attendanceListDtos;
      } else {}
    } catch (e) {}
    return null;
  }
}
