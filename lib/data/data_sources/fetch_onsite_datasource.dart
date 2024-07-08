import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/fetching_onsite_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class FetchOnsiteDatasource {
  Future<List<FetchOnsiteDtos>> fetchOnsiteRequests(int page, int pageSize);
}

class FetchOnsiteDatasourceImpl implements FetchOnsiteDatasource {
  final http.Client client;
  FetchOnsiteDatasourceImpl({required this.client});
  Future<List<FetchOnsiteDtos>> fetchOnsiteRequests(
      int page, int pageSize) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "FetchPendingOnsites"},
        {"Key": "UserID", "Value": userId},
        {'Key': 'Page', 'Value': page.toString()},
        {'Key': 'PageSize', 'Value': pageSize.toString()},
      ]
    });
    final response = await client.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);

      final onsiteData = jsonResponse['d']['DATA'][0] as List;

      return onsiteData
          .map((onsite) => FetchOnsiteDtos.fromJson(onsite))
          .toList();
    } else {
      throw Exception('Failed to load onsite requests');
    }
  }
}
