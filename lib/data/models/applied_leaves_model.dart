// To parse this JSON data, do
//
//     final appliedleavesResponse = appliedleavesResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/applied_leaves_data.dart';
import 'package:cms/domain/entities/applied_leaves_entities.dart';

AppliedLeavesDtos appliedleavesResponseFromJson(String str) =>
    AppliedLeavesDtos.fromJson(json.decode(str));

String appliedleavesResponseToJson(AppliedLeavesDtos data) =>
    json.encode(data.toJson());

class AppliedLeavesDtos extends AppliedLeavesEntities {
  AppliedLeavesDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<AppliedLeavesData>? data,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
        );

  factory AppliedLeavesDtos.fromJson(Map<String, dynamic> json) =>
      AppliedLeavesDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<AppliedLeavesData>.from(
                json["DATA"][0]!.map((x) => AppliedLeavesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<AppliedLeavesData>.from(data!.map((x) => x.toJson())),
      };
}
