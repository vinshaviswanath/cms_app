// To parse this JSON data, do
//
//     final productTypeListReponse = productTypeListReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/product_typelist_data.dart';

ProductTypeListDtos productTypeListReponseFromJson(String str) =>
    ProductTypeListDtos.fromJson(json.decode(str));

String productTypeListReponseToJson(ProductTypeListDtos data) =>
    json.encode(data.toJson());

class ProductTypeListDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductTypeListData>? data;

  ProductTypeListDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory ProductTypeListDtos.fromJson(Map<String, dynamic> json) =>
      ProductTypeListDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<ProductTypeListData>.from(
                json["DATA"][0]!.map((x) => ProductTypeListData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<ProductTypeListData>.from(data!.map((x) => x.toJson())),
      };
}
