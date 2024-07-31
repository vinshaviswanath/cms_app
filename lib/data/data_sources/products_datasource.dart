import 'dart:convert';

import 'package:cms/data/models/product_model.dart';
import 'package:cms/data/models/product_type_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';

abstract class ProductDatasource {
  Future<ProductTypeDtos?> fetchProductTypes();
  Future<ProductDtos?> fetchProducts(int productTypeId);
}

class ProductDatasourceImpl implements ProductDatasource {
  final http.Client client;
  ProductDatasourceImpl({required this.client});

  Future<ProductTypeDtos?> fetchProductTypes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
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
        {"Key": "Method", "Value": "ProductType"},
        {"Key": "UserID", "Value": userId}
      ]
    });
    try {
      final response = await client.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        // print("response.......kk..........${jsonResponse}");

        ProductTypeDtos productTypeDtos =
            ProductTypeDtos.fromJson(jsonResponse['d']);
        if (productTypeDtos.data != null && productTypeDtos.data!.isNotEmpty) {
          int productId = productTypeDtos.data![0].Id ?? 0;
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setInt('productId', productId);
          return productTypeDtos;
        }
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<ProductDtos?> fetchProducts(int productTypeId) async {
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
        {"Key": "Method", "Value": "Product"},
        {"Key": "UserID", "Value": userId},
        {"Key": "ProductType", "Value": productTypeId}
      ]
    });
    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print("response.......kk..........${jsonResponse}");
        final ProductDtos productDtos = ProductDtos.fromJson(jsonResponse['d']);
        return productDtos;
      } else {}
    } catch (e) {}
    return null;
  }
}
