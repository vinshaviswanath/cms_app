// To parse this JSON data, do
//
//     final leaveBalanceResponse = leaveBalanceResponseFromJson(jsonString);

import 'dart:convert';

LeaveBalanceResponse leaveBalanceResponseFromJson(String str) =>
    LeaveBalanceResponse.fromJson(json.decode(str));

String leaveBalanceResponseToJson(LeaveBalanceResponse data) =>
    json.encode(data.toJson());

class LeaveBalanceResponse {
  D? d;

  LeaveBalanceResponse({
    this.d,
  });

  factory LeaveBalanceResponse.fromJson(Map<String, dynamic> json) =>
      LeaveBalanceResponse(
        d: json["d"] == null ? null : D.fromJson(json["d"]),
      );

  Map<String, dynamic> toJson() => {
        "d": d?.toJson(),
      };
}

class D {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<Datum>>? data;

  D({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory D.fromJson(Map<String, dynamic> json) => D(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<List<Datum>>.from(json["DATA"]!
                .map((x) => List<Datum>.from(x.map((x) => Datum.fromJson(x))))),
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

class Datum {
  int? id;
  String? leaveType;
  double? leaveBalance;

  Datum({
    this.id,
    this.leaveType,
    this.leaveBalance,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["ID"],
        leaveType: json["LeaveType"],
        leaveBalance: json["LeaveBalance"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "LeaveType": leaveType,
        "LeaveBalance": leaveBalance,
      };
}
