import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';
import '../models/fetch_pendingonsite_model.dart';

abstract class FetchPendingOnsiteDatasource {
  Future<FetchPendingOnsiteDtos?> fetchOnsiteRequests(int page, int pageSize);
}

class FetchPendingOnsiteDatasourceImpl implements FetchPendingOnsiteDatasource {
  final http.Client client;
  FetchPendingOnsiteDatasourceImpl({required this.client});

  Future<FetchPendingOnsiteDtos?> fetchOnsiteRequests(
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
    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //  print("pendingonsites..........${jsonResponse}");

        final FetchPendingOnsiteDtos fetchPendingOnsiteDtos =
            FetchPendingOnsiteDtos.fromJson(jsonResponse['d']);
        return fetchPendingOnsiteDtos;
      }
    } catch (e) {
      return null;
    }
    return null;
  }
}
