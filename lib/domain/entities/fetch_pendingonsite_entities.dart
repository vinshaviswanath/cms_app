import 'package:cms/data/models/data/fetch_pendingonsite_data.dart';

class FetchPendingOnsiteEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<FetchPendingOnsiteData>? fetchPendingonsitedata;

  FetchPendingOnsiteEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.fetchPendingonsitedata,
  });
}
