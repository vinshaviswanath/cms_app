// To parse this JSON data, do
//
//     final allOnsiteResponse = allOnsiteResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/fetch_allonsite_data.dart';
import 'package:cms/domain/entities/fetch_allonsite_entities.dart';

FetchALLOnsiteDtos allOnsiteResponseFromJson(String str) =>
    FetchALLOnsiteDtos.fromJson(json.decode(str));

String allOnsiteResponseToJson(FetchALLOnsiteDtos data) =>
    json.encode(data.toJson());

class FetchALLOnsiteDtos extends FetchAllOnsiteEntities {
  FetchALLOnsiteDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<FetchAllOnsiteData>? data,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
        );

  factory FetchALLOnsiteDtos.fromJson(Map<String, dynamic> json) =>
      FetchALLOnsiteDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<FetchAllOnsiteData>.from(
                json["DATA"][0]!.map((x) => FetchAllOnsiteData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<FetchAllOnsiteData>.from(data!.map((x) => x.toJson()))
      };
}
