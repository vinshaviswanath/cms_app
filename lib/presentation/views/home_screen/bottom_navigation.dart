import 'package:cms/presentation/logic/fetch_Enquiry_provider.dart';
import 'package:cms/presentation/logic/score_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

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
  void _fetchAttendanceData() {
    _initializeData();
  }

  void _initializeData() {
    Provider.of<GetAttendanceProvider>(context, listen: false).holidayCount;
    Provider.of<GetAttendanceProvider>(context, listen: false)
        .countSundaysInMonth(_selectedMonth);
    Provider.of<AppliedLeaveProvider>(context, listen: false).appliedleaves();

    _fetchHolidays();
    _fetchAttendance();

    _fetchAttendanceList();
    _changeMonth(0);
    _leavescontainer();
  }

  void _leavescontainer() {
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getFullDayCasual();

    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getMorningHalfCasual();

    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getNoonHalfCasual();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getFullDayprivilege();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getNoonHalfprivilege();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getMorningprivilege();

    Provider.of<AppliedLeaveProvider>(context, listen: false).getFullDaySick();

    Provider.of<AppliedLeaveProvider>(context, listen: false).getNoonHalfSick();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getMorningHalfSick();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getFullDaymedical();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getMorningHalfmedical();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getNoonHalfmedical();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getNoonHalfMarriage();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getMorningHalfMarriage();
    Provider.of<AppliedLeaveProvider>(context, listen: false)
        .getFullDayMarriage();
    Provider.of<AttendanceListProvider>(context, listen: false)
        .getPunchinMissed();
    Provider.of<AttendanceListProvider>(context, listen: false).getwfh();
    Provider.of<AttendanceListProvider>(context, listen: false)
        .getearlyorlate();

    Provider.of<AttendanceListProvider>(context, listen: false).getsatoff();
    Provider.of<AttendanceListProvider>(context, listen: false).getonsite();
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
