import 'dart:core';
import 'package:cms/data/models/holidays_list_model.dart';
import 'package:cms/presentation/logic/applied_leaves_provider.dart';
import 'package:cms/presentation/logic/holidayslist_provider.dart';
import 'package:cms/presentation/views/get_attendence_screen/bottom_container.dart';
import 'package:cms/presentation/views/get_attendence_screen/colourcontainers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../data/models/getattendance_model.dart';
import '../../logic/attendance_list_propvider.dart';
import '../../logic/get_attendance_provider.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});
  @override
  _AttendancePageState createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  GetAttendanceDtos? _attendanceDtos;
  HolidaysDtos? _publicholidaysDtos;
  bool _isLoading = false;
  String? _error;

  DateTime _selectedMonth = DateTime.now();
  final ScrollController _scrollController = ScrollController();
  bool _isBottomContainerVisible = true;

  @override
  void initState() {
    super.initState();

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
    _initializeScrollListener();
    _generateDaysOfMonth();
  }

  void _initializeScrollListener() {
    _scrollController.addListener(() {
      if (_scrollController.hasClients) {
        if (_scrollController.position.userScrollDirection ==
            ScrollDirection.forward) {
          setState(() {
            _isBottomContainerVisible = true;
          });
        } else if (_scrollController.position.userScrollDirection ==
            ScrollDirection.reverse) {
          setState(() {
            _isBottomContainerVisible = false;
          });
        }
      }
    });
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

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
      // print(
      //     "Fetching attendance for: ${DateFormat('yyyy-MM-dd').format(firstDayOfMonth)} to ${DateFormat('yyyy-MM-dd').format(lastDayOfMonth)}");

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
        print("Error fetching attendance: $_error");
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

  String _formatDate(String date) {
    DateTime dateTime = DateFormat('dd-MMM-yyyy').parse(date);
    String day = DateFormat('EEE').format(dateTime).toUpperCase();
    String formattedDate = DateFormat('dd').format(dateTime);
    return '$formattedDate\n$day';
  }

  String _formatDay(String date) {
    DateTime dateTime = DateFormat('dd-MMM-yyyy').parse(date);
    String formattedDate = DateFormat('dd').format(dateTime);
    return '$formattedDate';
  }

  String _formatTime(String? time) {
    if (time == null || time.trim().isEmpty) {
      return '----------';
    }
    try {
      final timeFormat = DateFormat('hh:mma', 'en_US');
      final dateTime = timeFormat.parse(time.trim());
      return DateFormat('hh:mma').format(dateTime).toLowerCase();
    } catch (e) {
      print('Error formatting time: $e');
      return 'Error';
    }
  }

  String _calculateWorkingHours(String? checkIn, String? checkOut) {
    if (checkIn == null ||
        checkOut == null ||
        checkIn == '----------' ||
        checkOut == '----------') {
      return '----------';
    }
    try {
      final timeFormat = DateFormat('hh:mma', 'en_US');
      DateTime checkInTime = timeFormat.parse(checkIn.trim());
      DateTime checkOutTime = timeFormat.parse(checkOut.trim());

      if (checkOutTime.isBefore(checkInTime)) {
        checkOutTime = checkOutTime.add(Duration(days: 1));
      }

      final duration = checkOutTime.difference(checkInTime);
      final hours = duration.inHours;
      final minutes = duration.inMinutes % 60;

      return '${hours.toString().padLeft(2, '0')}h ${minutes.toString().padLeft(2, '0')}m';
    } catch (e) {
      print('Error calculating working hours: $e');
      return 'Error';
    }
  }

  @override
  Widget build(BuildContext context) {
    final daysOfMonth = _generateDaysOfMonth();
    final mergedData = _mergeAttendanceData(daysOfMonth);
    final weekend = Provider.of<GetAttendanceProvider>(context);
    final absent = Provider.of<GetAttendanceProvider>(context);
    final appliedleaves = Provider.of<AppliedLeaveProvider>(context);
    final attendancelists = Provider.of<AttendanceListProvider>(context);
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Color(0xFFF2F5FC),
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Align(
              alignment: Alignment.center,
            ),
            Text(
              'Attendance',
              style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3E8A),
              ),
            ),
            Spacer(),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: IconButton(
                  onPressed: () {
                    context.pushNamed("holidays");
                  },
                  icon: Icon(
                    Icons.tour,
                    size: Theme.of(context).iconTheme.copyWith(size: 18).size,
                    color: Color(0xfff2F52A2),
                  )),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          ColourContainers(),
          Expanded(
            child: Stack(
              children: [
                Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                                icon: Icon(
                                  Icons.arrow_back_ios_outlined,
                                  color: Color(0xfff2F52A2),
                                ),
                                onPressed: () {
                                  _changeMonth(-1);
                                  weekend.countSundaysInMonth(_selectedMonth);
                                  absent.calculateAbsentDays(_selectedMonth);
                                }),
                            Spacer(),
                            Icon(
                              Icons.calendar_month_rounded,
                              size: 18,
                              color: Color(0xfff2F52A2),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              DateFormat('MMMM yyyy').format(_selectedMonth),
                              style: TextStyle(
                                color: Color(0xfff00AFEF),
                                fontFamily: 'roboto',
                                fontSize: 15,
                              ),
                            ),
                            Spacer(),
                            IconButton(
                                icon: Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  color: Color(0xfff2F52A2),
                                ),
                                onPressed: () {
                                  _changeMonth(1);

                                  weekend.countSundaysInMonth(_selectedMonth);
                                  absent.calculateAbsentDays(_selectedMonth);
                                }),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Date",
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xfff919191))),
                              Text("Check-In",
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xfff919191))),
                              Text("Check-Out",
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xfff919191))),
                              Text("Working Hrs",
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xfff919191))),
                            ],
                          ),
                        ),
                        _isLoading
                            ? CircularProgressIndicator()
                            : _error != null
                                ? Center(
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 100),
                                      child: Text(
                                        'Check your internet connection..!',
                                        style: GoogleFonts.raleway(
                                          fontSize: 14,
                                          color: Color(0xFF3D3E8A),
                                        ),
                                      ),
                                    ),
                                  )
                                : mergedData.isNotEmpty
                                    ? Expanded(
                                        child: ListView.builder(
                                          controller: _scrollController,
                                          itemCount: mergedData.length,
                                          itemBuilder: (context, index) {
                                            final day = mergedData[index];
                                            final date = day['date']!;
                                            final checkIn = day['intime'];
                                            final checkOut = day['outtime'];

                                            final workingHours =
                                                _calculateWorkingHours(
                                                    checkIn, checkOut);
                                            final isHoliday =
                                                day['isHoliday'] == 'Holiday';
                                            final isSunday =
                                                day['isHoliday'] == 'Sunday';

                                            if (isSunday) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 247, 240, 172),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  // Yellow container
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Sunday Holiday",
                                                      style: TextStyle(
                                                          fontFamily: 'roboto',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            if (isHoliday) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 240, 199, 247),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Public Holiday",
                                                      style: TextStyle(
                                                          fontFamily: 'roboto',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            DateTime currentDate =
                                                DateFormat('dd-MMM-yyyy')
                                                    .parse(date);
                                            bool isnoonhalfCasualLeave =
                                                appliedleaves
                                                    .getNoonHalfCasual()
                                                    .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (isnoonhalfCasualLeave) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width: 35,
                                                      height: 35,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                        color:
                                                            Color(0xfffDFDFDF),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          _formatDate(date),
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Container(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width /
                                                            2,
                                                        height: 44,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Color.fromARGB(
                                                              205,
                                                              187,
                                                              233,
                                                              244),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(11),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "Casual Leave",
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool ismnghalfCasualLeave =
                                                appliedleaves
                                                    .getMorningHalfCasual()
                                                    .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (ismnghalfCasualLeave) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width /
                                                              2,
                                                      height: 44,
                                                      decoration: BoxDecoration(
                                                        color: Color.fromARGB(
                                                            205, 187, 233, 244),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          " ${_formatDay(date)} Casual Leave",
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            '${_calculateWorkingHours(day['intime'] ?? '----------', day['outtime'] ?? '----------')}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 8,
                                                          ),
                                                          Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            color: Color(
                                                                0xfff919191),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isCasualLeave = appliedleaves
                                                .getFullDayCasual()
                                                .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (isCasualLeave) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        205, 187, 233, 244),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Casual Leave",
                                                      style: TextStyle(
                                                        fontFamily: 'roboto',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }















                                            bool isPrivilegeLeave =
                                                appliedleaves
                                                    .getFullDayprivilege()
                                                    .any((leave) {
                                              DateTime leaveStartDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(leave
                                                          .leaveStartDate!);
                                              DateTime leaveEndDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(
                                                          leave.leaveEndDate!);

                                              return currentDate.isAfter(
                                                      leaveStartDate.subtract(
                                                          const Duration(
                                                              days: 1))) &&
                                                  currentDate.isBefore(
                                                      leaveEndDate.add(
                                                          const Duration(
                                                              days: 1)));
                                            });

                                            if (isPrivilegeLeave) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 246, 217, 194),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Privilege Leave",
                                                      style: TextStyle(
                                                        fontFamily: 'roboto',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            bool ismnghalfOtherLeave =
                                                appliedleaves
                                                    .getMorningHalfOther()
                                                    .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);
                                              return leaveDate == currentDate;
                                            });

                                            if (ismnghalfOtherLeave) {
                                              final leave = appliedleaves
                                                  .getMorningHalfOther()
                                                  .firstWhere((leave) {
                                                DateTime leaveDate = DateFormat(
                                                        'dd-MMM-yyyy')
                                                    .parse(
                                                        leave.leaveStartDate!);
                                                return leaveDate == currentDate;
                                              });

                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width /
                                                              2,
                                                      height: 44,
                                                      decoration: BoxDecoration(
                                                        color: const Color
                                                            .fromARGB(
                                                            255, 197, 241, 186),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          " ${_formatDay(date)} ${leave.leavetype}",
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            '${_calculateWorkingHours(day['intime'] ?? '----------', day['outtime'] ?? '----------')}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 8,
                                                          ),
                                                          Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            color: Color(
                                                                0xfff919191),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isnoonhalfOtherLeave =
                                                appliedleaves
                                                    .getNoonHalfOther()
                                                    .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);
                                              return leaveDate == currentDate;
                                            });

                                            if (isnoonhalfOtherLeave) {
                                              final leave = appliedleaves
                                                  .getNoonHalfOther()
                                                  .firstWhere((leave) {
                                                DateTime leaveDate = DateFormat(
                                                        'dd-MMM-yyyy')
                                                    .parse(
                                                        leave.leaveStartDate!);
                                                return leaveDate == currentDate;
                                              });

                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width: 35,
                                                      height: 35,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                        color:
                                                            Color(0xfffDFDFDF),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          _formatDate(date),
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Container(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width /
                                                            2,
                                                        height: 44,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: const Color
                                                              .fromARGB(255,
                                                              197, 241, 186),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(11),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "${leave.leavetype}",
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isOtherLeave = appliedleaves
                                                .getFullDayOther()
                                                .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);
                                              return leaveDate == currentDate;
                                            });

                                            if (isOtherLeave) {
                                              // get the actual leave object for the current date
                                              final leave = appliedleaves
                                                  .getFullDayOther()
                                                  .firstWhere((leave) {
                                                DateTime leaveDate = DateFormat(
                                                        'dd-MMM-yyyy')
                                                    .parse(
                                                        leave.leaveStartDate!);
                                                return leaveDate == currentDate;
                                              });

                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: const Color.fromARGB(
                                                        255, 197, 241, 186),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} ${leave.leavetype}", 
                                                      style: const TextStyle(
                                                        fontFamily: 'roboto',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            bool ismnghalfPrivilage =
                                                appliedleaves
                                                    .getMorningprivilege()
                                                    .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (ismnghalfPrivilage) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width /
                                                              2,
                                                      height: 44,
                                                      decoration: BoxDecoration(
                                                        color: Color.fromARGB(
                                                            255, 246, 217, 194),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          " ${_formatDay(date)} Privilege Leave",
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            '${_calculateWorkingHours(day['intime'] ?? '----------', day['outtime'] ?? '----------')}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 8,
                                                          ),
                                                          Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            color: Color(
                                                                0xfff919191),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isnoonhalfPrivilage =
                                                appliedleaves
                                                    .getNoonHalfprivilege()
                                                    .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (isnoonhalfPrivilage) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width: 35,
                                                      height: 35,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                        color:
                                                            Color(0xfffDFDFDF),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          _formatDate(date),
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Container(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width /
                                                            2,
                                                        height: 44,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Color.fromARGB(
                                                              255,
                                                              246,
                                                              217,
                                                              194),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(11),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "Privilege Leave",
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isSickLeave = appliedleaves
                                                .getFullDaySick()
                                                .any((leave) {
                                              DateTime leaveStartDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(leave
                                                          .leaveStartDate!);
                                              DateTime leaveEndDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(
                                                          leave.leaveEndDate!);

                                              return currentDate.isAfter(
                                                      leaveStartDate.subtract(
                                                          const Duration(
                                                              days: 1))) &&
                                                  currentDate.isBefore(
                                                      leaveEndDate.add(
                                                          const Duration(
                                                              days: 1)));
                                            });

                                            if (isSickLeave) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 247, 198, 198),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Sick Leave",
                                                      style: TextStyle(
                                                        fontFamily: 'roboto',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            bool ismnghalfSick = appliedleaves
                                                .getMorningHalfSick()
                                                .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (ismnghalfSick) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width /
                                                              2,
                                                      height: 44,
                                                      decoration: BoxDecoration(
                                                        color: Color.fromARGB(
                                                            255, 247, 198, 198),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          " ${_formatDay(date)} Sick Leave",
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            '${_calculateWorkingHours(day['intime'] ?? '----------', day['outtime'] ?? '----------')}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 8,
                                                          ),
                                                          Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            color: Color(
                                                                0xfff919191),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isnoonhalfSick = appliedleaves
                                                .getNoonHalfSick()
                                                .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (isnoonhalfSick) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width: 35,
                                                      height: 35,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                        color:
                                                            Color(0xfffDFDFDF),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          _formatDate(date),
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Container(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width /
                                                            2,
                                                        height: 44,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Color.fromARGB(
                                                              255,
                                                              247,
                                                              198,
                                                              198),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(11),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "Sick Leave",
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isMedLeave = appliedleaves
                                                .getFullDaymedical()
                                                .any((leave) {
                                              DateTime leaveStartDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(leave
                                                          .leaveStartDate!);
                                              DateTime leaveEndDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(
                                                          leave.leaveEndDate!);

                                              return currentDate.isAfter(
                                                      leaveStartDate.subtract(
                                                          const Duration(
                                                              days: 1))) &&
                                                  currentDate.isBefore(
                                                      leaveEndDate.add(
                                                          const Duration(
                                                              days: 1)));
                                            });

                                            if (isMedLeave) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 194, 246, 193),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Medical Leave",
                                                      style: TextStyle(
                                                        fontFamily: 'roboto',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            bool ismnghalfMed = appliedleaves
                                                .getMorningHalfmedical()
                                                .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (ismnghalfMed) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width /
                                                              2,
                                                      height: 44,
                                                      decoration: BoxDecoration(
                                                        color: Color.fromARGB(
                                                            255, 194, 246, 193),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          " ${_formatDay(date)} Medical Leave",
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            '${_calculateWorkingHours(day['intime'] ?? '----------', day['outtime'] ?? '----------')}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 8,
                                                          ),
                                                          Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            color: Color(
                                                                0xfff919191),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isnoonhalfMed = appliedleaves
                                                .getNoonHalfSick()
                                                .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (isnoonhalfMed) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width: 35,
                                                      height: 35,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                        color:
                                                            Color(0xfffDFDFDF),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          _formatDate(date),
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Container(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width /
                                                            2,
                                                        height: 44,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Color.fromARGB(
                                                              255,
                                                              194,
                                                              246,
                                                              193),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(11),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "Medical Leave",
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isMarrgLeave = appliedleaves
                                                .getFullDayMarriage()
                                                .any((leave) {
                                              DateTime leaveStartDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(leave
                                                          .leaveStartDate!);
                                              DateTime leaveEndDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(
                                                          leave.leaveEndDate!);

                                              return currentDate.isAfter(
                                                      leaveStartDate.subtract(
                                                          const Duration(
                                                              days: 1))) &&
                                                  currentDate.isBefore(
                                                      leaveEndDate.add(
                                                          const Duration(
                                                              days: 1)));
                                            });

                                            if (isMarrgLeave) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 194, 193, 246),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Marriage Leave",
                                                      style: TextStyle(
                                                        fontFamily: 'roboto',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            bool ismnghalfMarrg = appliedleaves
                                                .getMorningHalfMarriage()
                                                .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (ismnghalfMarrg) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width /
                                                              2,
                                                      height: 44,
                                                      decoration: BoxDecoration(
                                                        color: Color.fromARGB(
                                                            255, 194, 193, 246),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          " ${_formatDay(date)} Marriage Leave",
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Row(
                                                        children: [
                                                          Text(
                                                            '${_calculateWorkingHours(day['intime'] ?? '----------', day['outtime'] ?? '----------')}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 8,
                                                          ),
                                                          Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            color: Color(
                                                                0xfff919191),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }

                                            bool isnoonhalfMarrg = appliedleaves
                                                .getNoonHalfMarriage()
                                                .any((leave) {
                                              DateTime leaveDate = DateFormat(
                                                      'dd-MMM-yyyy')
                                                  .parse(leave.leaveStartDate!);

                                              return leaveDate == currentDate;
                                            });

                                            if (isnoonhalfMarrg) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width: 35,
                                                      height: 35,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(11),
                                                        color:
                                                            Color(0xfffDFDFDF),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          _formatDate(date),
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'roboto',
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .subdirectory_arrow_right_rounded,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkIn)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].LateIn !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .LateIn!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Icon(
                                                              _attendanceDtos?.data?[index].EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? Icons.error
                                                                  : Icons
                                                                      .arrow_outward,
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0XFFFFFB760)
                                                                  : const Color(
                                                                      0XFFF00AFEF),
                                                            ),
                                                            Text(
                                                              '${_formatTime(checkOut)}  ',
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                color: _attendanceDtos?.data?[index].EarlyOut !=
                                                                            null &&
                                                                        _attendanceDtos!
                                                                            .data![
                                                                                index]
                                                                            .EarlyOut!
                                                                            .isNotEmpty
                                                                    ? const Color(
                                                                        0xfffFF4949)
                                                                    : const Color(
                                                                        0xfff73CC73),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.pushNamed(
                                                            "attendancedetail",
                                                            extra: {
                                                              'date': date,
                                                              'checkin':
                                                                  checkIn,
                                                              'checkout':
                                                                  checkOut,
                                                              'wrknghrs':
                                                                  workingHours,
                                                              'LateIn':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .LateIn!
                                                                      .isNotEmpty,
                                                              'earlyout':
                                                                  _attendanceDtos!
                                                                      .data![
                                                                          index]
                                                                      .EarlyOut!
                                                                      .isNotEmpty
                                                            });
                                                      },
                                                      child: Container(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width /
                                                            2,
                                                        height: 44,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Color.fromARGB(
                                                              255,
                                                              194,
                                                              193,
                                                              246),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(11),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "Merriage Leave",
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }
                                            /////////////////////////////
                                            ///
                                            ///

                                            bool ispunchinMissed =
                                                attendancelists
                                                        .getPunchinMissed()
                                                        .isNotEmpty &&
                                                    attendancelists
                                                        .getPunchinMissed()
                                                        .any((leave) {
                                                      if (leave.date == null)
                                                        return false;
                                                      DateTime? leaveDate;
                                                      try {
                                                        leaveDate = DateFormat(
                                                                'dd-MMM-yyyy')
                                                            .parse(leave.date!);
                                                      } catch (e) {
                                                        return false;
                                                      }

                                                      return leaveDate ==
                                                          currentDate;
                                                    });

                                            bool iswfh = attendancelists
                                                .getwfh()
                                                .any((leave) {
                                              DateTime leaveDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(leave.date!);
                                              return leaveDate == currentDate;
                                            });

                                            bool isearlyorlate = attendancelists
                                                .getearlyorlate()
                                                .any((leave) {
                                              DateTime leaveDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(leave.date!);
                                              return leaveDate == currentDate;
                                            });

                                            bool isSatoff = attendancelists
                                                .getsatoff()
                                                .any((leave) {
                                              DateTime leaveDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(leave.date!);
                                              return leaveDate == currentDate;
                                            });

                                            bool isOnsite = attendancelists
                                                .getonsite()
                                                .any((leave) {
                                              DateTime leaveDate =
                                                  DateFormat('dd-MMM-yyyy')
                                                      .parse(leave.date!);
                                              return leaveDate == currentDate;
                                            });

                                            return GestureDetector(
                                              onTap: () {
                                                context.pushNamed(
                                                    "attendancedetail",
                                                    extra: {
                                                      'date': date,
                                                      'checkin': checkIn,
                                                      'checkout': checkOut,
                                                      'wrknghrs': workingHours,
                                                      'LateIn': _attendanceDtos!
                                                          .data![index]
                                                          .LateIn!
                                                          .isNotEmpty,
                                                      'earlyout':
                                                          _attendanceDtos!
                                                              .data![index]
                                                              .EarlyOut!
                                                              .isNotEmpty
                                                    });
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Container(
                                                        width: 35,
                                                        height: 35,
                                                        child: Center(
                                                          child: Text(
                                                            _formatDate(date),
                                                            style: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(11),
                                                          color: Color(
                                                              0xfffDFDFDF),
                                                        ),
                                                      ),
                                                      Row(
                                                        children: [
                                                          Tooltip(
                                                            decoration:
                                                                BoxDecoration(
                                                              border:
                                                                  Border.all(
                                                                      width:
                                                                          .05),
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          4),
                                                            ),
                                                            textStyle: GoogleFonts
                                                                .raleway(
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            84,
                                                                            83,
                                                                            83), // Set tooltip text color here
                                                                    fontSize:
                                                                        10),
                                                            message: isOnsite
                                                                ? "Onsite"
                                                                : isSatoff
                                                                    ? "Saturday Off"
                                                                    : isearlyorlate
                                                                        ? "Early/Late Leave"
                                                                        : iswfh
                                                                            ? "Work From Home"
                                                                            : ispunchinMissed
                                                                                ? "Punch-in Missed"
                                                                                : (_attendanceDtos?.data?[index].LateIn != null && _attendanceDtos!.data![index].LateIn!.isNotEmpty)
                                                                                    ? "Late Punch-in"
                                                                                    : "On Time",
                                                            waitDuration:
                                                                Duration(
                                                                    seconds: 1),
                                                            showDuration:
                                                                Duration(
                                                                    seconds: 3),
                                                            child: Icon(
                                                              isOnsite
                                                                  ? Icons
                                                                      .person_pin_circle_outlined
                                                                  : isSatoff
                                                                      ? Icons
                                                                          .umbrella
                                                                      : isearlyorlate
                                                                          ? Icons
                                                                              .watch_later_outlined
                                                                          : iswfh
                                                                              ? Icons.home
                                                                              : ispunchinMissed
                                                                                  ? Icons.running_with_errors_rounded
                                                                                  : (_attendanceDtos?.data?[index].LateIn != null && _attendanceDtos!.data![index].LateIn!.isNotEmpty)
                                                                                      ? Icons.error
                                                                                      : Icons.subdirectory_arrow_right_rounded,
                                                              color: isOnsite
                                                                  ? Colors
                                                                      .redAccent
                                                                  : isSatoff
                                                                      ? Colors
                                                                          .deepPurple
                                                                      : isearlyorlate
                                                                          ? Colors
                                                                              .black
                                                                          : iswfh
                                                                              ? Colors.blue
                                                                              : ispunchinMissed
                                                                                  ? const Color.fromARGB(255, 245, 145, 245)
                                                                                  : (_attendanceDtos?.data?[index].LateIn != null && _attendanceDtos!.data![index].LateIn!.isNotEmpty)
                                                                                      ? const Color(0XFFFFFB760)
                                                                                      : const Color(0XFFF00AFEF),
                                                              size: (isOnsite ||
                                                                      isSatoff ||
                                                                      isearlyorlate ||
                                                                      iswfh ||
                                                                      ispunchinMissed ||
                                                                      (_attendanceDtos?.data?[index].LateIn !=
                                                                              null &&
                                                                          _attendanceDtos!
                                                                              .data![index]
                                                                              .LateIn!
                                                                              .isNotEmpty))
                                                                  ? 22
                                                                  : 14,
                                                            ),
                                                          ),
                                                          Text(
                                                            '${_formatTime(checkIn)}  ',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .LateIn !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .LateIn!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0xfffFF4949)
                                                                  : const Color(
                                                                      0xfff73CC73),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          Icon(
                                                            _attendanceDtos
                                                                            ?.data?[
                                                                                index]
                                                                            .EarlyOut !=
                                                                        null &&
                                                                    _attendanceDtos!
                                                                        .data![
                                                                            index]
                                                                        .EarlyOut!
                                                                        .isNotEmpty
                                                                ? Icons.error
                                                                : Icons
                                                                    .arrow_outward,
                                                            color: _attendanceDtos
                                                                            ?.data?[
                                                                                index]
                                                                            .EarlyOut !=
                                                                        null &&
                                                                    _attendanceDtos!
                                                                        .data![
                                                                            index]
                                                                        .EarlyOut!
                                                                        .isNotEmpty
                                                                ? const Color(
                                                                    0XFFFFFB760)
                                                                : const Color(
                                                                    0XFFF00AFEF),
                                                          ),
                                                          Text(
                                                            '${_formatTime(checkOut)}  ',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              color: _attendanceDtos
                                                                              ?.data?[
                                                                                  index]
                                                                              .EarlyOut !=
                                                                          null &&
                                                                      _attendanceDtos!
                                                                          .data![
                                                                              index]
                                                                          .EarlyOut!
                                                                          .isNotEmpty
                                                                  ? const Color(
                                                                      0xfffFF4949)
                                                                  : const Color(
                                                                      0xfff73CC73),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          Text(
                                                            '${_calculateWorkingHours(day['intime'] ?? '----------', day['outtime'] ?? '----------')}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 8,
                                                          ),
                                                          Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            color: Color(
                                                                0xfff919191),
                                                          )
                                                        ],
                                                      ),
                                                    ]),
                                              ),
                                            );
                                          },
                                        ),
                                      )
                                    : Container(
                                        child: Text(
                                            'No attendance data available'),
                                      ),
                      ],
                    ),
                  ),
                ),
                if (_isBottomContainerVisible)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: BottomContainer(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
