import 'package:cms/data/data_sources/product_gallery_datasource.dart';
import 'package:cms/data/models/product_gallery_typelist_model.dart';
import 'package:cms/data/models/product_gallerydetails_model.dart';
import 'package:cms/data/models/product_gallerylist_model.dart';
import 'package:cms/data/models/product_listhome.dart';
import 'package:cms/domain/repositories/product_gallery_repository.dart';

class ProductGalleryRepositoryImpl implements ProductGalleryRepository {
  ProductGalleryDatasource productGalleryDatasource;
  ProductGalleryRepositoryImpl(this.productGalleryDatasource);

  @override
  Future<ProductDetailDtos?> productGalleryDetail(int productid) {
    return productGalleryDatasource.productGalleryDetail(productid);
  }

  @override
  Future<ProductListHomeDtos?> productGalleryHome() {
    return productGalleryDatasource.productGalleryHome();
  }

  @override
  Future<ProductListDtos?> productGalleryType(int productid) {
    return productGalleryDatasource.productGalleryType(productid);
  }

  @override
  Future<ProductTypeListDtos?> productGalleryTypeList() {
    return productGalleryDatasource.productGalleryTypeList();
  }
}
