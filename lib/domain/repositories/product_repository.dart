import '../../data/models/product_model.dart';
import '../../data/models/product_type_model.dart';

abstract class ProductRepository {
  Future<ProductTypeDtos?> fetchProductTypes();
  Future<ProductDtos?> fetchProducts(int productTypeId);
}
