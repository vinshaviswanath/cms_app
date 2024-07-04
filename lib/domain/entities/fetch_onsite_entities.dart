import 'package:cms/data/models/fetching_onsite_model.dart';

class FetchOnsiteEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<FetchOnsiteDtos>>? data;
  int? Id;
  String? date;
  String? time;
  String? visitType;
  String customerName;
  String? address;
  String? place;
  String? contactPerson;
  String? contactNumber;
  String? remarks;
  String? siteStatus;
  String? allocatedBy;
  String? allocatedOn;
  String? allocatedExe;

  FetchOnsiteEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
    this.Id,
    this.date,
    this.time,
    this.visitType,
    required this.customerName,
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
}
