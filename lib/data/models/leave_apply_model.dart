// To parse this JSON data, do
//
//     final leaveApprovalResponse = leaveApprovalResponseFromJson(jsonString);

import 'dart:convert';

LeaveApprovalResponse leaveApprovalResponseFromJson(String str) =>
    LeaveApprovalResponse.fromJson(json.decode(str));

String leaveApprovalResponseToJson(LeaveApprovalResponse data) =>
    json.encode(data.toJson());

class LeaveApprovalResponse {
  D? d;

  LeaveApprovalResponse({
    this.d,
  });

  factory LeaveApprovalResponse.fromJson(Map<String, dynamic> json) =>
      LeaveApprovalResponse(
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
  dynamic data;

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
