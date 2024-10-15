import 'package:flutter/material.dart';

import '../../data/models/attendence_approval_model.dart';
import '../../domain/repositories/attendance_approval_repository.dart';
import '../../domain/request/attendance_approval_request.dart';

class AttendanceApprovalProvider extends ChangeNotifier {
  final AttendanceApprovalRepository repository;
  String? _serverMsg;
  String? get serverMessage => _serverMsg;

  AttendanceApprovalProvider({required this.repository});

  Future<AttendanceApprovalDtos?> attendanceApproval(
      AttendanceApprovalRequest approvalRequest) async {
    try {
      final response = await repository.attendanceApproval(approvalRequest);
      _serverMsg = response!.message;
      notifyListeners();
      return response;
    } catch (e) {}
    return null;
  }
}
