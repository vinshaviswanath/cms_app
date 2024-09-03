import 'package:cms/data/models/myScore_model.dart';
import 'package:cms/data/models/teamScore_model.dart';
import 'package:cms/domain/repositories/myscore_repository.dart';
import 'package:cms/domain/repositories/teamscore_repository.dart';
import 'package:flutter/material.dart';

class ScoreProvider with ChangeNotifier {
  final MyScoreRepository myScoreRepository;
  ScoreProvider(
      {required this.myScoreRepository, required this.teamScoreRepository});
  final TeamScoreRepository teamScoreRepository;

  MyscorDtos? _myscores;
  MyscorDtos? get myscores => _myscores;

  TeamScoreDtos? _teamscores;
  TeamScoreDtos? get teamscores => _teamscores;

  Future<MyscorDtos?> myscore() async {
    try {
      final myscore = await myScoreRepository.myscore();
      _myscores = myscore;
      notifyListeners();
      return myscore;
    } catch (e) {
      return null;
    }
  }

  Future<TeamScoreDtos?> teamscore() async {
    try {
      final teamscore = await teamScoreRepository.teamscore();
      _teamscores = teamscore;
      notifyListeners();
      return teamscore;
    } catch (e) {
      return null;
    }
  }
}
