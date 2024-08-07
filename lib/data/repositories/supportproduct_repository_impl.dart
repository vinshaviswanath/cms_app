import 'package:cms/data/data_sources/supportproduct_datasource.dart';
import 'package:cms/data/models/support_product_model.dart';
import 'package:cms/domain/repositories/supportproduct_repository.dart';

class SupportProductRepositoryImpl implements SupportProductRepository {
  final SupportProductDatasource datasource;
  SupportProductRepositoryImpl(this.datasource);

  @override
  Future<SupportProductDtos?> fetchsupportproducts() {
    try {
      return datasource.fetchsupportproducts();
    } catch (e) {
      throw (e);
    }
  }
}
