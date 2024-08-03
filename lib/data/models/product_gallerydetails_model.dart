// To parse this JSON data, do
//
//     final productdetailsReponse = productdetailsReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/product_detail_data.dart';

ProductDetailDtos productdetailsReponseFromJson(String str) =>
    ProductDetailDtos.fromJson(json.decode(str));

String productdetailsReponseToJson(ProductDetailDtos data) =>
    json.encode(data.toJson());

class ProductDetailDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductDetailData>? data;

  ProductDetailDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory ProductDetailDtos.fromJson(Map<String, dynamic> json) =>
      ProductDetailDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<ProductDetailData>.from(
                json["DATA"][0]!.map((x) => ProductDetailData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<ProductDetailData>.from(data!.map((x) => x.toJson())),
      };
}
