import 'package:flutter/material.dart';

import '../../data/models/getattendance_model.dart';
import '../../domain/repositories/get_attendance_repository.dart';

class GetAttendanceProvider with ChangeNotifier {
  final GetAttendanceRepository repository;
  GetAttendanceProvider({required this.repository});

  GetAttendanceDtos? _getAttendance;
  GetAttendanceDtos? get getAttendance => _getAttendance;

  Future<GetAttendanceDtos?> fetchAttendance(
      String fromDate, String toDate) async {
    try {
      final fetchattendance =
          await repository.fetchAttendance(fromDate, toDate);
      _getAttendance = fetchattendance;
      notifyListeners();
      return fetchattendance;
    } catch (e) {
      throw (e);
    }
  }

  // Future<GetAttendanceData> fetchAttendanceForDate(String date) async {
  //   try {
  //     final fetchattendance = await repository.fetchAttendance(date, date);
  //     _getAttendance = fetchattendance;
  //     notifyListeners();
  //     return fetchattendance;
  //   } catch (e) {
  //     throw (e);
  //   }
  // }
}
