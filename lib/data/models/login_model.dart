// To parse this JSON data, do
//
//     final loginResponse = loginResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/logindata.dart';
import 'package:cms/domain/entities/login_entities.dart';

LoginDtos loginResponseFromJson(String str) =>
    LoginDtos.fromJson(json.decode(str));

String loginResponseToJson(LoginDtos data) => json.encode(data.toJson());

class LoginDtos extends LoginEntities {
  LoginDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<LoginData>? data,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
        );

  factory LoginDtos.fromJson(Map<String, dynamic> json) => LoginDtos(
      type: json["__type"],
      status: json["Status"],
      id: json["ID"],
      message: json["Message"],
      data: json["DATA"] == null
          ? []
          : List<LoginData>.from(
              json["DATA"][0]!.map((x) => LoginData.fromJson(x))));

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<LoginData>.from(data!.map((x) => x.toJson()))
      };
}
