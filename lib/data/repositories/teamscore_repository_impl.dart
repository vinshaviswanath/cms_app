import 'package:cms/data/data_sources/teamscore_datasource.dart';
import 'package:cms/data/models/teamScore_model.dart';
import 'package:cms/domain/repositories/teamscore_repository.dart';

class TeamScoreRepositoryImpl implements TeamScoreRepository {
  final TeamScoreDatasource datasource;
  TeamScoreRepositoryImpl(this.datasource);
  @override
  Future<TeamScoreDtos?> teamscore() async {
    try {
      return datasource.teamscore();
    } catch (e) {
      return null;
    }
  }
}
