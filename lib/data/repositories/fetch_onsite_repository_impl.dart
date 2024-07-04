import 'package:cms/data/data_sources/fetch_onsite_datasource.dart';
import 'package:cms/domain/entities/fetch_onsite_entities.dart';
import 'package:cms/domain/repositories/fetch_onsite_repositories.dart';

class FetchOnsiteRepositoryImpl implements FetchOnsiteRepository {
  FetchOnsiteDatasource fetchOnsiteDatasource;
  FetchOnsiteRepositoryImpl(this.fetchOnsiteDatasource);

  @override
  Future<List<FetchOnsiteEntities>> fetchOnsiteRequests(
      int page, int pageSize) {
    return fetchOnsiteDatasource.fetchOnsiteRequests(page, pageSize);
  }
}
