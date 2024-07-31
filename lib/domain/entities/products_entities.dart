import '../../data/models/data/product_data.dart';

class ProductEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductData>? data;

  ProductEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
