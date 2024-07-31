// To parse this JSON data, do
//
//     final loginwithPinResponse = loginwithPinResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/login_biopin_data.dart';

LoginBioPinDtos loginwithPinResponseFromJson(String str) =>
    LoginBioPinDtos.fromJson(json.decode(str));

String loginwithPinResponseToJson(LoginBioPinDtos data) =>
    json.encode(data.toJson());

class LoginBioPinDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<LoginBioPinData>? data;

  LoginBioPinDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory LoginBioPinDtos.fromJson(Map<String, dynamic> json) =>
      LoginBioPinDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<LoginBioPinData>.from(
                json["DATA"][0]!.map((x) => LoginBioPinData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<LoginBioPinData>.from(data!.map((x) => x.toJson())),
      };
}
