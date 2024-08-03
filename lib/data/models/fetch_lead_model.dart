// To parse this JSON data, do
//
//     final fetchLeadReponse = fetchLeadReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/fetch_lead_data.dart';
import 'package:cms/domain/entities/fetch_lead_entities.dart';

FetchLeadDtos fetchLeadReponseFromJson(String str) =>
    FetchLeadDtos.fromJson(json.decode(str));

String fetchLeadReponseToJson(FetchLeadDtos data) => json.encode(data.toJson());

class FetchLeadDtos extends FetchLeadEntities {
  FetchLeadDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<FetchLeadData>? data,
  }) : super(type: type, id: id, status: status, message: message, data: data);

  factory FetchLeadDtos.fromJson(Map<String, dynamic> json) => FetchLeadDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<FetchLeadData>.from(
                json["DATA"][0]!.map((x) => FetchLeadData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<FetchLeadData>.from(data!.map((x) => x.toJson())),
      };
}
