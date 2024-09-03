// To parse this JSON data, do
//
//     final myScoreResponse = myScoreResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/myscore_data.dart';

MyscorDtos myScoreResponseFromJson(String str) =>
    MyscorDtos.fromJson(json.decode(str));

String myScoreResponseToJson(MyscorDtos data) => json.encode(data.toJson());

class MyscorDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<MyScoreData>? data;

  MyscorDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory MyscorDtos.fromJson(Map<String, dynamic> json) => MyscorDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<MyScoreData>.from(
                json["DATA"][0]!.map((x) => MyScoreData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<MyScoreData>.from(data!.map((x) => x.toJson())),
      };
}
