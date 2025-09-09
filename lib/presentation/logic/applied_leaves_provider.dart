import 'package:cms/data/models/applied_leaves_model.dart';
import 'package:cms/data/models/data/applied_leaves_data.dart';
import 'package:cms/domain/repositories/applied_leaves_repository.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppliedLeaveProvider with ChangeNotifier {
  final AppliedLeaveRepository repository;

  AppliedLeaveProvider({required this.repository});
  AppliedLeavesDtos? _leaves;
  AppliedLeavesDtos? get leaves => _leaves;
  String? _selectedStatus;
  List<AppliedLeavesData> _appliedLeaves = [];
  List<AppliedLeavesData> get appliedLeaves => _appliedLeaves;

  List<AppliedLeavesData> _filteredAppliedLeaves = [];
  List<AppliedLeavesData> get filteredAppliedLeaves => _filteredAppliedLeaves;

  Future<AppliedLeavesDtos?> appliedleaves() async {
    try {
      final appliedleaves = await repository.appliedleaves();
      if (appliedleaves != null) {
        _appliedLeaves = appliedleaves.data ?? [];
        _appliedLeaves.sort((a, b) => DateFormat('dd-MMM-yyyy')
            .parse(b.leaveStartDate!)
            .compareTo(DateFormat('dd-MMM-yyyy').parse(a.leaveStartDate!)));

        _applyFilter();
      }
      _leaves = appliedleaves;
      notifyListeners();
      return _leaves;
    } catch (e) {}
    return null;
  }

  List<AppliedLeavesData> getMorningHalfCasual() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Casual Leave" &&
            leave.morningHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getNoonHalfCasual() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Casual Leave" &&
            leave.noonHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getFullDayCasual() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Casual Leave" &&
            leave.morningHalf == "No" &&
            leave.noonHalf == "No" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getMorningHalfSick() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Sick Leave" &&
            leave.morningHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getNoonHalfSick() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Sick Leave" &&
            leave.noonHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getFullDaySick() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Sick Leave" &&
            leave.morningHalf == "No" &&
            leave.noonHalf == "No" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getFullDayprivilege() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Privilege Leave" &&
            leave.morningHalf == "No" &&
            leave.noonHalf == "No" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getMorningprivilege() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Privilege Leave" &&
            leave.morningHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getNoonHalfprivilege() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Privilege Leave" &&
            leave.noonHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getMorningHalfmedical() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Medical Leave" &&
            leave.morningHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getNoonHalfmedical() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Medical Leave" &&
            leave.noonHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getFullDaymedical() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Medical Leave" &&
            leave.morningHalf == "No" &&
            leave.noonHalf == "No" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getMorningHalfMarriage() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Marriage Leave" &&
            leave.morningHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getNoonHalfMarriage() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Marriage Leave" &&
            leave.noonHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getFullDayMarriage() {
    return _appliedLeaves
        .where((leave) =>
            leave.leavetype == "Marriage Leave" &&
            leave.morningHalf == "No" &&
            leave.noonHalf == "No" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getMorningHalfOther() {
    const knownTypes = [
      "Casual Leave",
      "Sick Leave",
      "Privilege Leave",
      "Medical Leave",
      "Marriage Leave",
    ];

    return _appliedLeaves
        .where((leave) =>
            !knownTypes.contains(leave.leavetype) &&
            leave.morningHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getNoonHalfOther() {
    const knownTypes = [
      "Casual Leave",
      "Sick Leave",
      "Privilege Leave",
      "Medical Leave",
      "Marriage Leave",
    ];

    return _appliedLeaves
        .where((leave) =>
            !knownTypes.contains(leave.leavetype) &&
            leave.noonHalf == "Yes" &&
            leave.status != "Rejected")
        .toList();
  }

  List<AppliedLeavesData> getFullDayOther() {
    const knownTypes = [
      "Casual Leave",
      "Sick Leave",
      "Privilege Leave",
      "Medical Leave",
      "Marriage Leave",
    ];

    return _appliedLeaves
        .where((leave) =>
            !knownTypes.contains(leave.leavetype) &&
            leave.morningHalf == "No" &&
            leave.noonHalf == "No" &&
            leave.status != "Rejected")
        .toList();
  }

  void setSelectedStatus(String? status) {
    _selectedStatus = status;
    _applyFilter();
  }

  void _applyFilter() {
    if (_selectedStatus == null || _selectedStatus!.isEmpty) {
      _filteredAppliedLeaves = _appliedLeaves;
    } else {
      _filteredAppliedLeaves = _appliedLeaves
          .where((leave) =>
              leave.status?.toLowerCase() == _selectedStatus!.toLowerCase())
          .toList();
    }
    notifyListeners();
  }
}
