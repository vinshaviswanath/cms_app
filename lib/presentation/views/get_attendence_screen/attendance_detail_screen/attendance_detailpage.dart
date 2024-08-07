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

  void _changeDay(int days) {
    setState(() {
      DateTime parsedDate = DateFormat('dd-MMM-yyyy')
          .parse(_currentDate); // Adjust date format to your actual format
      DateTime newDate = parsedDate.add(Duration(days: days));
      _currentDate = DateFormat('dd-MMM-yyyy').format(newDate);
    });
  }

  String _formatDate(String date) {
    DateTime dateTime = DateFormat('dd-MMM-yyyy').parse(date);
    String day = DateFormat('EEE').format(dateTime).toUpperCase();
    String formattedDate = DateFormat('dd').format(dateTime);
    return '$formattedDate\n$day';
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
                          IconButton(
                            icon: Icon(
                              Icons.arrow_back_ios_outlined,
                              color: Color(0xfff2F52A2),
                            ),
                            onPressed: () => _changeDay(-1),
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
                            _currentDate,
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
                            onPressed: () => _changeDay(1),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text('Date',
                                style: TextStyle(
                                    fontSize: 11, color: Color(0xfff919191))),
                          ),
                          Expanded(
                            child: Text('Check-In',
                                style: TextStyle(
                                    fontSize: 11, color: Color(0xfff919191))),
                          ),
                          Expanded(
                            child: Text('Check-Out',
                                style: TextStyle(
                                    fontSize: 11, color: Color(0xfff919191))),
                          ),
                          Expanded(
                            child: Text('Working Hrs',
                                style: TextStyle(
                                    fontSize: 11, color: Color(0xfff919191))),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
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
                          Row(
                            children: [
                              Text(
                                widget.checkIn ?? "-----",
                                style: TextStyle(
                                  fontFamily: 'roboto',
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                widget.checkOut ?? "-----",
                                style: TextStyle(
                                  fontFamily: 'roboto',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            widget.workingHours,
                            style: TextStyle(
                              fontFamily: 'roboto',
                            ),
                          ),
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
