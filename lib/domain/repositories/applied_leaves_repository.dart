import '../../data/models/applied_leaves_model.dart';

abstract class AppliedLeaveRepository {
  Future<AppliedLeavesDtos?> appliedleaves();
}
