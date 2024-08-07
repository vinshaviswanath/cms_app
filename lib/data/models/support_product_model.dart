// To parse this JSON data, do
//
//     final supportproductReponse = supportproductReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/domain/entities/supportproduct_entities.dart';

import 'data/support_product_data.dart';

SupportProductDtos supportproductReponseFromJson(String str) =>
    SupportProductDtos.fromJson(json.decode(str));

String supportproductReponseToJson(SupportProductDtos data) =>
    json.encode(data.toJson());

class SupportProductDtos extends SupportProductEntities {
  SupportProductDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<SupportProductData>? data,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
        );

  factory SupportProductDtos.fromJson(Map<String, dynamic> json) =>
      SupportProductDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<SupportProductData>.from(
                json["DATA"][0]!.map((x) => SupportProductData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<SupportProductData>.from(data!.map((x) => x.toJson())),
      };
}
