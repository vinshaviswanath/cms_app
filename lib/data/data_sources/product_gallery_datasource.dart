import 'dart:convert';

import 'package:cms/data/models/product_gallery_typelist_model.dart';
import 'package:cms/data/models/product_gallerydetails_model.dart';
import 'package:cms/data/models/product_gallerylist_model.dart';
import 'package:cms/data/models/product_listhome.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';

abstract class ProductGalleryDatasource {
  Future<ProductTypeListDtos?> productGalleryTypeList();

  Future<ProductListHomeDtos?> productGalleryHome();
  Future<ProductListDtos?> productGalleryType(int productid);
  Future<ProductDetailDtos?> productGalleryDetail(int productid);
}

class ProductGalleryDatasourcesImpl implements ProductGalleryDatasource {
  final http.Client client;
  ProductGalleryDatasourcesImpl({required this.client});

  Future<ProductTypeListDtos?> productGalleryTypeList() async {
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
        {"Key": "Method", "Value": "ProductTypeGallery"},
        {"Key": "UserID", "Value": userId}
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        final ProductTypeListDtos productTypeListDtos =
            ProductTypeListDtos.fromJson(jsonResponse['d']);
        return productTypeListDtos;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<ProductListHomeDtos?> productGalleryHome() async {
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
        {"Key": "Method", "Value": "ProductGallery"},
        {"Key": "ProductType", "Value": '0'},
        {"Key": "UserID", "Value": userId}
      ]
    });
    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        final ProductListHomeDtos productListHomeDtos =
            ProductListHomeDtos.fromJson(jsonResponse['d']);
        return productListHomeDtos;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<ProductListDtos?> productGalleryType(int productid) async {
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
        {"Key": "Method", "Value": "ProductGallery"},
        {"Key": "ProductType", "Value": productid},
        {"Key": "UserID", "Value": userId}
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);

        final ProductListDtos productListDtos =
            ProductListDtos.fromJson(jsonResponse['d']);
        return productListDtos;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<ProductDetailDtos?> productGalleryDetail(int productid) async {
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
        {"Key": "Method", "Value": "ProductGalleryDetails"},
        {"Key": "Product", "Value": productid},
        {"Key": "UserID", "Value": userId}
      ]
    });

    try {
      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print("response.................${jsonResponse}");

        final ProductDetailDtos productListDtos =
            ProductDetailDtos.fromJson(jsonResponse['d']);
        return productListDtos;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
