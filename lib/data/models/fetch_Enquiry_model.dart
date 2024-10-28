// To parse this JSON data, do
//
//     final fetchLeadReponse = fetchLeadReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/fetch_enquiry_data.dart';

import '../../domain/entities/fetch_Enquiry_entities.dart';

FetchEnquiryDtos fetchLeadReponseFromJson(String str) =>
    FetchEnquiryDtos.fromJson(json.decode(str));

String fetchLeadReponseToJson(FetchEnquiryDtos data) =>
    json.encode(data.toJson());

class FetchEnquiryDtos extends FetchEnquiryEntities {
  FetchEnquiryDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<FetchEnquiryData>? data,
  }) : super(type: type, id: id, status: status, message: message, data: data);

  factory FetchEnquiryDtos.fromJson(Map<String, dynamic> json) =>
      FetchEnquiryDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<FetchEnquiryData>.from(
                json["DATA"][0]!.map((x) => FetchEnquiryData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<FetchEnquiryData>.from(data!.map((x) => x.toJson())),
      };
}
