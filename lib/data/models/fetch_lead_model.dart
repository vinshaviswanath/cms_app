// To parse this JSON data, do
//
//     final fetchLeadReponse = fetchLeadReponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/domain/entities/fetch_lead_entities.dart';

FetchLeadDtos fetchLeadReponseFromJson(String str) =>
    FetchLeadDtos.fromJson(json.decode(str));

String fetchLeadReponseToJson(FetchLeadDtos data) => json.encode(data.toJson());

class FetchLeadDtos extends FetchLeadEntities {
  FetchLeadDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<List<FetchLeadDtos>>? data,
    int? slno,
    required String companyName,
    String? contactPerson,
    String? contactNo,
    String? place,
    int? productTypeId,
    int? productId,
    String? leadStatus,
    dynamic allocatedTo,
    dynamic allocatedOn,
    dynamic remarks,
    String? createdOn,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
          slno: slno,
          companyName: companyName,
          contactPerson: contactPerson,
          contactNo: contactNo,
          place: place,
          productTypeId: productTypeId,
          productId: productId,
          leadStatus: leadStatus,
          allocatedTo: allocatedTo,
          allocatedOn: allocatedOn,
          remarks: remarks,
          createdOn: createdOn,
        );

  factory FetchLeadDtos.fromJson(Map<String, dynamic> json) => FetchLeadDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        slno: json["Slno"],
        companyName: json["CompanyName"],
        contactPerson: json["ContactPerson"],
        contactNo: json["ContactNo"],
        place: json["Place"],
        productTypeId: json["ProductTypeID"],
        productId: json["ProductID"],
        leadStatus: json["LeadStatus"],
        allocatedTo: json["AllocatedTo"],
        allocatedOn: json["AllocatedOn"],
        createdOn: json["CreatedOn"],
        data: json["DATA"] == null
            ? []
            : List<List<FetchLeadDtos>>.from(json["DATA"]!.map((x) =>
                List<FetchLeadDtos>.from(
                    x.map((x) => FetchLeadDtos.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "Slno": slno,
        "CompanyName": companyName,
        "ContactPerson": contactPerson,
        "ContactNo": contactNo,
        "Place": place,
        "ProductTypeID": productTypeId,
        "ProductID": productId,
        "LeadStatus": leadStatus,
        "AllocatedTo": allocatedTo,
        "AllocatedOn": allocatedOn,
        "Remarks": remarks,
        "CreatedOn": createdOn,
        "DATA": data == null
            ? []
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}
