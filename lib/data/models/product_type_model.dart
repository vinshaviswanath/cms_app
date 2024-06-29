// To parse this JSON data, do
//
//     final productTypeReponse = productTypeReponseFromJson(jsonString);

import 'dart:convert';

ProductTypeDtos productTypeReponseFromJson(String str) =>
    ProductTypeDtos.fromJson(json.decode(str));

String productTypeReponseToJson(ProductTypeDtos data) =>
    json.encode(data.toJson());

class ProductTypeDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<ProductTypeDtos>>? data;
  int? Id;
  String? typeName;
  String? productType;
  String? descr;
  dynamic sNo;

  ProductTypeDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
    this.Id,
    this.productType,
    this.descr,
    this.sNo,
    this.typeName,
  });

  factory ProductTypeDtos.fromJson(Map<String, dynamic> json) =>
      ProductTypeDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        Id: json["Id"],
        productType: json["ProductType"],
        descr: json["Descr"],
        sNo: json["SNo"],
        typeName: json["typename"],
        data: json["DATA"] == null
            ? []
            : List<List<ProductTypeDtos>>.from(json["DATA"]!.map((x) =>
                List<ProductTypeDtos>.from(
                    x.map((x) => ProductTypeDtos.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "Id": Id,
        "ProductType": productType,
        "Descr": descr,
        "SNo": sNo,
        "typename": typeName,
        "DATA": data == null
            ? []
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}
