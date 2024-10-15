import 'package:cms/presentation/logic/score_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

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

  void _goTobranch(int index) {
    widget.navigationShell.goBranch(index,
        initialLocation: index == widget.navigationShell.currentIndex);
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;

      switch (index) {
        case 0:
          context.go('/homepage');
          _fetchHomeData();
          break;
        case 1:
          context.go('/fetchlead');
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
          _fetchAttendanceData;
          break;
      }
    });
    _goTobranch(_selectedIndex);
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
  }

  void _fetchSupportData() {
    Provider.of<FetchSupportProvider>(context, listen: false).fetchSupports();
  }

  void _fetchAllOnsiteData() {
    Provider.of<FetchaAllOnsiteProvider>(context, listen: false)
        .fetchallonsite();
  }

  void _fetchAttendanceData() {
    DateTime _selectedMonth = DateTime.now();

    final firstDayOfMonth =
        DateTime(_selectedMonth.year, _selectedMonth.month, 1);
    final lastDayOfMonth =
        DateTime(_selectedMonth.year, _selectedMonth.month + 1, 0);

    Provider.of<GetAttendanceProvider>(context, listen: false).fetchAttendance(
        DateFormat('yyyy-MM-dd').format(firstDayOfMonth),
        DateFormat('yyyy-MM-dd').format(lastDayOfMonth));

    Provider.of<HolidaysListProvider>(context, listen: false).fetchHolidays();
    Provider.of<GetAttendanceProvider>(context)
        .countSundaysInMonth(_selectedMonth);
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
            label: 'Lead',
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
