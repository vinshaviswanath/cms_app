import 'package:cms/data/models/fetch_support_model.dart';

abstract class FetchSupportRepository {
  Future<FetchSupportDtos?> fetchSupports(int page, int pageSize,
      {required String filter});
}
