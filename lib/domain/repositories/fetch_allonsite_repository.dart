import '../../data/models/fetch_allonsite_model.dart';

abstract class FetchAllOnsiteRepository {
  Future<FetchALLOnsiteDtos?> fetchallonsite(int page, int pageSize,
      {required String filter});
}
