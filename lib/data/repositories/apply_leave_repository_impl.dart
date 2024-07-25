import 'package:cms/data/data_sources/apply_leave_datasource.dart';
import 'package:cms/data/models/apply_leaves_model.dart';
import 'package:cms/domain/repositories/apply_leave_repository.dart';
import 'package:cms/domain/request/apply_leave_request.dart';

class ApplyLeaveRepositoryImpl implements ApplyLeaveRepository {
  ApplyLeaveDatasource applyLeaveDatasource;
  ApplyLeaveRepositoryImpl(this.applyLeaveDatasource);

  Future<ApplyLeaveDtos?> leaveapply(ApplyLeaveRequest applyLeaveRequest) {
    return applyLeaveDatasource.leaveapply(applyLeaveRequest);
  }
}
