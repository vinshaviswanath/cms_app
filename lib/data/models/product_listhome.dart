// To parse this JSON data, do
//
//     final productListReponse = productListReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/product_listhome_data.dart';

ProductListHomeDtos productListReponseFromJson(String str) =>
    ProductListHomeDtos.fromJson(json.decode(str));

String productListReponseToJson(ProductListHomeDtos data) =>
    json.encode(data.toJson());

class ProductListHomeDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductListHomeData>? data;

  ProductListHomeDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory ProductListHomeDtos.fromJson(Map<String, dynamic> json) =>
      ProductListHomeDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<ProductListHomeData>.from(
                json["DATA"][0]!.map((x) => ProductListHomeData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<ProductListHomeData>.from(data!.map((x) => x.toJson())),
      };
}
