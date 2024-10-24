import 'dart:core';

import 'package:cms/data/models/applied_leaves_model.dart';
import 'package:cms/data/models/attendance_list_model.dart';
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
  AttendanceListDtos? _attendanceListDtos;
  AppliedLeavesDtos? _appliedLeavesDtos;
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

    _initializeData();
    _initializeScrollListener();
  }

  void _initializeData() {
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
      print(
          "Fetching attendance for: ${DateFormat('yyyy-MM-dd').format(firstDayOfMonth)} to ${DateFormat('yyyy-MM-dd').format(lastDayOfMonth)}");

      final response = await attendanceprovider.fetchAttendance(
        DateFormat('yyyy-MM-dd').format(firstDayOfMonth),
        DateFormat('yyyy-MM-dd').format(lastDayOfMonth),
      );

      setState(() {
        _attendanceDtos = response;
        print("Attendance fetched: $_attendanceDtos");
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
    print("Changing month to: $_selectedMonth");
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
            ?.where((privilege) => privilege.leavetype == "Privilege Leave") ??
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

      final iscasualLeave = casual.any((casualLeave) {
        final casualLeavestartDate =
            DateFormat('dd-MMM-yyyy').parse(casualLeave.leaveStartDate!);
        final casualLeaveEndDate =
            DateFormat('dd-MMM-yyyy').parse(casualLeave.leaveEndDate!);

        return date.isAfter(casualLeavestartDate.subtract(Duration(days: 1))) &&
            date.isBefore(casualLeaveEndDate.add(Duration(days: 1)));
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
                                            final isSaturdayOff =
                                                day['isHoliday'] ==
                                                    'Saturday Off';

                                            final iswfh = day['isHoliday'] ==
                                                'Work From Home';

                                            final iscasual = day['isHoliday'] ==
                                                'Casual Leave';

                                            final isSick = day['isHoliday'] ==
                                                'Sick Leave';

                                            final isPrivilage =
                                                day['isHoliday'] ==
                                                    'Privilege Leave';

                                            final isMedical =
                                                day['isHoliday'] ==
                                                    'Medical Leave';

                                            // final isnoonhalf =
                                            //     day['isHoliday'] == 'NoonHalf';

                                            // if (isnoonhalf) {
                                            //   return Padding(
                                            //     padding: const EdgeInsets.only(
                                            //         top: 5),
                                            //     child: Container(
                                            //       width: double.infinity,
                                            //       height: 44,
                                            //       decoration: BoxDecoration(
                                            //         color: Color.fromARGB(
                                            //             255, 244, 61, 174),
                                            //         borderRadius:
                                            //             BorderRadius.circular(
                                            //                 11),
                                            //       ),
                                            //       // Yellow container
                                            //       child: Center(
                                            //         child: Text(
                                            //           " ${_formatDay(date)}NoonHalf",
                                            //           style: TextStyle(
                                            //               fontFamily: 'roboto',
                                            //               fontWeight:
                                            //                   FontWeight.bold),
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   );
                                            // }

                                            if (isSick) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 210, 212, 246),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  // Yellow container
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Sick Leave",
                                                      style: TextStyle(
                                                          fontFamily: 'roboto',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            if (isMedical) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 188, 246, 203),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  // Yellow container
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Medical Leave",
                                                      style: TextStyle(
                                                          fontFamily: 'roboto',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            if (isPrivilage) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 245, 172, 88),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  // Yellow container
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Privilege Leave",
                                                      style: TextStyle(
                                                          fontFamily: 'roboto',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            if (iscasual) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 247, 194, 194),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  // Yellow container
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Casual Leave",
                                                      style: TextStyle(
                                                          fontFamily: 'roboto',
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
                                            if (isSaturdayOff) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 169, 227, 246),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  // Yellow container for Saturday Off
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Saturday Off",
                                                      style: TextStyle(
                                                          fontFamily: 'roboto',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            if (iswfh) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 171, 247, 224),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      " ${_formatDay(date)} Work From Home",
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
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    color: Color.fromARGB(
                                                        255, 240, 197, 248),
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
                                                          Icon(
                                                            _attendanceDtos
                                                                            ?.data?[
                                                                                index]
                                                                            .LateIn !=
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
