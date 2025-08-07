import 'package:cms/data/models/attendance_list_model.dart';
import 'package:cms/data/models/data/attendancelist_data.dart';
import 'package:cms/domain/repositories/attendance_list_repository.dart';
import 'package:flutter/material.dart';

class AttendanceListProvider with ChangeNotifier {
  final AttendanceListRepository repository;

  AttendanceListProvider({required this.repository});
  AttendanceListDtos? _lists;
  AttendanceListDtos? get lists => _lists;
  String? _selectedStatus;
  List<AttendanceListData> _attendancelist = [];
  List<AttendanceListData> _filteredattendancelist = [];
  List<AttendanceListData> get filteredAttendancelist =>
      _filteredattendancelist;
  bool _isLoading = false;
  bool get isloading => _isLoading;

  Future<AttendanceListDtos?> attendancelist() async {
    try {
      final listOfAttendance = await repository.attendancelist();

      //print("list provider/${listOfAttendance!.data!.length}");
      if (listOfAttendance != null) {
        _attendancelist = listOfAttendance.data ?? [];
        // listOfAttendance.data?.sort((a, b) => DateFormat('dd-MMM-yyyy')
        //     .parse(b.createdOn!)
        //     .compareTo(DateFormat('dd-MMM-yyyy').parse(a.createdOn!)));

        _applyFilter();
      }
      _lists = listOfAttendance;
      notifyListeners();
      return listOfAttendance;
    } catch (e) {}
    return null;
  }

  List<AttendanceListData> getPunchinMissed() {
    return _attendancelist
        .where((leave) =>
            leave.requestType == "Punching Missed" && leave.date != null)
        .toList();
  }

  List<AttendanceListData> getwfh() {
    return _attendancelist
        .where((leave) => leave.requestType == "Work From Home")
        .toList();
  }

  List<AttendanceListData> getearlyorlate() {
    return _attendancelist
        .where(
            (leave) => leave.requestType == "Early Going / Late Coming Request")
        .toList();
  }

  List<AttendanceListData> getsatoff() {
    return _attendancelist
        .where((leave) => leave.requestType == "Saturday Off")
        .toList();
  }

  List<AttendanceListData> getonsite() {
    return _attendancelist
        .where((leave) => leave.requestType == "Onsite Request")
        .toList();
  }

  void setSelectedStatus(String? status) {
    _selectedStatus = status;
    _applyFilter();
  }

  void _applyFilter() {
    if (_selectedStatus == null || _selectedStatus!.isEmpty) {
      _filteredattendancelist = _attendancelist;
    } else {
      _filteredattendancelist = _attendancelist
          .where((list) =>
              list.status?.toLowerCase() == _selectedStatus!.toLowerCase())
          .toList();
    }
    notifyListeners();
  }
}
