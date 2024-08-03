import '../../data/models/fetch_pendingonsite_model.dart';

abstract class FetchPendingOnsiteRepository {
  Future<FetchPendingOnsiteDtos?> fetchOnsiteRequests(int page, int pageSize);
}
