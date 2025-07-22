import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/domain/request/checkin_request.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/request/checkout_request.dart';
import '../models/checkin_model.dart';
import '../models/checkout_model.dart';

abstract class OnsiteDatasource {
  Future<CheckinDtos?> sendCheckInRequest(CheckinRequest checkinRequest);
  Future<CheckoutDtos?> sendCheckOutRequest(CheckOutRequest checkOutRequest);
}

class OnsiteDatasourceImpl implements OnsiteDatasource {
  final http.Client client;
  OnsiteDatasourceImpl({required this.client});

  Future<CheckinDtos?> sendCheckInRequest(CheckinRequest checkinRequest) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId') ?? 0;
    // print("userid........${userId}");

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode(checkinRequest.toJson(userId));
    print('checkin request body:$body');

    try {
      final response = await http.post(url, headers: headers, body: body);
      // print("checkin response status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        //  print("checkin response data: ${responseData}");

        CheckinDtos checkinDtos = CheckinDtos.fromJson(responseData['d']);
        //   print('checkin  jsonresponse:${responseData}');

        return checkinDtos;
      } else {
        print('Failed with status code: ${response.statusCode}');
        print('checkin Response body: ${response.body}');
      }

      return null;
    } catch (e) {}
    return null;
  }

  @override
  Future<CheckoutDtos?> sendCheckOutRequest(
      CheckOutRequest checkOutRequest) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId') ?? 0;

    final siteId = prefs.getInt('site_id') ?? 0;
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final body = jsonEncode(checkOutRequest.toJson(userId));

    print('checkout request body:$body');

    try {
      final response = await http.post(url, headers: headers, body: body);
      print("checkout response status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print("checkout response data: ${responseData}");
        if (responseData != null && responseData['d'] != null) {
          CheckoutDtos checkoutDtos = CheckoutDtos.fromJson(responseData['d']);
          print('jsonresponse of checkout:${responseData}');

          return checkoutDtos;
        } else {
          print('No valid data found in response');
        }
      } else {
        print('Failed with status code: ${response.statusCode}');
        print('checkout Response body: ${response.body}');
      }
      return null;
    } catch (e) {}
    return null;
  }
}
