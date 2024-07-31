import '../../data/models/data/product_typelist_data.dart';

class ProductTypeListEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductTypeListData>? data;

  ProductTypeListEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
