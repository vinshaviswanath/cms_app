import 'package:cms/domain/repositories/product_repository.dart';
import 'package:flutter/material.dart';

import '../../data/models/product_model.dart';
import '../../data/models/product_type_model.dart';

class ProductProvider with ChangeNotifier {
  final ProductRepository repository;
  ProductProvider({required this.repository});

  ProductTypeDtos? _productTypes;
  ProductTypeDtos? get productType => _productTypes;

  ProductDtos? _products;
  ProductDtos? get products => _products;

  Future<ProductTypeDtos?> fetchProductTypes() async {
    try {
      final product = await repository.fetchProductTypes();
      _productTypes = product;
      notifyListeners();
      return product;
    } catch (e) {}
    return null;
  }

  Future<ProductDtos?> fetchProducts(int productTypeId) async {
    try {
      final product = await repository.fetchProducts(productTypeId);
      _products = product;
      notifyListeners();
      return product;
    } catch (e) {
      return null;
    }
  }
}
