import 'package:cms/data/models/data/fetch_support_data.dart';

class FetchSupportEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<FetchsupportData>? fetchSupportdata;

  FetchSupportEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.fetchSupportdata,
  });
}
