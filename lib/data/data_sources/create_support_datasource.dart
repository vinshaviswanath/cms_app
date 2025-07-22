import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/create_support_model.dart';
import 'package:cms/domain/request/create_support_request.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class CreateSupportDatasource {
  Future<CreateSupportDtos?> createSupport(
      CreateSupportRequest createSupportRequest);
}

class CreateSupportDatasourceImpl implements CreateSupportDatasource {
  final http.Client client;
  CreateSupportDatasourceImpl({required this.client});

  Future<CreateSupportDtos?> createSupport(
      CreateSupportRequest createSupportRequest) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');

    final userId = prefs.getInt('userId') ?? 0;

    if (token != null) {
      final url = Uri.parse('${Urls.baseUrl}/ReceiveRequestmConnect');

      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = jsonEncode(createSupportRequest.toJson(userId));

      //  print('support request body:$body');
      try {
        final response = await client.post(url, headers: headers, body: body);
        print('create support response :${response.statusCode}');
        print('response status:${response.body}');

        if (response.statusCode == 200) {
          final jsonResponse = json.decode(response.body);
          CreateSupportDtos createSupportDtos =
              CreateSupportDtos.fromJson(jsonResponse['d']);
          //   print('jsonresponse:${jsonResponse}');
          return createSupportDtos;
        } else {}
      } catch (e) {
      } finally {}
    }
    return null;
  }
}
