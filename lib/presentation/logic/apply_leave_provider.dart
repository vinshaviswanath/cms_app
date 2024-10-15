import 'package:cms/domain/repositories/apply_leave_repository.dart';
import 'package:cms/domain/request/apply_leave_request.dart';
import 'package:flutter/material.dart';

import '../../data/models/apply_leaves_model.dart';

class ApplyLeaveProvider extends ChangeNotifier {
  final ApplyLeaveRepository repository;
  ApplyLeaveProvider({required this.repository});

  Future<ApplyLeaveDtos?> leaveapply(
      ApplyLeaveRequest applyLeaveRequest) async {
    try {
      final response = await repository.leaveapply(applyLeaveRequest);

      notifyListeners();
      return response;
    } catch (e) {}
    return null;
  }
}
