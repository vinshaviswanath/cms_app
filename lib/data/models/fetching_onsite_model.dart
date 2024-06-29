
import 'dart:convert';

FetchingPendingOnsiteResponse fetchingPendingOnsiteResponseFromJson(String str) => FetchingPendingOnsiteResponse.fromJson(json.decode(str));

String fetchingPendingOnsiteResponseToJson(FetchingPendingOnsiteResponse data) => json.encode(data.toJson());

class FetchingPendingOnsiteResponse {
  D? d;

  FetchingPendingOnsiteResponse({
    this.d,
  });

  factory FetchingPendingOnsiteResponse.fromJson(Map<String, dynamic> json) => FetchingPendingOnsiteResponse(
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
    data: json["DATA"] == null ? [] : List<List<Datum>>.from(json["DATA"]!.map((x) => List<Datum>.from(x.map((x) => Datum.fromJson(x))))),
  );

  Map<String, dynamic> toJson() => {
    "__type": type,
    "Status": status,
    "ID": id,
    "Message": message,
    "DATA": data == null ? [] : List<dynamic>.from(data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
  };
}

class Datum {
  int? id;
  String? date;
  String? time;
  String? visitType;
  String? customerName;
  String? address;
  String? place;
  String? contactPerson;
  String? contactNumber;
  String? remarks;
  String? siteStatus;
  String? allocatedBy;
  String? allocatedOn;
  String? allocatedExe;

  Datum({
    this.id,
    this.date,
    this.time,
    this.visitType,
    this.customerName,
    this.address,
    this.place,
    this.contactPerson,
    this.contactNumber,
    this.remarks,
    this.siteStatus,
    this.allocatedBy,
    this.allocatedOn,
    this.allocatedExe,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["ID"],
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
  );

  Map<String, dynamic> toJson() => {
    "ID": id,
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
  };
}
