import 'package:cms/presentation/logic/fetch_Enquiry_provider.dart';
import 'package:cms/presentation/logic/score_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../data/models/applied_leaves_model.dart';
import '../../../data/models/attendance_list_model.dart';
import '../../../data/models/getattendance_model.dart';
import '../../../data/models/holidays_list_model.dart';
import '../../logic/applied_leaves_provider.dart';
import '../../logic/attendance_list_propvider.dart';
import '../../logic/fetch_allonsite_provider.dart';
import '../../logic/fetch_lead_provider.dart';
import '../../logic/fetch_pendingonsite_provider.dart';
import '../../logic/fetch_support_provider.dart';
import '../../logic/get_attendance_provider.dart';
import '../../logic/holidayslist_provider.dart';
import '../../logic/login_provider.dart';

class CustomBottomBar extends StatefulWidget {
  const CustomBottomBar({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;
  @override
  _CustomBottomBarState createState() => _CustomBottomBarState();
}

class _CustomBottomBarState extends State<CustomBottomBar> {
  int _selectedIndex = 0;

  // void _goTobranch(int index) {
  //   widget.navigationShell.goBranch(index,
  //       initialLocation: index == widget.navigationShell.currentIndex);
  // }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;

      switch (index) {
        case 0:
          context.go('/homepage');
          _fetchHomeData();
          break;
        case 1:
          context.go('/fetchleadenq');
          _fetchLeadData();
          break;
        case 2:
          context.go('/fetchsupport');
          _fetchSupportData();
          break;
        case 3:
          context.go('/fetchonsite');
          _fetchAllOnsiteData();
          break;
        case 4:
          context.go('/attendance');
          _fetchAttendanceData();
          break;
      }
    });
    // _goTobranch(_selectedIndex);
  }

  void _fetchHomeData() {
    Provider.of<FetchPendingOnsiteProvider>(context, listen: false)
        .fetchOnsiteRequests();
    Provider.of<LoginProvider>(context, listen: false).saveUsername();
    Provider.of<GetAttendanceProvider>(context, listen: false)
        .fetchTodayCheckInTime();
    Provider.of<FetchaAllOnsiteProvider>(context, listen: false)
        .fetchallonsite();
    Provider.of<ScoreProvider>(context, listen: false).myscore();
  }

  void _fetchLeadData() {
    Provider.of<FetchLeadProvider>(context, listen: false).fetchLeads();
    Provider.of<FetchEnquiryProvider>(context, listen: false).fetchEnq();
  }

  void _fetchSupportData() {
    Provider.of<FetchSupportProvider>(context, listen: false).fetchSupports();
  }

  void _fetchAllOnsiteData() {
    Provider.of<FetchaAllOnsiteProvider>(context, listen: false)
        .fetchallonsite();
  }

  GetAttendanceDtos? _attendanceDtos;
  HolidaysDtos? _publicholidaysDtos;
  AttendanceListDtos? _attendanceListDtos;
  bool _isLoading = false;
  String? _error;

  DateTime _selectedMonth = DateTime.now();
  AppliedLeavesDtos? _appliedLeavesDtos;

  void _fetchAttendanceData() {
    Provider.of<GetAttendanceProvider>(context, listen: false).holidayCount;
    Provider.of<GetAttendanceProvider>(context, listen: false)
        .countSundaysInMonth(_selectedMonth);
    _fetchAppliedLeaves();
    _fetchHolidays();
    _fetchAttendance();

    _fetchAttendanceList();
    _generateDaysOfMonth();
    _changeMonth(0);
  }

  void _fetchAppliedLeaves() {
    final appliedLeaveProvider =
        Provider.of<AppliedLeaveProvider>(context, listen: false);

    appliedLeaveProvider.appliedleaves().then((casual) {
      setState(() {
        _appliedLeavesDtos = casual;
      });
    });

    appliedLeaveProvider.appliedleaves().then((sick) {
      setState(() {
        _appliedLeavesDtos = sick;
      });
    });

    appliedLeaveProvider.appliedleaves().then((privilage) {
      setState(() {
        _appliedLeavesDtos = privilage;
      });
    });

    appliedLeaveProvider.appliedleaves().then((medical) {
      setState(() {
        _appliedLeavesDtos = medical;
      });
    });
    appliedLeaveProvider.appliedleaves().then((morningHalf) {
      setState(() {
        _appliedLeavesDtos = morningHalf;
      });
    });
    appliedLeaveProvider.appliedleaves().then((NoonHalf) {
      setState(() {
        _appliedLeavesDtos = NoonHalf;
      });
    });
  }

  void _fetchHolidays() {
    Provider.of<HolidaysListProvider>(context, listen: false)
        .fetchHolidays()
        .then((publicholidays) {
      setState(() {
        _publicholidaysDtos = publicholidays;
      });
    });
  }

  void _fetchAttendanceList() {
    final attendanceListProvider =
        Provider.of<AttendanceListProvider>(context, listen: false);
    attendanceListProvider.attendancelist().then((satoff) {
      setState(() {
        _attendanceListDtos = satoff;
      });
    });

    attendanceListProvider.attendancelist().then((wfh) {
      setState(() {
        _attendanceListDtos = wfh;
      });
    });
  }

  List<Map<String, String?>> _generateDaysOfMonth() {
    final daysInMonth =
        DateTime(_selectedMonth.year, _selectedMonth.month + 1, 0).day;
    final List<Map<String, String?>> daysOfMonth = [];
    final publicholidays = _publicholidaysDtos?.data ?? [];
    final saturdayOff = _attendanceListDtos?.data
            ?.where((satoff) => satoff.requestType == "Saturday Off") ??
        [];

    final workfromhome = _attendanceListDtos?.data
            ?.where((wfh) => wfh.requestType == "Work From Home") ??
        [];

    final casual = _appliedLeavesDtos?.data
            ?.where((casualLeave) => casualLeave.leavetype == "Casual Leave") ??
        [];

    final sick = _appliedLeavesDtos?.data
            ?.where((sickLeave) => sickLeave.leavetype == "Sick Leave") ??
        [];

    final medical = _appliedLeavesDtos?.data
            ?.where((medLeave) => medLeave.leavetype == "Medical Leave") ??
        [];

    final privilage = _appliedLeavesDtos?.data
            ?.where((medLeave) => medLeave.leavetype == "Privilege Leave") ??
        [];

    final morningHalf = _appliedLeavesDtos?.data
            ?.where((morningHalf) => morningHalf.leavetype == "morningHalf") ??
        [];

    final noonHalf = _appliedLeavesDtos?.data
            ?.where((noonHalf) => noonHalf.leavetype == "NoonHalf") ??
        [];

    for (int i = 1; i <= daysInMonth; i++) {
      final date = DateTime(_selectedMonth.year, _selectedMonth.month, i);
      final isSunday = date.weekday == DateTime.sunday;

      final isHoliday = publicholidays.any(
          (holiday) => DateFormat('dd-MMM-yyyy').format(date) == holiday.date);
      final isSaturdayOff = saturdayOff.any(
          (satoff) => DateFormat('dd-MMM-yyyy').format(date) == satoff.date);

      final iswfh = workfromhome
          .any((wfh) => DateFormat('dd-MMM-yyyy').format(date) == wfh.date);

      final iscasualLeave = casual.any((casualLeave) {
        final casualLeavestartDate =
            DateFormat('dd-MMM-yyyy').parse(casualLeave.leaveStartDate!);
        final casualLeaveEndDate =
            DateFormat('dd-MMM-yyyy').parse(casualLeave.leaveEndDate!);

        return date.isAfter(casualLeavestartDate.subtract(Duration(days: 1))) &&
            date.isBefore(casualLeaveEndDate.add(Duration(days: 1)));
      });
      final ismorningHalf = morningHalf.any((morningHalf) {
        final morningHalfLeavestartDate =
            DateFormat('dd-MMM-yyyy').parse(morningHalf.leaveStartDate!);
        final morningHalfLeaveendDate =
            DateFormat('dd-MMM-yyyy').parse(morningHalf.leaveEndDate!);

        return date.isAfter(
                morningHalfLeavestartDate.subtract(Duration(days: 1))) &&
            date.isBefore(morningHalfLeaveendDate.add(Duration(days: 1)));
      });

      final isnoonHalf = noonHalf.any((NoonHalf) {
        final noonHalfLeavestartDate =
            DateFormat('dd-MMM-yyyy').parse(NoonHalf.leaveStartDate!);
        final noonHalfLeaveendDate =
            DateFormat('dd-MMM-yyyy').parse(NoonHalf.leaveEndDate!);

        return date
                .isAfter(noonHalfLeavestartDate.subtract(Duration(days: 1))) &&
            date.isBefore(noonHalfLeaveendDate.add(Duration(days: 1)));
      });

      final isSickLeave = sick.any((sickLeave) {
        final sickLeavestartDate =
            DateFormat('dd-MMM-yyyy').parse(sickLeave.leaveStartDate!);
        final sickLeaveendDate =
            DateFormat('dd-MMM-yyyy').parse(sickLeave.leaveEndDate!);

        return date.isAfter(sickLeavestartDate.subtract(Duration(days: 1))) &&
            date.isBefore(sickLeaveendDate.add(Duration(days: 1)));
      });

      final isMedLeave = medical.any((medLeave) {
        final medicalLeaveStartDate =
            DateFormat('dd-MMM-yyyy').parse(medLeave.leaveStartDate!);
        final medicalLeaveEndDate =
            DateFormat('dd-MMM-yyyy').parse(medLeave.leaveEndDate!);

        return date
                .isAfter(medicalLeaveStartDate.subtract(Duration(days: 1))) &&
            date.isBefore(medicalLeaveEndDate.add(Duration(days: 1)));
      });

      final isPrivilageLeave = privilage.any((privLeave) {
        final privilageLeaveStartDate =
            DateFormat('dd-MMM-yyyy').parse(privLeave.leaveStartDate!);
        final privilageLeaveEndDate =
            DateFormat('dd-MMM-yyyy').parse(privLeave.leaveEndDate!);
        return date
                .isAfter(privilageLeaveStartDate.subtract(Duration(days: 1))) &&
            date.isBefore(privilageLeaveEndDate.add(Duration(days: 1)));
      });

      String? leaveType;
      if (iscasualLeave) {
        leaveType = 'Casual Leave';
      } else if (isSickLeave) {
        leaveType = 'Sick Leave';
      } else if (isMedLeave) {
        leaveType = 'Medical Leave';
      } else if (isPrivilageLeave) {
        leaveType = 'Privilege Leave';
      } else if (ismorningHalf) {
        leaveType = 'morningHalf';
      } else if (isnoonHalf) {
        leaveType = 'NoonHalf';
      }

      daysOfMonth.add({
        'date': DateFormat('dd-MMM-yyyy').format(date),
        'intime': null,
        'outtime': null,
        'isHoliday': isSunday
            ? 'Sunday'
            : (isHoliday
                ? 'Holiday'
                : (isSaturdayOff
                    ? 'Saturday Off'
                    : (iswfh ? 'Work From Home' : (leaveType ?? '')))),
      });
    }
    _mergeAttendanceData(daysOfMonth);
    return daysOfMonth;
  }

  List<Map<String, String?>> _mergeAttendanceData(
      List<Map<String, String?>> daysOfMonth) {
    final attendanceprovider =
        Provider.of<GetAttendanceProvider>(context, listen: false);

    if (attendanceprovider.getAttendance != null &&
        attendanceprovider.getAttendance!.data != null) {
      for (var attendance in attendanceprovider.getAttendance!.data!) {
        for (var day in daysOfMonth) {
          if (day['date'] == attendance.date) {
            day['intime'] = attendance.intime;
            day['outtime'] = attendance.outtime;
            break;
          }
        }
      }
    }
    return daysOfMonth;
  }

  Future<void> _fetchAttendance() async {
    final attendanceprovider =
        Provider.of<GetAttendanceProvider>(context, listen: false);

    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final firstDayOfMonth =
          DateTime(_selectedMonth.year, _selectedMonth.month, 1);
      final lastDayOfMonth =
          DateTime(_selectedMonth.year, _selectedMonth.month + 1, 0);

      final response = await attendanceprovider.fetchAttendance(
        DateFormat('yyyy-MM-dd').format(firstDayOfMonth),
        DateFormat('yyyy-MM-dd').format(lastDayOfMonth),
      );

      setState(() {
        _attendanceDtos = response;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _changeMonth(int monthsToAdd) {
    setState(() {
      _selectedMonth =
          DateTime(_selectedMonth.year, _selectedMonth.month + monthsToAdd, 1);
      _fetchAttendance();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Lead/Enq',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.headset_mic_rounded),
            label: 'Support',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_note_sharp),
            label: 'Onsite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_sharp),
            label: 'Attendance',
          ),
        ],
      ),
    );
  }
}
