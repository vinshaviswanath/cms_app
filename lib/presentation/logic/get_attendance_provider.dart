import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/models/data/getattendance_data.dart';
import '../../data/models/getattendance_model.dart';
import '../../domain/repositories/get_attendance_repository.dart';

class GetAttendanceProvider with ChangeNotifier {
  final GetAttendanceRepository repository;
  GetAttendanceProvider({required this.repository});

  GetAttendanceDtos? _getAttendance;
  GetAttendanceDtos? get getAttendance => _getAttendance;
  DateTime? _todayCheckInTime;
  DateTime? get todayCheckInTime => _todayCheckInTime;

  int _holidayCount = 0;
  int get holidayCount => _holidayCount;

  int _sunday = 0;
  int get sunday => _sunday;
  int _saturday = 0;
  int get saturday => _saturday;

  int _absent = 0;
  int get absent => _absent;

  Future<GetAttendanceDtos?> fetchAttendance(
      String fromDate, String toDate) async {
    try {
      final fetchattendance =
          await repository.fetchAttendance(fromDate, toDate);
      print("from date... $fromDate");
      print("todate........$toDate");
      print("fetch attendance.......................${fetchattendance}");
      _getAttendance = fetchattendance;
      notifyListeners();
      return fetchattendance;
    } catch (e) {
      throw (e);
    }
  }

  Future<GetAttendanceDtos?> fetchAttendances(
      String fromDate, String toDate) async {
    try {
      final fetchattendance =
          await repository.fetchAttendance(fromDate, toDate);
      print("fetch attendance.......................${fetchattendance}");
      _getAttendance = fetchattendance;
      notifyListeners();
      return fetchattendance;
    } catch (e) {
      throw (e);
    }
  }

  int fetchHolidayCount() {
    int holidayCount = 0;

    if (_getAttendance == null || _getAttendance?.data == null) {
      return 0;
    }

    for (var attendance in _getAttendance!.data!) {
      if (attendance.Holiday != null && attendance.Holiday!.isNotEmpty) {
        holidayCount++;
      }
    }

    return holidayCount;
  }

  int fetchLateCount() {
    int LateCount = 0;

    if (_getAttendance == null || _getAttendance?.data == null) {
      return 0;
    }

    for (var attendance in _getAttendance!.data!) {
      if (attendance.LateIn != null && attendance.LateIn!.isNotEmpty) {
        LateCount++;
      }
    }

    return LateCount;
  }

  int fetchLeaveCount() {
    int leaveCount = 0;
    if (_getAttendance == null || _getAttendance?.data == null) {
      return 0;
    }

    for (var attendance in _getAttendance!.data!) {
      if (attendance.LeaveStatus != null && attendance.LeaveStatus == 'Leave') {
        leaveCount++;
      }
    }
    return leaveCount;
  }

  int countSundaysInMonth(DateTime selectedMonth) {
    int countSunday = 0;

    int daysInMonth =
        DateTime(selectedMonth.year, selectedMonth.month + 1, 0).day;

    for (int day = 1; day <= daysInMonth; day++) {
      DateTime date = DateTime(selectedMonth.year, selectedMonth.month, day);
      if (date.weekday == DateTime.sunday) {
        countSunday++;
      }
    }
    _sunday = countSunday;
    return countSunday;
  }

  int countSaturdaysInMonth(DateTime selectedMonth) {
    int countSaturday = 0;

    int daysInMonth =
        DateTime(selectedMonth.year, selectedMonth.month + 1, 0).day;

    for (int day = 1; day <= daysInMonth; day++) {
      DateTime date = DateTime(selectedMonth.year, selectedMonth.month, day);
      if (date.weekday == DateTime.saturday) {
        countSaturday++;
      }
    }
    int saturdayOffCount = countSaturdayOff();

    _saturday = countSaturday - saturdayOffCount;

    return _saturday;
  }

  int countTotalDaysInMonth(DateTime selectedMonth) {
    int daysInMonth =
        DateTime(selectedMonth.year, selectedMonth.month + 1, 0).day;

    return daysInMonth;
  }

  void calculateAbsentDays(DateTime selectedMonth) {
    int totalDaysInMonth = countTotalDaysInMonth(selectedMonth);
    int saturdaysInMonth = countSaturdaysInMonth(selectedMonth);
    int sundaysInMonth = countSundaysInMonth(selectedMonth);
    int leaveCount = fetchLeaveCount();
    int holidayCount = fetchHolidayCount();
    int checkincount = fetcPresentCount();
    int saturdayOffCount = countSaturdayOff();

    _absent = totalDaysInMonth -
        (saturdaysInMonth +
            sundaysInMonth +
            leaveCount +
            holidayCount +
            checkincount +
            saturdayOffCount);

    notifyListeners();
  }

  int fetchearlyOutCount() {
    int EarlyOutCount = 0;

    if (_getAttendance == null || _getAttendance?.data == null) {
      return 0;
    }

    for (var attendance in _getAttendance!.data!) {
      if (attendance.EarlyOut != null && attendance.EarlyOut!.isNotEmpty) {
        EarlyOutCount++;
      }
    }

    return EarlyOutCount;
  }

  int fetcPresentCount() {
    int presentCount = 0;

    if (_getAttendance == null || _getAttendance?.data == null) {
      return 0;
    }
    for (var attendance in _getAttendance!.data!) {
      if (attendance.intime != null) {
        presentCount++;
      }
    }

    return presentCount;
  }

  int countOnsiteRequest() {
    int onsiteRequestCount = 0;

    if (_getAttendance == null || _getAttendance?.data == null) {
      return 0;
    }

    for (var attendance in _getAttendance!.data!) {
      if (attendance.attType == TType.ONSITE_REQUEST) {
        onsiteRequestCount++;
      }
    }

    return onsiteRequestCount;
  }

  int countSaturdayOff() {
    int saturdayOffCount = 0;

    if (_getAttendance == null || _getAttendance?.data == null) {
      return 0;
    }

    for (var attendance in _getAttendance!.data!) {
      if (attendance.attType == TType.SATURDAY_OFF) {
        saturdayOffCount++;
      }
    }

    return saturdayOffCount;
  }

  int workFromHomeCount() {
    int workFromHomeCount = 0;

    if (_getAttendance == null || _getAttendance?.data == null) {
      return 0;
    }

    for (var attendance in _getAttendance!.data!) {
      if (attendance.attType == TType.WORK_FROM_HOME) {
        workFromHomeCount++;
      }
    }

    return workFromHomeCount;
  }

  Future<GetAttendanceDtos?> fetchTodayCheckInTime() async {
    final today = DateTime.now();
    final todayString =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    print("today ... ${todayString}");
    try {
      final fetchattendance =
          await repository.fetchAttendance(todayString, todayString);
      _getAttendance = fetchattendance;
      print("Fetched attendance: $fetchattendance");
      final checkInTimeString = fetchattendance?.data?.first.intime;
      print("Check-in time string: $checkInTimeString");

      if (checkInTimeString != null && checkInTimeString.isNotEmpty) {
        final format = DateFormat("h:mma");
        _todayCheckInTime = format.parse(checkInTimeString);

        print("Parsed check-in time: $_todayCheckInTime");
      } else {
        _todayCheckInTime = null;
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching check-in time: $e");
      _todayCheckInTime = null;
      notifyListeners();
    }
    return null;
  }
}
