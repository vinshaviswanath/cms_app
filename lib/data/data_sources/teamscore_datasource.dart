import 'dart:convert';

import 'package:cms/data/models/teamScore_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';

abstract class TeamScoreDatasource {
  Future<TeamScoreDtos?> teamscore();
}

class TeamScoreDatasourceImpl implements TeamScoreDatasource {
  final http.Client client;
  TeamScoreDatasourceImpl({required this.client});

  @override
  Future<TeamScoreDtos?> teamscore() async {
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
        {"Key": "Method", "Value": "teamscore"},
        {"Key": "UserID", "Value": userId}
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //  print("teamscore................${jsonResponse}");
        // print("teamcore body${body}");
        final TeamScoreDtos teamscoreDtos =
            TeamScoreDtos.fromJson(jsonResponse['d']);

        return teamscoreDtos;
      } else {}
    } catch (e) {}
    return null;
  }
}
