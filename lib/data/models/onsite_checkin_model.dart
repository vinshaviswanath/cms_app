// To parse this JSON data, do
//
//     final checkInReponse = checkInReponseFromJson(jsonString);

import 'dart:convert';

CheckinDtos checkInReponseFromJson(String str) =>
    CheckinDtos.fromJson(json.decode(str));

String checkInReponseToJson(CheckinDtos data) => json.encode(data.toJson());

class CheckinDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  dynamic data;

  CheckinDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory CheckinDtos.fromJson(Map<String, dynamic> json) => CheckinDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"],
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data,
      };
}
