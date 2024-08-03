// To parse this JSON data, do
//
//     final createSupportResponse = createSupportResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/domain/entities/create_support_entities.dart';

CreateSupportDtos createSupportResponseFromJson(String str) =>
    CreateSupportDtos.fromJson(json.decode(str));

String createSupportResponseToJson(CreateSupportDtos data) =>
    json.encode(data.toJson());

class CreateSupportDtos extends CreateSupportEntities {
  CreateSupportDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    dynamic data,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
        );

  factory CreateSupportDtos.fromJson(Map<String, dynamic> json) =>
      CreateSupportDtos(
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
