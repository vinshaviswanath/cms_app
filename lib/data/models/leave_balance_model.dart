// To parse this JSON data, do
//
//     final leaveBalanceResponse = leaveBalanceResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/leave_balance_data.dart';
import 'package:cms/domain/entities/leave_balance_entities.dart';

LeaveBalanceDtos leaveBalanceResponseFromJson(String str) =>
    LeaveBalanceDtos.fromJson(json.decode(str));

String leaveBalanceResponseToJson(LeaveBalanceDtos data) =>
    json.encode(data.toJson());

class LeaveBalanceDtos extends LeaveBalanceEntities {
  LeaveBalanceDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<LeaveBalanceData>? data,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
        );

  factory LeaveBalanceDtos.fromJson(Map<String, dynamic> json) =>
      LeaveBalanceDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<LeaveBalanceData>.from(
                json["DATA"][0]!.map((x) => LeaveBalanceData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<LeaveBalanceData>.from(data!.map((x) => x.toJson())),
      };
}
