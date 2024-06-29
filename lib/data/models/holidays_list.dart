// To parse this JSON data, do
//
//     final holidaysResponse = holidaysResponseFromJson(jsonString);

import 'dart:convert';

HolidaysResponse holidaysResponseFromJson(String str) =>
    HolidaysResponse.fromJson(json.decode(str));

String holidaysResponseToJson(HolidaysResponse data) =>
    json.encode(data.toJson());

class HolidaysResponse {
  D? d;

  HolidaysResponse({
    this.d,
  });

  factory HolidaysResponse.fromJson(Map<String, dynamic> json) =>
      HolidaysResponse(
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
  String? date;
  String? reason;

  Datum({
    this.id,
    this.date,
    this.reason,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["ID"],
        date: json["Date"],
        reason: json["Reason"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "Date": date,
        "Reason": reason,
      };
}
