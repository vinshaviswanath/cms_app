import 'package:cms/data/models/applied_leaves_model.dart';
import 'package:cms/domain/repositories/applied_leaves_repository.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppliedLeaveProvider with ChangeNotifier {
  final AppliedLeaveRepository repository;

  AppliedLeaveProvider({required this.repository});
  AppliedLeavesDtos? _leaves;
  AppliedLeavesDtos? get leaves => _leaves;

  Future<AppliedLeavesDtos?> appliedleaves() async {
    try {
      final appliedleaves = await repository.appliedleaves();
      if (appliedleaves != null) {
        appliedleaves.data?.sort((a, b) => DateFormat('dd-MMM-yyyy')
            .parse(b.leaveStartDate!)
            .compareTo(DateFormat('dd-MMM-yyyy').parse(a.leaveStartDate!)));
      }
      _leaves = appliedleaves;
      notifyListeners();
      return appliedleaves;
    } catch (e) {}
    return null;
  }
}
