import '../../data/models/data/holidayslist_data.dart';

class HolidaysListEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<HolidaysListData>? data;

  HolidaysListEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
