import 'package:cms/domain/entities/fetch_support_entities.dart';

abstract class FetchSupportRepository {
  Future<List<FetchSupportEntities>> fetchSupports(int page, int pageSize);
}
