// To parse this JSON data, do
//
//     final teamScoreResponse = teamScoreResponseFromJson(jsonString);

import 'dart:convert';

import 'data/team_score_data.dart';

TeamScoreDtos teamScoreResponseFromJson(String str) =>
    TeamScoreDtos.fromJson(json.decode(str));

String teamScoreResponseToJson(TeamScoreDtos data) =>
    json.encode(data.toJson());

class TeamScoreDtos {
  String? type;
  int? status;
  int? id;
  String? message;
  List<TeamScoreData>? data;

  TeamScoreDtos({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory TeamScoreDtos.fromJson(Map<String, dynamic> json) => TeamScoreDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<TeamScoreData>.from(
                json["DATA"][0]!.map((x) => TeamScoreData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<TeamScoreData>.from(data!.map((x) => x.toJson())),
      };
}
