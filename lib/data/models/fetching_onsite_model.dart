import 'dart:convert';

import 'package:cms/domain/entities/fetch_onsite_entities.dart';

FetchOnsiteDtos fetchingPendingOnsiteResponseFromJson(String str) =>
    FetchOnsiteDtos.fromJson(json.decode(str));

String fetchingPendingOnsiteResponseToJson(FetchOnsiteDtos data) =>
    json.encode(data.toJson());

class FetchOnsiteDtos extends FetchOnsiteEntities {
  FetchOnsiteDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<List<FetchOnsiteDtos>>? data,
    int? Id,
    String? date,
    String? time,
    String? visitType,
    required String customerName,
    String? address,
    String? place,
    String? contactPerson,
    String? contactNumber,
    String? remarks,
    String? siteStatus,
    String? allocatedBy,
    String? allocatedOn,
    String? allocatedExe,
  }) : super(
            type: type,
            status: status,
            id: id,
            message: message,
            data: data,
            Id: Id,
            date: date,
            time: time,
            visitType: visitType,
            customerName: customerName,
            address: address,
            place: place,
            contactNumber: contactNumber,
            contactPerson: contactPerson,
            remarks: remarks,
            siteStatus: siteStatus,
            allocatedBy: allocatedBy,
            allocatedOn: allocatedOn);

  factory FetchOnsiteDtos.fromJson(Map<String, dynamic> json) =>
      FetchOnsiteDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        Id: json["ID"],
        date: json["Date"],
        time: json["time"],
        visitType: json["VisitType"],
        customerName: json["CustomerName"],
        address: json["Address"],
        place: json["Place"],
        contactPerson: json["ContactPerson"],
        contactNumber: json["ContactNumber"],
        remarks: json["Remarks"],
        siteStatus: json["SiteStatus"],
        allocatedBy: json["AllocatedBy"],
        allocatedOn: json["AllocatedOn"],
        allocatedExe: json["AllocatedExe"],
        data: json["DATA"] == null
            ? []
            : List<List<FetchOnsiteDtos>>.from(json["DATA"]!.map((x) =>
                List<FetchOnsiteDtos>.from(
                    x.map((x) => FetchOnsiteDtos.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "id": id,
        "Message": message,
        "Id": Id,
        "Date": date,
        "time": time,
        "VisitType": visitType,
        "CustomerName": customerName,
        "Address": address,
        "Place": place,
        "ContactPerson": contactPerson,
        "ContactNumber": contactNumber,
        "Remarks": remarks,
        "SiteStatus": siteStatus,
        "AllocatedBy": allocatedBy,
        "AllocatedOn": allocatedOn,
        "AllocatedExe": allocatedExe,
        "DATA": data == null
            ? []
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}
