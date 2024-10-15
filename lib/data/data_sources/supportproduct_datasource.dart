import 'dart:convert';

import 'package:cms/data/models/support_product_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';

abstract class SupportProductDatasource {
  Future<SupportProductDtos?> fetchsupportproducts();
}

class SupportProductDatasourceImpl implements SupportProductDatasource {
  final http.Client client;
  SupportProductDatasourceImpl({required this.client});

  Future<SupportProductDtos?> fetchsupportproducts() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequestmConnect');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "SupportProducts"},
        {"Key": "UserID", "Value": userId},
      ]
    });
    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final SupportProductDtos supportProductDtos =
            SupportProductDtos.fromJson(jsonResponse['d']);
        return supportProductDtos;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
