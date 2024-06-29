import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/fetch_lead_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class FetchLeadDatasource {
  Future<List<FetchLeadDtos>> fetchLeads(int page, int pageSize);
}

class FetchLeadDatasourceimpl implements FetchLeadDatasource {
  final http.Client client;
  FetchLeadDatasourceimpl({required this.client});
  Future<List<FetchLeadDtos>> fetchLeads(int page, int pageSize) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    print('Retrieved token: $token');
    print('Retrieved userId: $userId');
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      'request': [
        {'Key': 'type', 'Value': 'CMSAppAPI'},
        {'Key': 'Method', 'Value': 'FetchLeads'},
        {'Key': 'UserID', 'Value': userId},
        {'Key': 'Page', 'Value': page.toString()},
        {'Key': 'PageSize', 'Value': pageSize.toString()},
      ],
    });
    final response = await client.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      print('fetchlead api response: $jsonResponse');
      final leadsData = jsonResponse['d']['DATA'][0] as List;
      return leadsData.map((lead) => FetchLeadDtos.fromJson(lead)).toList();
    } else {
      throw Exception('Failed to load leads');
    }
  }
}
