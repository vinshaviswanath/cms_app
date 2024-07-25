// To parse this JSON data, do
//
//     final leaveApprovalResponse = leaveApprovalResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/domain/entities/apply_leave_entities.dart';

ApplyLeaveDtos ApplyLeaveResponseFromJson(String str) =>
    ApplyLeaveDtos.fromJson(json.decode(str));

String ApplyLeaveResponseToJson(ApplyLeaveDtos data) =>
    json.encode(data.toJson());

class ApplyLeaveDtos extends ApplyLeaveEntities {
  ApplyLeaveDtos({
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

  factory ApplyLeaveDtos.fromJson(Map<String, dynamic> json) => ApplyLeaveDtos(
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
