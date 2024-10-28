import 'dart:convert';

import 'package:cms/data/models/data/reset_password_data.dart';

ResetPasswordDtos resetPasswordFromJson(String str) =>
    ResetPasswordDtos.fromJson(json.decode(str));

String resetPasswordToJson(ResetPasswordDtos data) =>
    json.encode(data.toJson());

class ResetPasswordDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ResetPasswordData>? data;

  ResetPasswordDtos({
    required this.type,
    required this.status,
    required this.id,
    required this.message,
    required this.data,
  });

  factory ResetPasswordDtos.fromJson(Map<String, dynamic> json) =>
      ResetPasswordDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<ResetPasswordData>.from(
                json["DATA"][0]!.map((x) => ResetPasswordData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<ResetPasswordData>.from(data!.map((x) => x.toJson())),
      };
}
