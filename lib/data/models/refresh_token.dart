// To parse this JSON data, do
//
//     final refreshTokenesponse = refreshTokenesponseFromJson(jsonString);

import 'dart:convert';

import 'data/token_refresh_data.dart';

TokenRefreshDtos refreshTokenesponseFromJson(String str) =>
    TokenRefreshDtos.fromJson(json.decode(str));

String refreshTokenesponseToJson(TokenRefreshDtos data) =>
    json.encode(data.toJson());

class TokenRefreshDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<TokenRefreshData>? data;

  TokenRefreshDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory TokenRefreshDtos.fromJson(Map<String, dynamic> json) =>
      TokenRefreshDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<TokenRefreshData>.from(
                json["DATA"][0]!.map((x) => TokenRefreshData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<TokenRefreshData>.from(data!.map((x) => x.toJson())),
      };
}
