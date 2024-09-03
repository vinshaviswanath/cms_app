import 'package:cms/data/data_sources/myscore_datasource.dart';
import 'package:cms/data/models/myScore_model.dart';
import 'package:cms/domain/repositories/myscore_repository.dart';

class MyScoreRepositoryImpl implements MyScoreRepository {
  final MyScoreDatasource datasource;
  MyScoreRepositoryImpl(this.datasource);
  @override
  Future<MyscorDtos?> myscore() async {
    try {
      return datasource.myscore();
    } catch (e) {
      return null;
    }
  }
}
