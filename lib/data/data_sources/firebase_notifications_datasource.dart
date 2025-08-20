import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/firebase_notifications_model.dart';
import 'package:cms/domain/request/firebase_notification_request.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class FirebaseNotificationsDataSource {
  Future<FirebaseNotificationDtos?> sendNotification(
      FirebaseNotificationRequest firebaseRequest);
}

class FirebaseNotificationsDatasourceimpl
    implements FirebaseNotificationsDataSource {
  FirebaseNotificationsDatasourceimpl({required this.client});
  final http.Client client;

  @override
  Future<FirebaseNotificationDtos?> sendNotification(
      FirebaseNotificationRequest firebaseRequest) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final url = Uri.parse('${Urls.baseUrl}/ReceiveRequest');

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final body = jsonEncode(firebaseRequest.toJson());
    print("Request body: $body");
    try {
      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print("response of firebase: $jsonResponse");
        FirebaseNotificationDtos firebaseNotificationDtos =
            FirebaseNotificationDtos.fromJson(jsonResponse['d']);
        return firebaseNotificationDtos;
      } else {}
    } catch (e) {}
    return null;
  }
}
