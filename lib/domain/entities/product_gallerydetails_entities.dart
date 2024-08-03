import '../../data/models/data/product_detail_data.dart';

class ProductDetailEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<ProductDetailData>? data;

  ProductDetailEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
