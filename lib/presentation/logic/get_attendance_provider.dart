import 'package:flutter/material.dart';

import '../../data/models/getattendance_model.dart';
import '../../domain/repositories/get_attendance_repository.dart';

class GetAttendanceProvider with ChangeNotifier {
  final GetAttendanceRepository repository;
  GetAttendanceProvider({required this.repository});

  GetAttendanceDtos? _getAttendance;
  GetAttendanceDtos? get getAttendance => _getAttendance;
  DateTime? _todayCheckInTime;
  DateTime? get todayCheckInTime => _todayCheckInTime;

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

  Future<GetAttendanceDtos?> fetchTodayCheckInTime() async {
    final today = DateTime.now();
    final todayString =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    try {
      final fetchattendance =
          await repository.fetchAttendance(todayString, todayString);
      _getAttendance = fetchattendance;
      print("Fetched attendance: $fetchattendance");

      final checkInTimeString = fetchattendance?.data?.first.inTime;
      print("Check-in time string: $checkInTimeString");

      if (checkInTimeString != null && checkInTimeString.isNotEmpty) {
        _todayCheckInTime = DateTime.tryParse(checkInTimeString);
        if (_todayCheckInTime == null) {
          print("Failed to parse check-in time string: $checkInTimeString");
        }
      } else {
        _todayCheckInTime = null;
      }
      print("Parsed check-in time: $_todayCheckInTime");
      notifyListeners();
    } catch (e) {
      print("Error fetching check-in time: $e");
      _todayCheckInTime = null;
      notifyListeners();
    }
    return null;
  }
}
