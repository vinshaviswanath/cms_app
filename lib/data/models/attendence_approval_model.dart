// To parse this JSON data, do
//
//     final attendenceApprovalResponse = attendenceApprovalResponseFromJson(jsonString);

import 'dart:convert';

import 'data/attendance_approval_data.dart';

AttendanceApprovalDtos attendenceApprovalResponseFromJson(String str) =>
    AttendanceApprovalDtos.fromJson(json.decode(str));

String attendenceApprovalResponseToJson(AttendanceApprovalDtos data) =>
    json.encode(data.toJson());

class AttendanceApprovalDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<AttendanceData>? data;

  AttendanceApprovalDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory AttendanceApprovalDtos.fromJson(Map<String, dynamic> json) =>
      AttendanceApprovalDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<AttendanceData>.from(
                json["DATA"][0]!.map((x) => AttendanceData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<AttendanceData>.from(data!.map((x) => x.toJson())),
      };
}
