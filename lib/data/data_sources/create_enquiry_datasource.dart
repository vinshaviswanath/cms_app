import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/create_enquiry_model.dart';
import 'package:cms/domain/request/create_enquiry_request.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class CreateEnquiryDatasource {
  Future<CreateEnquiryDtos?> CreateEnquiry(
      CreateEnquiryRequest createEnquiryRequest);
}

class CreateEnquiryDatasourceImpl implements CreateEnquiryDatasource {
  final http.Client client;

  CreateEnquiryDatasourceImpl({required this.client});

  Future<CreateEnquiryDtos?> CreateEnquiry(
      CreateEnquiryRequest createEnquiryRequest) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('access_token');

    final userId = prefs.getInt('userId') ?? 0;

    print('Retrieved token: $token');
    print('Retrieved userId: $userId');

    if (token != null) {
      final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = jsonEncode(createEnquiryRequest.toJson(
        userId,
      ));

      print('Request body: $body');
      try {
        final response = await client.post(url, headers: headers, body: body);
        print('Response status:${response.statusCode}');
        print('Response body:${response.body}');

        if (response.statusCode == 200) {
          final jsonResponse = json.decode(response.body);
          CreateEnquiryDtos createEnquiryDtos =
              CreateEnquiryDtos.fromJson(jsonResponse['d']);
          print('create Enquiry response:${jsonResponse}');
          return createEnquiryDtos;
        } else {}
      } catch (e) {
      } finally {}
    } else {
      print("null token");
    }
    return null;
  }
}
