import 'package:cms/data/data_sources/attendance_approval_datasource.dart';
import 'package:cms/data/models/attendence_approval_model.dart';
import 'package:cms/domain/repositories/attendance_approval_repository.dart';
import 'package:cms/domain/request/attendance_approval_request.dart';

class AttendanceApprovalRepositoryImpl implements AttendanceApprovalRepository {
  final AttendanceApprovalDatasource datasource;
  AttendanceApprovalRepositoryImpl(this.datasource);
  @override
  Future<AttendanceApprovalDtos?> attendanceApproval(
      AttendanceApprovalRequest approvalRequest) {
    return datasource.attendanceApproval(approvalRequest);
  }
}
