import '../../data/models/data/producttype_data.dart';

class ProductTypeEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductTypeData>? data;

  ProductTypeEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
