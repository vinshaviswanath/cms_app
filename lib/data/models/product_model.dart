import 'dart:convert';

ProductDtos productReponseFromJson(String str) =>
    ProductDtos.fromJson(json.decode(str));

String productReponseToJson(ProductDtos data) => json.encode(data.toJson());

class ProductDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<ProductDtos>>? data;
  int? Id;
  int? productTypeId;
  String? productName;
  String? description;

  ProductDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
    this.Id,
    this.productTypeId,
    this.productName,
    this.description,
  });

  factory ProductDtos.fromJson(Map<String, dynamic> json) => ProductDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        Id: json["Id"],
        productTypeId: json["ProductTypeID"],
        productName: json["ProductName"],
        description: json["Description"],
        data: json["DATA"] == null
            ? []
            : List<List<ProductDtos>>.from(json["DATA"]!.map((x) =>
                List<ProductDtos>.from(x.map((x) => ProductDtos.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "Id": Id,
        "ProductTypeID": productTypeId,
        "ProductName": productName,
        "Description": description,
        "DATA": data == null
            ? []
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}
