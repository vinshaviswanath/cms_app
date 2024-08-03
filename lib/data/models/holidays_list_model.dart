// To parse this JSON data, do
//
//     final holidaysResponse = holidaysResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/data/models/data/holidayslist_data.dart';
import 'package:cms/domain/entities/holidays_list_entities.dart';

HolidaysDtos holidaysResponseFromJson(String str) =>
    HolidaysDtos.fromJson(json.decode(str));

String holidaysResponseToJson(HolidaysDtos data) => json.encode(data.toJson());

class HolidaysDtos extends HolidaysListEntities {
  HolidaysDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<HolidaysListData>? data,
  }) : super(type: type, status: status, id: id, message: message, data: data);

  factory HolidaysDtos.fromJson(Map<String, dynamic> json) => HolidaysDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<HolidaysListData>.from(
                json["DATA"][0]!.map((x) => HolidaysListData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<HolidaysListData>.from(data!.map((x) => x.toJson())),
      };
}
