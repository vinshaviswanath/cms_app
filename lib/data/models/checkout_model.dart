// To parse this JSON data, do
//
//     final checkoutResponse = checkoutResponseFromJson(jsonString);

import 'dart:convert';

CheckoutDtos checkoutResponseFromJson(String str) =>
    CheckoutDtos.fromJson(json.decode(str));

String checkoutResponseToJson(CheckoutDtos data) => json.encode(data.toJson());

class CheckoutDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  dynamic data;

  CheckoutDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory CheckoutDtos.fromJson(Map<String, dynamic> json) => CheckoutDtos(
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
