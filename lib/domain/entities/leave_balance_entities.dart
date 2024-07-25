import '../../data/models/data/leave_balance_data.dart';

class LeaveBalanceEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<LeaveBalanceData>? data;

  LeaveBalanceEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
