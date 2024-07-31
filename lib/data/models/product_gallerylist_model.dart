// To parse this JSON data, do
//
//     final productListReponse = productListReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/product_list_data.dart';

ProductListDtos productListReponseFromJson(String str) =>
    ProductListDtos.fromJson(json.decode(str));

String productListReponseToJson(ProductListDtos data) =>
    json.encode(data.toJson());

class ProductListDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductListData>? data;

  ProductListDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory ProductListDtos.fromJson(Map<String, dynamic> json) =>
      ProductListDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<ProductListData>.from(
                json["DATA"][0]!.map((x) => ProductListData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<ProductListData>.from(data!.map((x) => x.toJson())),
      };
}
