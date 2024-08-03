import 'dart:convert';

import 'package:cms/data/models/data/product_data.dart';

ProductDtos productReponseFromJson(String str) =>
    ProductDtos.fromJson(json.decode(str));

String productReponseToJson(ProductDtos data) => json.encode(data.toJson());

class ProductDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductData>? data;

  ProductDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory ProductDtos.fromJson(Map<String, dynamic> json) => ProductDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<ProductData>.from(
                json["DATA"][0]!.map((x) => ProductData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<ProductData>.from(data!.map((x) => x.toJson())),
      };
}
