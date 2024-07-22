import '../../data/models/data/fetch_allonsite_data.dart';

class FetchAllOnsiteEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<FetchAllOnsiteData>? data;

  FetchAllOnsiteEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
