import '../../data/models/leave_balance_model.dart';

abstract class LeaveBalanceRepository {
  Future<LeaveBalanceDtos?> fetchLeaveBalances();
}
