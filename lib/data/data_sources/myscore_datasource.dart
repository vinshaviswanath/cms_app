import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';
import '../models/myScore_model.dart';

abstract class MyScoreDatasource {
  Future<MyscorDtos?> myscore();
}

class MyScoreDatasourceImpl implements MyScoreDatasource {
  final http.Client client;
  MyScoreDatasourceImpl({required this.client});

  @override
  Future<MyscorDtos?> myscore() async {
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
        {"Key": "Method", "Value": "myscore"},
        {"Key": "UserID", "Value": userId}
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //  print("myscore................${jsonResponse}");
        //   print("my score body${body}");
        final MyscorDtos myscoreDtos = MyscorDtos.fromJson(jsonResponse['d']);

        return myscoreDtos;
      } else {}
    } catch (e) {}
    return null;
  }
}
