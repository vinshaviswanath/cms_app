import '../../data/models/data/product_list_data.dart';

class ProductListEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductListData>? data;

  ProductListEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
