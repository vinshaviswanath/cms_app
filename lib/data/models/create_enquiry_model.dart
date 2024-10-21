// To parse this JSON data, do
//
//     final createLeadReponse = createLeadReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/domain/entities/create_enquiry_entities.dart';

CreateEnquiryDtos createLeadReponseFromJson(String str) =>
    CreateEnquiryDtos.fromJson(json.decode(str));

String createLeadReponseToJson(CreateEnquiryDtos data) =>
    json.encode(data.toJson());

class CreateEnquiryDtos extends CreateEnquiryEntities {
  CreateEnquiryDtos({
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

  factory CreateEnquiryDtos.fromJson(Map<String, dynamic> json) =>
      CreateEnquiryDtos(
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
