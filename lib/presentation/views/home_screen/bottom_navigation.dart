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
  final Widget child;
  const CustomBottomBar({super.key, required this.child});
  @override
  _CustomBottomBarState createState() => _CustomBottomBarState();
}

class _CustomBottomBarState extends State<CustomBottomBar> {
  int _selectedIndex = 0;

  final List<String> _routes = [
    '/homepage',
    '/fetchleadenq',
    '/fetchsupport',
    '/fetchonsite',
    '/attendance',
  ];

  Future<bool> _onWillPop() async {
    final currentLocation =
        GoRouter.of(context).routerDelegate.currentConfiguration.uri.toString();

    if (_routes.contains(currentLocation) && currentLocation != '/homepage') {
      context.go('/homepage');
      setState(() => _selectedIndex = 0);
      return false;
    }

    if (currentLocation == '/homepage') {
      return await showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(
                'Exit App',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Color.fromARGB(255, 30, 53, 107),
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
              content: Text(
                'Do you want to exit the app?',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Color(0XFFF2F52A2), fontWeight: FontWeight.bold),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(
                    'No',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Color(0XFFF2F52A2), fontWeight: FontWeight.bold),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(
                    'Yes',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Color(0XFFF2F52A2), fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ) ??
          false;
    }

    return true;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;

      switch (index) {
        case 0:
          GoRouter.of(context).go('/homepage');
          _fetchHomeData();
          break;
        case 1:
          GoRouter.of(context).go('/fetchleadenq');
          _fetchLeadData();
          break;
        case 2:
          GoRouter.of(context).go('/fetchsupport');
          _fetchSupportData();
          break;
        case 3:
          GoRouter.of(context).go('/fetchonsite');
          _fetchAllOnsiteData();
          break;
        case 4:
          GoRouter.of(context).go('/attendance');
          _fetchAttendanceData();
          break;
      }
    });
    setState(() {});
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
    Provider.of<GetAttendanceProvider>(context, listen: false).holidayCount;
    Provider.of<GetAttendanceProvider>(context, listen: false)
        .countSundaysInMonth(_selectedMonth);
    Provider.of<AppliedLeaveProvider>(context, listen: false).appliedleaves();
    Provider.of<AttendanceListProvider>(context, listen: false)
        .attendancelist();
    _fetchHolidays();
    _fetchAttendance();

    _changeMonth(0);
    _leavescontainer();
    _generateDaysOfMonth();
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
    });
    _fetchAttendance();
  }

  List<Map<String, String?>> _generateDaysOfMonth() {
    final daysInMonth =
        DateTime(_selectedMonth.year, _selectedMonth.month + 1, 0).day;
    final List<Map<String, String?>> daysOfMonth = [];
    final publicHolidays = _publicholidaysDtos?.data ?? [];

    for (int i = 1; i <= daysInMonth; i++) {
      final date = DateTime(_selectedMonth.year, _selectedMonth.month, i);
      final isSunday = date.weekday == DateTime.sunday;

      final isHoliday = publicHolidays.any(
        (holiday) => DateFormat('dd-MMM-yyyy').format(date) == holiday.date,
      );

      String? dayStatus;
      if (isSunday) {
        dayStatus = 'Sunday';
      } else if (isHoliday) {
        dayStatus = 'Holiday';
      }

      daysOfMonth.add({
        'date': DateFormat('dd-MMM-yyyy').format(date),
        'intime': null,
        'outtime': null,
        'isHoliday': dayStatus,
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

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    _selectedIndex = () {
      if (location.startsWith('/homepage')) return 0;
      if (location.startsWith('/fetchleadenq')) return 1;
      if (location.startsWith('/fetchsupport')) return 2;
      if (location.startsWith('/fetchonsite')) return 3;
      if (location.startsWith('/attendance')) return 4;
      return 0;
    }();
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        body: widget.child,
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
      ),
    );
  }
}
