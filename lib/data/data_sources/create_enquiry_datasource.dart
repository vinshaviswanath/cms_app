import 'dart:convert';

import 'package:cms/domain/request/create_enquiry_request.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/contants.dart';
import '../models/create_lead_model.dart';

abstract class CreateLeadDatasource {
  Future<CreateLeadDtos?> CreateEnquiry(
      CreateEnquiryRequest createEnquiryRequest);
}

class CreateLeadDatasourceImpl implements CreateLeadDatasource {
  final http.Client client;

  CreateLeadDatasourceImpl({required this.client});

  Future<CreateLeadDtos?> CreateEnquiry(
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
          CreateLeadDtos createLeadDtos =
              CreateLeadDtos.fromJson(jsonResponse['d']);
          print('create lead response:${jsonResponse}');
          return createLeadDtos;
        } else {}
      } catch (e) {
      } finally {}
    } else {
      print("null token");
    }
    return null;
  }
}
