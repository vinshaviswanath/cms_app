import 'package:cms/data/models/support_product_model.dart';
import 'package:cms/domain/repositories/supportproduct_repository.dart';
import 'package:flutter/material.dart';

class SupportProductProvider with ChangeNotifier {
  final SupportProductRepository repository;
  SupportProductProvider({required this.repository});

  SupportProductDtos? _supportProduct;
  SupportProductDtos? get supportProduct => _supportProduct;

  Future<SupportProductDtos?> fetchsupportproducts() async {
    try {
      final supportproduct = await repository.fetchsupportproducts();
      _supportProduct = supportproduct;
      notifyListeners();
      return supportproduct;
    } catch (e) {
      throw (e);
    }
  }
}
