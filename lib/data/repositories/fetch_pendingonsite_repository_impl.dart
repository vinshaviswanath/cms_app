import '../../domain/repositories/fetch_pendingonsite_repositories.dart';
import '../data_sources/fetch_pendingonsite_datasource.dart';
import '../models/fetch_pendingonsite_model.dart';

class FetchPendingOnsiteRepositoryImpl implements FetchPendingOnsiteRepository {
  final FetchPendingOnsiteDatasource datasource;
  FetchPendingOnsiteRepositoryImpl(this.datasource);
  @override
  Future<FetchPendingOnsiteDtos?> fetchOnsiteRequests(
      int page, int pageSize) async {
    try {
      return datasource.fetchOnsiteRequests(page, pageSize);
    } catch (e) {
      throw (e);
    }
  }
}
