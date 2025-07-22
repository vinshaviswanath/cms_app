import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';
import '../models/getattendance_model.dart';

abstract class GetAttendanceDatasource {
  Future<GetAttendanceDtos?> fetchAttendance(String fromDate, String toDate);
}

class GetAttendanceDatasourceImpl implements GetAttendanceDatasource {
  final http.Client client;
  GetAttendanceDatasourceImpl({required this.client});

  Future<GetAttendanceDtos?> fetchAttendance(
      String fromDate, String toDate) async {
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
        {"Key": "Method", "Value": "GetAttendance"},
        {"Key": "UserID", "Value": userId},
        {"Key": "FromDate", "Value": fromDate},
        {"Key": "ToDate", "Value": toDate},
      ]
    });
    // print("get att.......................${body}");
    try {
      final response = await client.post(url, headers: headers, body: body);
      //print("from.........$fromDate");
      //   print("todate......$toDate");
      //print("get att............................$body");
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //  print("atte response.${jsonResponse}");
        final GetAttendanceDtos getAttendanceDtos =
            GetAttendanceDtos.fromJson(jsonResponse['d']);
        //   print(".......<<<<<<<<<<<<<<<<<<${getAttendanceDtos}");
        return getAttendanceDtos;
      } else {
        return null;
      }
    } catch (e) {
      throw Exception('Error parsing response: $e');
    }
  }
}
