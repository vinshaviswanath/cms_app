// To parse this JSON data, do
//
//     final productTypeReponse = productTypeReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/producttype_data.dart';

ProductTypeDtos productTypeReponseFromJson(String str) =>
    ProductTypeDtos.fromJson(json.decode(str));

String productTypeReponseToJson(ProductTypeDtos data) =>
    json.encode(data.toJson());

class ProductTypeDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductTypeData>? data;

  ProductTypeDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory ProductTypeDtos.fromJson(Map<String, dynamic> json) =>
      ProductTypeDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<ProductTypeData>.from(
                json["DATA"][0]!.map((x) => ProductTypeData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<ProductTypeData>.from(data!.map((x) => x.toJson())),
      };
}
