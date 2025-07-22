import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/fetch_Enquiry_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class FetchEnquiryDatasource {
  Future<FetchEnquiryDtos?> fetchEnquiry(int page, int pageSize);
}

class FetchEnquiryDatasourceimpl implements FetchEnquiryDatasource {
  final http.Client client;
  FetchEnquiryDatasourceimpl({required this.client});

  Future<FetchEnquiryDtos?> fetchEnquiry(int page, int pageSize,
      {String filter = ''}) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');

    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode({
      'request': [
        {'Key': 'type', 'Value': 'CMSAppAPI'},
        {'Key': 'Method', 'Value': 'FetchEnquiries'},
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
        // print("Enquiry response........${jsonResponse}");
        //  print("Enquiry req............${body}");

        final FetchEnquiryDtos fetchEnquiryDtos =
            FetchEnquiryDtos.fromJson(jsonResponse['d']);
        return fetchEnquiryDtos;
      } else {
        return null;
      }
    } catch (e) {}
    return null;
  }
}
