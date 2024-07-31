import '../../data/models/product_gallery_typelist_model.dart';
import '../../data/models/product_gallerydetails_model.dart';
import '../../data/models/product_gallerylist_model.dart';
import '../../data/models/product_listhome.dart';

abstract class ProductGalleryRepository {
  Future<ProductTypeListDtos?> productGalleryTypeList();

  Future<ProductListHomeDtos?> productGalleryHome();
  Future<ProductListDtos?> productGalleryType(int productid);
  Future<ProductDetailDtos?> productGalleryDetail(int productid);
}
