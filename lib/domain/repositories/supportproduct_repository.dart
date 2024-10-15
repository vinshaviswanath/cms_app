import '../../data/models/support_product_model.dart';

abstract class SupportProductRepository {
  Future<SupportProductDtos?> fetchsupportproducts();
}
