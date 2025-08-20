// To parse this JSON data, do
//
//     final firebaseNotificationDtos = firebaseNotificationDtosFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/firebase_notification_data.dart';

FirebaseNotificationDtos firebaseNotificationDtosFromJson(String str) =>
    FirebaseNotificationDtos.fromJson(json.decode(str));

String firebaseNotificationDtosToJson(FirebaseNotificationDtos data) =>
    json.encode(data.toJson());

class FirebaseNotificationDtos {
  FirebaseData data;

  FirebaseNotificationDtos({
    required this.data,
  });

  factory FirebaseNotificationDtos.fromJson(Map<String, dynamic> json) =>
      FirebaseNotificationDtos(
        data: FirebaseData.fromJson(json["d"]),
      );

  Map<String, dynamic> toJson() => {
        "d": data.toJson(),
      };
}
