import 'package:cms/data/data_sources/fetch_support_datasource.dart';
import 'package:cms/data/models/fetch_support_model.dart';
import 'package:cms/domain/repositories/fetch_support_repository.dart';

class FetchSupportRepositoryImpl implements FetchSupportRepository {
  final FetchSupportDatasource datasource;

  FetchSupportRepositoryImpl(this.datasource);

  @override
  Future<FetchSupportDtos?> fetchSupports(int page, int pageSize,
      {String? filter}) async {
    try {
      return datasource.fetchSupports(
        page,
        pageSize,
      );
    } catch (e) {
      throw (e);
    }
  }
}
