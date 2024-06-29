// To parse this JSON data, do
//
//     final checkInReponse = checkInReponseFromJson(jsonString);

import 'dart:convert';

CheckInReponse checkInReponseFromJson(String str) => CheckInReponse.fromJson(json.decode(str));

String checkInReponseToJson(CheckInReponse data) => json.encode(data.toJson());

class CheckInReponse {
  D? d;

  CheckInReponse({
    this.d,
  });

  factory CheckInReponse.fromJson(Map<String, dynamic> json) => CheckInReponse(
    d: json["d"] == null ? null : D.fromJson(json["d"]),
  );

  Map<String, dynamic> toJson() => {
    "d": d?.toJson(),
  };
}

class D {
  String? type;
  int? status;
  int? id;
  String? message;
  dynamic data;

  D({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory D.fromJson(Map<String, dynamic> json) => D(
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
