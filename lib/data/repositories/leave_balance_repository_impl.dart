import 'package:cms/data/data_sources/leave_balance_datasource.dart';
import 'package:cms/data/models/leave_balance_model.dart';
import 'package:cms/domain/repositories/leave_balance_repository.dart';

class LeaveBalanceRepositoryImpl implements LeaveBalanceRepository {
  final LeaveBalanceDatasource datasource;
  LeaveBalanceRepositoryImpl(this.datasource);

  @override
  Future<LeaveBalanceDtos?> fetchLeaveBalances() async {
    try {
      return datasource.fetchLeaveBalances();
    } catch (e) {
      throw (e);
    }
  }
}
