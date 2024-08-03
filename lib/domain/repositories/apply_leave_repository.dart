import '../../data/models/apply_leaves_model.dart';
import '../request/apply_leave_request.dart';

abstract class ApplyLeaveRepository {
  Future<ApplyLeaveDtos?> leaveapply(ApplyLeaveRequest applyLeaveRequest);
}
