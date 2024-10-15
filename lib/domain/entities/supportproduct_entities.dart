import '../../data/models/data/support_product_data.dart';

class SupportProductEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<SupportProductData>? data;

  SupportProductEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
