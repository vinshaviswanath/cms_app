import 'package:cms/data/models/attendance_list_model.dart';
import 'package:cms/domain/repositories/attendance_list_repository.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AttendanceListProvider with ChangeNotifier {
  final AttendanceListRepository repository;
  AttendanceListProvider({required this.repository});
  AttendanceListDtos? _attendanceList;
  AttendanceListDtos? get attendanceList => _attendanceList;

  Future<AttendanceListDtos?> attendancelist() async {
    try {
      final attendancelist = await repository.attendancelist();
      if (attendancelist != null) {
        attendancelist.data?.sort((a, b) => DateFormat('dd-MMM-yyyy')
            .parse(b.date!)
            .compareTo(DateFormat('dd-MMM-yyyy').parse(a.date!)));
      }

      _attendanceList = attendancelist;
      notifyListeners();
      return attendancelist;
    } catch (e) {
      return null;
    }
  }
}
