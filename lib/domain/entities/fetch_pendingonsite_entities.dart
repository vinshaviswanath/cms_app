import 'package:cms/data/models/data/fetch_allonsite_data.dart';

class FetchPendingOnsiteEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<FetchAllOnsiteData>? data;

  FetchPendingOnsiteEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
