// To parse this JSON data, do
//
//     final fileuploadResponse = fileuploadResponseFromJson(jsonString);

import 'dart:convert';

FileuploadDtos fileuploadResponseFromJson(String str) =>
    FileuploadDtos.fromJson(json.decode(str));

String fileuploadResponseToJson(FileuploadDtos data) =>
    json.encode(data.toJson());

class FileuploadDtos {
  int? status;
  int? id;
  String? message;
  dynamic data;

  FileuploadDtos({
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory FileuploadDtos.fromJson(Map<String, dynamic> json) => FileuploadDtos(
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"],
      );

  Map<String, dynamic> toJson() => {
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data,
      };
}
