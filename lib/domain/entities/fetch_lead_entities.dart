import 'package:cms/data/models/data/fetch_lead_data.dart';

class FetchLeadEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<FetchLeadData>? data;

  FetchLeadEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
