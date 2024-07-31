import 'package:cms/data/data_sources/products_datasource.dart';
import 'package:cms/data/models/product_model.dart';
import 'package:cms/data/models/product_type_model.dart';

import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductDatasource productDatasource;
  ProductRepositoryImpl(this.productDatasource);

  @override
  Future<ProductTypeDtos?> fetchProductTypes() {
    return productDatasource.fetchProductTypes();
  }

  @override
  Future<ProductDtos?> fetchProducts(int productTypeId) {
    return productDatasource.fetchProducts(productTypeId);
  }
}
