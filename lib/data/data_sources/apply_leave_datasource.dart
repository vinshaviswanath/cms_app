import 'dart:convert';

import 'package:cms/data/models/apply_leaves_model.dart';
import 'package:cms/domain/request/apply_leave_request.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';

abstract class ApplyLeaveDatasource {
  Future<ApplyLeaveDtos?> leaveapply(ApplyLeaveRequest applyLeaveRequest);
}

class ApplyLeaveDatasourceImpl implements ApplyLeaveDatasource {
  final http.Client client;
  ApplyLeaveDatasourceImpl({required this.client});

  Future<ApplyLeaveDtos?> leaveapply(
      ApplyLeaveRequest applyLeaveRequest) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId') ?? 0;

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final body = jsonEncode(applyLeaveRequest.toJson(userId));
    print("applied leave ...................req${body}");

    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print("apply leave.....................res${jsonResponse}");
        ApplyLeaveDtos applyLeaveDtos =
            ApplyLeaveDtos.fromJson(jsonResponse['d']);
        return applyLeaveDtos;
      } else {}
    } catch (e) {}
    return null;
  }
}
