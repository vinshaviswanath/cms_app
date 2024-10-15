// To parse this JSON data, do
//
//     final fetchpendingOnsiteResponse = fetchpendingOnsiteResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/fetch_allonsite_data.dart';
import 'package:cms/domain/entities/fetch_pendingonsite_entities.dart';

FetchPendingOnsiteDtos fetchpendingOnsiteResponseFromJson(String str) =>
    FetchPendingOnsiteDtos.fromJson(json.decode(str));

String fetchpendingOnsiteResponseToJson(FetchPendingOnsiteDtos data) =>
    json.encode(data.toJson());

class FetchPendingOnsiteDtos extends FetchPendingOnsiteEntities {
  FetchPendingOnsiteDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<FetchAllOnsiteData>? data,
  }) : super(type: type, status: status, id: id, message: message, data: data);

  factory FetchPendingOnsiteDtos.fromJson(Map<String, dynamic> json) =>
      FetchPendingOnsiteDtos(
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
            : List<FetchAllOnsiteData>.from(data!.map((x) => x.toJson())),
      };
}
