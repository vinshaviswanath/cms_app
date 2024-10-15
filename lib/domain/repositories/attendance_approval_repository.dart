import '../../data/models/attendence_approval_model.dart';
import '../request/attendance_approval_request.dart';

abstract class AttendanceApprovalRepository {
  Future<AttendanceApprovalDtos?> attendanceApproval(
      AttendanceApprovalRequest approvalRequest);
}
