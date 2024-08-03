import 'package:cms/data/models/product_gallery_typelist_model.dart';
import 'package:cms/data/models/product_gallerydetails_model.dart';
import 'package:cms/data/models/product_gallerylist_model.dart';
import 'package:cms/data/models/product_listhome.dart';
import 'package:cms/domain/repositories/product_gallery_repository.dart';
import 'package:flutter/material.dart';

class ProductGalleryProvider with ChangeNotifier {
  final ProductGalleryRepository repository;
  ProductGalleryProvider({required this.repository});

  ProductListDtos? _productList;
  ProductListDtos? get productList => _productList;

  ProductTypeListDtos? _productTypeList;
  ProductTypeListDtos? get ProductTypeList => _productTypeList;

  ProductListHomeDtos? _productListHome;
  ProductListHomeDtos? get ProductListHome => _productListHome;

  ProductDetailDtos? _productDetail;
  ProductDetailDtos? get ProductDetail => _productDetail;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<ProductDetailDtos?> productGalleryDetail(int productid) async {
    try {
      final productdetail = await repository.productGalleryDetail(productid);
      _productDetail = productdetail;
      notifyListeners();
      return productdetail;
    } catch (e) {
      return null;
    }
  }

  Future<ProductListHomeDtos?> productGalleryHome() async {
    try {
      final productlisthome = await repository.productGalleryHome();
      _productListHome = productlisthome;
      notifyListeners();
      return productlisthome;
    } catch (e) {}
    return null;
  }

  Future<ProductListDtos?> productGalleryType(int productid) async {
    _isLoading = true;
    notifyListeners();
    try {
      final productList = await repository.productGalleryType(productid);
      _productList = productList;
      notifyListeners();
      return productList;
    } catch (e) {
      throw (e);
    } finally {
      _isLoading = false;
    }
  }

  Future<ProductTypeListDtos?> productGalleryTypeList() async {
    try {
      final productTypeList = await repository.productGalleryTypeList();
      _productTypeList = productTypeList;
      notifyListeners();
      return _productTypeList;
    } catch (e) {}
    return null;
  }
}
