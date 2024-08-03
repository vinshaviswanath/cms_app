// To parse this JSON data, do
//
//     final createLeadReponse = createLeadReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/domain/entities/create_lead_entities.dart';

CreateLeadDtos createLeadReponseFromJson(String str) =>
    CreateLeadDtos.fromJson(json.decode(str));

String createLeadReponseToJson(CreateLeadDtos data) =>
    json.encode(data.toJson());

class CreateLeadDtos extends CreateLeadEntities {
  CreateLeadDtos({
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

  factory CreateLeadDtos.fromJson(Map<String, dynamic> json) => CreateLeadDtos(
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
