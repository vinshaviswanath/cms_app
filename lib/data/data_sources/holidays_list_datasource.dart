import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String url =
      'http://manvish.mnets.in/API/CommanAPIRequest.aspx/ReceiveRequest';

  Future<List<Holiday>> fetchHolidays() async {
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
          {"Key": "Method", "Value": "ListOfHolidays"},
          {"Key": "UserID", "Value": userId},
          {"Key": "Year", "Value": "2024"}
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['d']['DATA'][0] as List;
      return data.map((json) => Holiday.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load holidays');
    }
  }
}

class Holiday {
  final int id;
  final String date;
  final String reason;

  Holiday({required this.id, required this.date, required this.reason});

  factory Holiday.fromJson(Map<String, dynamic> json) {
    return Holiday(
      id: json['ID'],
      date: json['Date'],
      reason: json['Reason'],
    );
  }
}
