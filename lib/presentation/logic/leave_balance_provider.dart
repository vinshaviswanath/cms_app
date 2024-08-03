import 'package:cms/data/models/leave_balance_model.dart';
import 'package:cms/domain/repositories/leave_balance_repository.dart';
import 'package:flutter/material.dart';

class LeaveBalanceProvider with ChangeNotifier {
  final LeaveBalanceRepository repository;
  LeaveBalanceProvider({required this.repository});

  LeaveBalanceDtos? _leaveBalance;
  LeaveBalanceDtos? get leaveBalance => _leaveBalance;

  Future<LeaveBalanceDtos?> fetchLeaveBalances() async {
    try {
      final leavebalance = await repository.fetchLeaveBalances();
      _leaveBalance = leavebalance;
      notifyListeners();
      return leavebalance;
    } catch (e) {
      throw (e);
    }
  }
}
