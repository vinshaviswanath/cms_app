import 'dart:core';

import 'package:animations/animations.dart';
import 'package:cms/data/models/attendance_list_model.dart';
import 'package:cms/data/models/holidays_list_model.dart';
import 'package:cms/presentation/logic/attendance_list_propvider.dart';
import 'package:cms/presentation/logic/holidayslist_provider.dart';
import 'package:cms/presentation/views/get_attendence_screen/bottom_container.dart';
import 'package:cms/presentation/views/get_attendence_screen/colourcontainers.dart';
import 'package:cms/presentation/views/get_attendence_screen/holidays/holidays_list.dart';
import 'package:cms/presentation/views/get_attendence_screen/info_dialogbox.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../data/models/getattendance_model.dart';
import '../../logic/get_attendance_provider.dart';
import 'attendance_detail_screen/attendance_detailpage.dart';

class AttendancePage extends StatefulWidget {
  @override
  _AttendancePageState createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  GetAttendanceDtos? _attendanceDtos;
  HolidaysDtos? _publicholidaysDtos;
  AttendanceListDtos? _attendanceListDtos;

  bool _isLoading = false;
  String? _error;

  DateTime _selectedMonth = DateTime.now();

  @override
  void initState() {
    super.initState();

    Provider.of<GetAttendanceProvider>(context, listen: false);
    Provider.of<HolidaysListProvider>(context, listen: false)
        .fetchHolidays()
        .then((publicholidays) {
      setState(() {
        _publicholidaysDtos = publicholidays;
      });
    });

    Provider.of<AttendanceListProvider>(context, listen: false)
        .attendancelist()
        .then((saturdayoffs) {
      setState(() {
        _attendanceListDtos = saturdayoffs;
      });
    });

    _fetchAttendance();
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

  List<Map<String, String?>> _generateDaysOfMonth() {
    final daysInMonth =
        DateTime(_selectedMonth.year, _selectedMonth.month + 1, 0).day;
    final List<Map<String, String?>> daysOfMonth = [];
    final publicholidays = _publicholidaysDtos?.data ?? [];
    final saturdayOff = _attendanceListDtos?.data ?? [];

    for (int i = 1; i <= daysInMonth; i++) {
      final date = DateTime(_selectedMonth.year, _selectedMonth.month, i);
      final isSunday = date.weekday == DateTime.sunday;
      final isHoliday = publicholidays.any(
          (holiday) => DateFormat('dd-MMM-yyyy').format(date) == holiday.date);
      final isSaturDayOff = saturdayOff.any((satoff) =>
          DateFormat('dd-MMM-yyyy').format(date) == satoff.date &&
          satoff.requestType == "SaturdayOff");

      daysOfMonth.add({
        'date': DateFormat('dd-MMM-yyyy').format(date),
        'intime': null,
        'outtime': null,
        'isHoliday': isSunday
            ? 'Sunday'
            : (isHoliday ? 'Holiday' : (isSaturDayOff ? 'Saturday Off' : null)),
      });
    }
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

  bool _isLateCheckIn(String? checkIn) {
    if (checkIn == null || checkIn == '----------') {
      return false;
    }
    final lateCheckInTime = DateFormat('hh:mma').parse('09:10AM');
    final checkInTime = DateFormat('hh:mma').parse(checkIn.trim());
    return checkInTime.isAfter(lateCheckInTime);
  }

  bool _isSaturday(String date) {
    DateTime dateTime = DateFormat('dd-MMM-yyyy').parse(date);
    return dateTime.weekday == DateTime.saturday;
  }

  bool _isEarlyCheckOut(String? checkOut, String date) {
    if (checkOut == null || checkOut == '----------') {
      return false;
    }
    final earlyCheckOutTime = _isSaturday(date)
        ? DateFormat('hh:mma').parse('04:00PM')
        : DateFormat('hh:mma').parse('05:30PM');
    final checkOutTime = DateFormat('hh:mma').parse(checkOut.trim());
    return checkOutTime.isBefore(earlyCheckOutTime);
  }

  bool _isIncompleteWorkingHours(String? workingHours, String date) {
    if (workingHours == null || workingHours == '----------') {
      return false;
    }
    try {
      final timeFormat = DateFormat('hh\'h\' mm\'m\'');
      final workingHoursTime = timeFormat.parse(workingHours.trim());
      final minimumWorkingHoursTime = _isSaturday(date)
          ? timeFormat.parse('07h 00m')
          : timeFormat.parse('08h 30m');
      return workingHoursTime.isBefore(minimumWorkingHoursTime);
    } catch (e) {
      print('Error checking incomplete working hours: $e');
      return false;
    }
  }

  bool _isToday(String date) {
    DateTime dateTime = DateFormat('dd-MMM-yyyy').parse(date);
    DateTime today = DateTime.now();
    print("today.............${today}");
    return dateTime.year == today.year &&
        dateTime.month == today.month &&
        dateTime.day == today.day;
  }

  @override
  Widget build(BuildContext context) {
    final daysOfMonth = _generateDaysOfMonth();
    final mergedData = _mergeAttendanceData(daysOfMonth);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF2F5FC),
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Align(
              alignment: Alignment.center,
            ),
            SizedBox(
              width: 20,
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
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => HolidaysPage(),
                    ));
                  },
                  icon: Icon(
                    Icons.tour,
                    size: Theme.of(context).iconTheme.copyWith(size: 18).size,
                    color: Color(0xfff2F52A2),
                  )),
            ),
            SizedBox(
              width: 5,
            ),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: IconButton(
                onPressed: () {
                  showModal(
                    context: context,
                    builder: (context) => FluidDialog(
                      defaultDecoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      rootPage: FluidDialogPage(
                        alignment: Alignment.topRight,
                        builder: (context) => SizedBox(
                          height: 301,
                          width: 175,
                          child: AttendanceDialogbox(),
                        ),
                      ),
                    ),
                  );
                },
                icon: Icon(
                  Icons.sort,
                  size: Theme.of(context).iconTheme.copyWith(size: 18).size,
                  color: Color(0xfff2F52A2),
                ),
              ),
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
                              onPressed: () => _changeMonth(-1),
                            ),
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
                              onPressed: () => _changeMonth(1),
                            ),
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
                                ? Text(
                                    'Error: $_error',
                                    style: TextStyle(color: Colors.red),
                                  )
                                : mergedData.isNotEmpty
                                    ? Expanded(
                                        child: ListView.builder(
                                          itemCount: mergedData.length,
                                          itemBuilder: (context, index) {
                                            final day = mergedData[index];
                                            final date = day['date']!;
                                            final checkIn = day['intime'];
                                            final checkOut = day['outtime'];

                                            final workingHours =
                                                _calculateWorkingHours(
                                                    checkIn, checkOut);

                                            bool isLateCheckIn =
                                                _isLateCheckIn(checkIn);

                                            bool isEarlyCheckOut =
                                                _isEarlyCheckOut(
                                                    checkOut, date);

                                            final isIncompleteWorkingHours =
                                                _isIncompleteWorkingHours(
                                                    workingHours, date);
                                            final isHoliday =
                                                day['isHoliday'] == 'Holiday';
                                            final isSunday =
                                                day['isHoliday'] == 'Sunday';
                                            final issaturdayoff =
                                                day['Saturday Off'] ==
                                                    'Saturday Off';
                                            if (issaturdayoff) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 47, 47, 45),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  // Yellow container
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Saturdayoff",
                                                      style: TextStyle(
                                                          fontFamily: 'courier',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            if (isSunday) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xffffFFFAC9),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  // Yellow container
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Sunday Holiday",
                                                      style: TextStyle(
                                                          fontFamily: 'courier',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                            if (isHoliday) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xffffEF96FF),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Public Holiday",
                                                      style: TextStyle(
                                                          fontFamily: 'courier',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            return GestureDetector(
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        AttendanceDetailPage(
                                                      date: date,
                                                      checkIn: checkIn,
                                                      checkOut: checkOut,
                                                      workingHours:
                                                          workingHours,
                                                    ),
                                                  ),
                                                );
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
                                                          Icon(
                                                            isLateCheckIn
                                                                ? Icons.error
                                                                : Icons
                                                                    .subdirectory_arrow_right_rounded,
                                                            color: isLateCheckIn
                                                                ? Color(
                                                                    0XFFFFFB760)
                                                                : Color(
                                                                    0XFFF00AFEF),
                                                          ),
                                                          Text(
                                                            '${_formatTime(checkIn)}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              color: isLateCheckIn
                                                                  ? Color(
                                                                      0XFFFFF4949)
                                                                  : Color(
                                                                      0XFFF73CC73),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          Icon(
                                                            isEarlyCheckOut
                                                                ? Icons.error
                                                                : Icons
                                                                    .arrow_outward,
                                                            color: isEarlyCheckOut
                                                                ? Color(
                                                                    0XFFFFFB760)
                                                                : Color(
                                                                    0XFFF00AFEF),
                                                          ),
                                                          Text(
                                                            '${_formatTime(checkOut)}',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'roboto',
                                                              color: isEarlyCheckOut
                                                                  ? Color(
                                                                      0XFFFFF4949)
                                                                  : Color(
                                                                      0XFFF73CC73),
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
                                                              color: isIncompleteWorkingHours
                                                                  ? Colors.red
                                                                  : Color(
                                                                      0XFFF73CC73),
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
                BottomContainer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
