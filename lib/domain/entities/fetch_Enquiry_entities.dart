import 'package:cms/data/models/data/fetch_enquiry_data.dart';

class FetchEnquiryEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<FetchEnquiryData>? data;

  FetchEnquiryEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
