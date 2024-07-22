import 'package:cms/data/models/fetch_lead_model.dart';

class FetchLeadEntities {
  int? slno;
  String companyName;
  String? contactPerson;
  String? contactNo;
  String? place;
  String? leadStatus;
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<FetchLeadDtos>>? data;
  int? productTypeId;
  dynamic allocatedTo;
  int? productId;
  dynamic allocatedOn;
  dynamic remarks;
  String? createdOn;

  FetchLeadEntities({
    this.slno,
    required this.companyName,
    this.contactPerson,
    this.contactNo,
    this.place,
    this.leadStatus,
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
    this.productTypeId,
    this.productId,
    this.allocatedTo,
    this.allocatedOn,
    this.remarks,
    this.createdOn,
    String? contactNumber,
    String? problem,
    String? supportStatus,
  });
}
