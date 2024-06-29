import 'package:cms/data/data_sources/fetch_support_datasource.dart';
import 'package:cms/domain/entities/fetch_support_entities.dart';
import 'package:cms/domain/repositories/fetch_support_repository.dart';

class FetchSupportRepositoryImpl implements FetchSupportRepository {
  FetchSupportDatasource fetchSupportDatasource;
  FetchSupportRepositoryImpl(this.fetchSupportDatasource);

  @override
  Future<List<FetchSupportEntities>> fetchSupports(int page, int pageSize) {
    return fetchSupportDatasource.fetchSupports(page, pageSize);
  }
}
