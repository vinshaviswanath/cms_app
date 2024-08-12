// To parse this JSON data, do
//
//     final attendanceListResponse = attendanceListResponseFromJson(jsonString);

import 'dart:convert';

import 'data/attendancelist_data.dart';

AttendanceListDtos attendanceListResponseFromJson(String str) =>
    AttendanceListDtos.fromJson(json.decode(str));

String attendanceListResponseToJson(AttendanceListDtos data) =>
    json.encode(data.toJson());

class AttendanceListDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<AttendanceListData>? data;

  AttendanceListDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory AttendanceListDtos.fromJson(Map<String, dynamic> json) =>
      AttendanceListDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<AttendanceListData>.from(
                json["DATA"][0]!.map((x) => AttendanceListData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<AttendanceListData>.from(data!.map((x) => x.toJson())),
      };
}
