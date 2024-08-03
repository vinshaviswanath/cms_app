// To parse this JSON data, do
//
//     final attendenceApprovalResponse = attendenceApprovalResponseFromJson(jsonString);

import 'dart:convert';

AttendanceDtos attendenceApprovalResponseFromJson(String str) =>
    AttendanceDtos.fromJson(json.decode(str));

String attendenceApprovalResponseToJson(AttendanceDtos data) =>
    json.encode(data.toJson());

class AttendanceDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<AttendanceData>>? data;

  AttendanceDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory AttendanceDtos.fromJson(Map<String, dynamic> json) => AttendanceDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<List<AttendanceData>>.from(json["DATA"]!.map((x) =>
                List<AttendanceData>.from(
                    x.map((x) => AttendanceData.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class AttendanceData {
  int? id;
  String? date;
  String? inTime;
  String? outTime;
  String? place;
  String? remark;
  String? vType;
  int? createdBy;
  String? createdOn;
  String? createdOnTime;
  String? status;
  int? actionBy;
  String? actionOn;
  String? actionOnTime;
  String? createdName;
  String? actionName;
  String? actionRemark;
  String? inTime1;
  String? outTime1;
  int? empId;

  AttendanceData({
    this.id,
    this.date,
    this.inTime,
    this.outTime,
    this.place,
    this.remark,
    this.vType,
    this.createdBy,
    this.createdOn,
    this.createdOnTime,
    this.status,
    this.actionBy,
    this.actionOn,
    this.actionOnTime,
    this.createdName,
    this.actionName,
    this.actionRemark,
    this.inTime1,
    this.outTime1,
    this.empId,
  });

  factory AttendanceData.fromJson(Map<String, dynamic> json) => AttendanceData(
        id: json["ID"],
        date: json["Date"],
        inTime: json["InTime"],
        outTime: json["OutTime"],
        place: json["Place"],
        remark: json["Remark"],
        vType: json["vType"],
        createdBy: json["CreatedBy"],
        createdOn: json["CreatedOn"],
        createdOnTime: json["CreatedOnTime"],
        status: json["Status"],
        actionBy: json["ActionBy"],
        actionOn: json["ActionOn"],
        actionOnTime: json["ActionOnTime"],
        createdName: json["CreatedName"],
        actionName: json["ActionName"],
        actionRemark: json["ActionRemark"],
        inTime1: json["InTime1"],
        outTime1: json["OutTime1"],
        empId: json["EmpID"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "Date": date,
        "InTime": inTime,
        "OutTime": outTime,
        "Place": place,
        "Remark": remark,
        "vType": vType,
        "CreatedBy": createdBy,
        "CreatedOn": createdOn,
        "CreatedOnTime": createdOnTime,
        "Status": status,
        "ActionBy": actionBy,
        "ActionOn": actionOn,
        "ActionOnTime": actionOnTime,
        "CreatedName": createdName,
        "ActionName": actionName,
        "ActionRemark": actionRemark,
        "InTime1": inTime1,
        "OutTime1": outTime1,
        "EmpID": empId,
      };
}
