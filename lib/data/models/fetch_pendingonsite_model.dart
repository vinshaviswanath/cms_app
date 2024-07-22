// To parse this JSON data, do
//
//     final allOnsiteResponse = allOnsiteResponseFromJson(jsonString);

import 'dart:convert';

import '../../domain/entities/fetch_pendingonsite_entities.dart';
import 'data/fetch_pendingonsite_data.dart';

FetchPendingOnsiteDtos allOnsiteResponseFromJson(String str) =>
    FetchPendingOnsiteDtos.fromJson(json.decode(str));

String allOnsiteResponseToJson(FetchPendingOnsiteDtos data) =>
    json.encode(data.toJson());

class FetchPendingOnsiteDtos extends FetchPendingOnsiteEntities {
  FetchPendingOnsiteDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<FetchPendingOnsiteData>? fetchpendingonsitedata,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          fetchPendingonsitedata: fetchpendingonsitedata,
        );

  factory FetchPendingOnsiteDtos.fromJson(Map<String, dynamic> json) =>
      FetchPendingOnsiteDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        fetchpendingonsitedata: json["DATA"] == null
            ? []
            : List<FetchPendingOnsiteData>.from(json["DATA"][0]!
                .map((x) => FetchPendingOnsiteData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": fetchPendingonsitedata == null
            ? []
            : List<FetchPendingOnsiteData>.from(
                fetchPendingonsitedata!.map((x) => x.toJson())),
      };
}
