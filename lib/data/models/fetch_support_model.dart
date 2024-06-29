// To parse this JSON data, do
//
//     final fetchSupportReponse = fetchSupportReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/domain/entities/fetch_support_entities.dart';

FetchSupportDtos fetchSupportReponseFromJson(String str) =>
    FetchSupportDtos.fromJson(json.decode(str));

String fetchSupportReponseToJson(FetchSupportDtos data) =>
    json.encode(data.toJson());

class FetchSupportDtos extends FetchSupportEntities {
  FetchSupportDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<List<FetchSupportDtos>>? data,
    int? slno,
    required String companyName,
    String? contactPerson,
    String? contactNumber,
    String? place,
    String? problem,
    String? supportStatus,
    dynamic allocatedTo,
    dynamic allocatedOn,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
          slno: slno,
          companyName: companyName,
          contactPerson: contactPerson,
          contactNumber: contactNumber,
          place: place,
          problem: problem,
          supportStatus: supportStatus,
          allocatedTo: allocatedTo,
          allocatedOn: allocatedOn,
        );

  factory FetchSupportDtos.fromJson(Map<String, dynamic> json) =>
      FetchSupportDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        slno: json["Slno"],
        companyName: json["CompanyName"],
        contactPerson: json["ContactPerson"],
        contactNumber: json["ContactNumber"],
        place: json["Place"],
        problem: json["Problem"],
        supportStatus: json["SupportStatus"],
        allocatedTo: json["AllocatedTo"],
        allocatedOn: json["AllocatedOn"],
        data: json["DATA"] == null
            ? []
            : List<List<FetchSupportDtos>>.from(json["DATA"]!.map((x) =>
                List<FetchSupportDtos>.from(
                    x.map((x) => FetchSupportDtos.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "Slno": slno,
        "CompanyName": companyName,
        "ContactPerson": contactPerson,
        "ContactNumber": contactNumber,
        "Place": place,
        "Problem": problem,
        "SupportStatus": supportStatus,
        "AllocatedTo": allocatedTo,
        "AllocatedOn": allocatedOn,
        "DATA": data == null
            ? []
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}
