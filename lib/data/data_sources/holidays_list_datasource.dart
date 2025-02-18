import 'dart:async';
import 'dart:convert';

import 'package:cms/data/models/holidays_list_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';

abstract class HolidaysListDatasource {
  Future<HolidaysDtos?> fetchHolidays();
}

class HolidaysListDatasourceImpl implements HolidaysListDatasource {
  final http.Client client;
  HolidaysListDatasourceImpl({required this.client});

  Future<HolidaysDtos?> fetchHolidays() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');
    final currentYear = DateTime.now().year;
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "ListOfHolidays"},
        {"Key": "UserID", "Value": userId},
        {"Key": "Year", "Value": "$currentYear"},
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        final HolidaysDtos holidaysDtos =
            HolidaysDtos.fromJson(jsonResponse['d']);
        return holidaysDtos;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
