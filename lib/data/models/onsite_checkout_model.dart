// To parse this JSON data, do
//
//     final checkOutReponse = checkOutReponseFromJson(jsonString);

import 'dart:convert';

CheckOutReponse checkOutReponseFromJson(String str) => CheckOutReponse.fromJson(json.decode(str));

String checkOutReponseToJson(CheckOutReponse data) => json.encode(data.toJson());

class CheckOutReponse {
  D? d;

  CheckOutReponse({
    this.d,
  });

  factory CheckOutReponse.fromJson(Map<String, dynamic> json) => CheckOutReponse(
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
