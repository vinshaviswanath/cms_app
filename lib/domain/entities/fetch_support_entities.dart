import 'package:cms/data/models/fetch_support_model.dart';

class FetchSupportEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<FetchSupportDtos>>? data;
  int? slno;
  String companyName;
  String? contactPerson;
  String? contactNumber;
  String? place;
  String? problem;
  String? supportStatus;
  dynamic allocatedTo;
  dynamic allocatedOn;

  FetchSupportEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
    this.slno,
    required this.companyName,
    this.contactPerson,
    this.contactNumber,
    this.place,
    this.problem,
    this.supportStatus,
    this.allocatedOn,
    this.allocatedTo,
  });
}
