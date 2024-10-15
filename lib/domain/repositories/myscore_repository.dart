import '../../data/models/myScore_model.dart';

abstract class MyScoreRepository {
  Future<MyscorDtos?> myscore();
}
