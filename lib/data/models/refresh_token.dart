// To parse this JSON data, do
//
//     final refreshTokenesponse = refreshTokenesponseFromJson(jsonString);

import 'dart:convert';

TokenRefreshDtos refreshTokenesponseFromJson(String str) =>
    TokenRefreshDtos.fromJson(json.decode(str));

String refreshTokenesponseToJson(TokenRefreshDtos data) =>
    json.encode(data.toJson());

class TokenRefreshDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<Datum>>? data;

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
            : List<List<Datum>>.from(json["DATA"]!
                .map((x) => List<Datum>.from(x.map((x) => Datum.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class Datum {
  String? token;
  String? tokenExpiry;

  Datum({
    this.token,
    this.tokenExpiry,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        token: json["Token"],
        tokenExpiry: json["TokenExpiry"],
      );

  Map<String, dynamic> toJson() => {
        "Token": token,
        "TokenExpiry": tokenExpiry,
      };
}
