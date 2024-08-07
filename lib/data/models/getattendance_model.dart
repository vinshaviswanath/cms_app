import 'dart:convert';

import 'package:cms/data/models/data/getattendance_data.dart';

GetAttendanceDtos getAttendenceResponseFromJson(String str) =>
    GetAttendanceDtos.fromJson(json.decode(str));

String getAttendenceResponseToJson(GetAttendanceDtos data) =>
    json.encode(data.toJson());

class GetAttendanceDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<GetAttendanceData>? data;

  GetAttendanceDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory GetAttendanceDtos.fromJson(Map<String, dynamic> json) =>
      GetAttendanceDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? null
            : List<GetAttendanceData>.from(
                json["DATA"][0]!.map((x) => GetAttendanceData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? null
            : List<GetAttendanceData>.from(data!.map((x) => x.toJson())),
      };
}
