import '../../data/models/teamScore_model.dart';

abstract class TeamScoreRepository {
  Future<TeamScoreDtos?> teamscore();
}
