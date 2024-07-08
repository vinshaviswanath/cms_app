import 'package:cms/domain/entities/fetch_onsite_entities.dart';

abstract class FetchOnsiteRepository {
  Future<List<FetchOnsiteEntities>> fetchOnsiteRequests(int page, int pageSize);
}
