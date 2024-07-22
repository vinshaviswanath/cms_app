import 'dart:convert';

import 'package:cms/data/models/product_model.dart';
import 'package:cms/data/models/product_type_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiServices {
  static const String url =
      'http://manvish.mnets.in/API/CommanAPIRequest.aspx/ReceiveRequest';

  Future<List<ProductTypeDtos?>> fetchProductTypes() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    print('Retrieved token: $token');
    print('Retrieved userId: $userId');
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        "request": [
          {"Key": "type", "Value": "CMSAppAPI"},
          {"Key": "Method", "Value": "ProductType"},
          {"Key": "UserID", "Value": userId}
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['d']['DATA'][0] as List;
      return data.map((json) => ProductTypeDtos.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load product types');
    }
  }

  Future<List<ProductDtos?>> fetchProducts(int productTypeId) async {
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
          {"Key": "Method", "Value": "Product"},
          {"Key": "UserID", "Value": userId},
          {"Key": "ProductType", "Value": productTypeId}
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['d']['DATA'][0] as List;
      return data.map((json) => ProductDtos.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
