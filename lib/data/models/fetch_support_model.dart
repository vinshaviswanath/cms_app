// To parse this JSON data, do
//
//     final fetchSupportReponse = fetchSupportReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/fetch_support_data.dart';
import 'package:cms/domain/entities/fetch_support_entities.dart';

FetchSupportDtos fetchSupportReponseFromJson(String str) =>
    FetchSupportDtos.fromJson(json.decode(str));

String fetchSupportReponseToJson(FetchSupportDtos data) =>
    json.encode(data.toJson());

class FetchSupportDtos extends FetchSupportEntities {
  FetchSupportDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<FetchsupportData>? fetchSupportdata,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          fetchSupportdata: fetchSupportdata,
        );

  factory FetchSupportDtos.fromJson(Map<String, dynamic> json) =>
      FetchSupportDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        fetchSupportdata: json["DATA"] == null
            ? []
            : List<FetchsupportData>.from(
                json["DATA"][0]!.map((x) => FetchsupportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": fetchSupportdata == null
            ? []
            : List<FetchsupportData>.from(
                fetchSupportdata!.map((x) => x.toJson()))
      };
}
