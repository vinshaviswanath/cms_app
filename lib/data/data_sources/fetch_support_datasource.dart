import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/fetch_support_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class FetchSupportDatasource {
  Future<FetchSupportDtos?> fetchSupports(
    int page,
    int pageSize,
  );
}

class FetchSupportDatasourceimpl implements FetchSupportDatasource {
  final http.Client client;
  FetchSupportDatasourceimpl({required this.client});

  Future<FetchSupportDtos?> fetchSupports(int page, int pageSize,
      {String filter = ''}) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequestmConnect');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      'request': [
        {'Key': 'type', 'Value': 'CMSAppAPI'},
        {'Key': 'Method', 'Value': 'FetchSupport'},
        {'Key': 'UserID', 'Value': userId},
        {'Key': 'Page', 'Value': page.toString()},
        {'Key': 'PageSize', 'Value': pageSize.toString()},
        {"Key": "StatusFilter", "Value": filter}
      ],
    });
    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        //   print("support response........${jsonResponse}");
        //  print("support req............${body}");

        final FetchSupportDtos fetchSupportDtos =
            FetchSupportDtos.fromJson(jsonResponse['d']);

        return fetchSupportDtos;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
