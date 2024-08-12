import 'package:animations/animations.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendance_detail_screen/info_dialogbox.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AttendanceDetailPage extends StatefulWidget {
  final String date;
  final String? checkIn;
  final String? checkOut;
  final String workingHours;

  AttendanceDetailPage({
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.workingHours,
  });

  @override
  State<AttendanceDetailPage> createState() => _AttendanceDetailPageState();
}

class _AttendanceDetailPageState extends State<AttendanceDetailPage> {
  late String _currentDate;

  @override
  void initState() {
    super.initState();
    _currentDate = widget.date;
  }

  // void _changeDay(int days) {
  //   setState(() {
  //     DateTime parsedDate = DateFormat('dd-MMM-yyyy')
  //         .parse(_currentDate); // Adjust date format to your actual format
  //     DateTime newDate = parsedDate.add(Duration(days: days));
  //     _currentDate = DateFormat('dd-MMM-yyyy').format(newDate);
  //   });
  // }

  String _formatDate(String date) {
    DateTime dateTime = DateFormat('dd-MMM-yyyy').parse(date);
    String day = DateFormat('EEE').format(dateTime).toUpperCase();
    String formattedDate = DateFormat('dd').format(dateTime);
    return '$formattedDate\n$day';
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

  bool _isLateCheckIn(String? checkIn) {
    if (checkIn == null || checkIn == '----------') {
      return false;
    }
    final lateCheckInTime = DateFormat('hh:mma').parse('09:10AM');
    final checkInTime = DateFormat('hh:mma').parse(checkIn.trim());
    return checkInTime.isAfter(lateCheckInTime);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF2F5FC),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Row(
          children: [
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
                          height: 192,
                          width: 180,
                          child: AttendancedetailDialogbox(
                            date: _currentDate,
                          ),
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
          Expanded(
            child: Stack(children: [
              Container(
                height: double.infinity,
                width: double.infinity,
                padding: EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // IconButton(
                          //   icon: Icon(
                          //     Icons.arrow_back_ios_outlined,
                          //     color: Color(0xfff2F52A2),
                          //   ),
                          //   onPressed: () => _changeDay(-1),
                          // ),
                          // Spacer(),
                          Icon(
                            Icons.calendar_month_rounded,
                            size: 18,
                            color: Color(0xfff2F52A2),
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text(
                            _currentDate,
                            style: TextStyle(
                              color: Color(0xfff00AFEF),
                              fontFamily: 'roboto',
                              fontSize: 15,
                            ),
                          ),
                          // Spacer(),
                          // IconButton(
                          //   icon: Icon(
                          //     Icons.arrow_forward_ios_outlined,
                          //     color: Color(0xfff2F52A2),
                          //   ),
                          //   onPressed: () => _changeDay(1),
                          // ),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('Date',
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xfff919191))),
                              SizedBox(
                                height: 4,
                              ),
                              Container(
                                width: 35,
                                height: 35,
                                child: Center(
                                  child: Text(
                                    _formatDate(widget.date),
                                    style: TextStyle(
                                        fontFamily: 'roboto',
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(11),
                                  color: Color(0xfffDFDFDF),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('Check-In',
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xfff919191))),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Icon(
                                    _isLateCheckIn(widget.checkIn)
                                        ? Icons.error
                                        : Icons
                                            .subdirectory_arrow_right_rounded,
                                    color: _isLateCheckIn(widget.checkIn)
                                        ? Color(0XFFFFFB760)
                                        : Color(0XFFF00AFEF),
                                  ),
                                  Text(
                                    widget.checkIn ?? "-----",
                                    style: TextStyle(
                                      fontFamily: 'roboto',
                                      color: _isLateCheckIn(widget.checkIn)
                                          ? Colors.red
                                          : Color(0XFFF73CC73),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('Check-Out',
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xfff919191))),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Icon(
                                    _isEarlyCheckOut(
                                            widget.checkOut, widget.date)
                                        ? Icons.error
                                        : Icons.arrow_outward,
                                    color: _isEarlyCheckOut(
                                            widget.checkOut, widget.date)
                                        ? Color(0XFFFFFB760)
                                        : Color(0XFFF00AFEF),
                                  ),
                                  Text(
                                    widget.checkOut ?? "-----",
                                    style: TextStyle(
                                      fontFamily: 'roboto',
                                      color: _isEarlyCheckOut(
                                              widget.checkOut, widget.date)
                                          ? Colors.red
                                          : Color(0XFFF73CC73),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('Working Hrs',
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xfff919191))),
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                widget.workingHours,
                                style: TextStyle(
                                  fontFamily: 'roboto',
                                  color: _isIncompleteWorkingHours(
                                          widget.workingHours, widget.date)
                                      ? Colors.red
                                      : Color(0XFFF73CC73),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
