import 'dart:convert';

import 'package:cms/domain/request/attendance_approval_request.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';
import '../models/attendence_approval_model.dart';

abstract class AttendanceApprovalDatasource {
  Future<AttendanceApprovalDtos?> attendanceApproval(
      AttendanceApprovalRequest approvalRequest);
}

class AttendanceApprovalDatasourceImpl implements AttendanceApprovalDatasource {
  final http.Client client;
  AttendanceApprovalDatasourceImpl({required this.client});

  @override
  Future<AttendanceApprovalDtos?> attendanceApproval(
      AttendanceApprovalRequest approvalRequest) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId') ?? 0;
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode(approvalRequest.toJson(userId));
    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print("jsonbody.........${jsonResponse}");

        AttendanceApprovalDtos approvalDtos =
            AttendanceApprovalDtos.fromJson(jsonResponse['d']);
        return approvalDtos;
      } else {}
    } catch (e) {}
    return null;
  }
}
