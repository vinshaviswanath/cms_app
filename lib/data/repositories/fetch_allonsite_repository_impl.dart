import 'package:cms/data/data_sources/fetch_allonsite_datasource.dart';
import 'package:cms/domain/repositories/fetch_allonsite_repository.dart';

import '../models/fetch_allonsite_model.dart';

class FetchAllOnsiteRepositoryImpl implements FetchAllOnsiteRepository {
  final FetchAllOnsiteDatasource datasource;
  FetchAllOnsiteRepositoryImpl(this.datasource);

  Future<FetchALLOnsiteDtos?> fetchallonsite(int page, int pageSize,
      {required String filter}) async {
    try {
      return datasource.fetchallonsite(page, pageSize);
    } catch (e) {
      throw (e);
    }
  }
}
