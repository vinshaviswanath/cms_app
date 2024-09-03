import 'package:animations/animations.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendance_detail_screen/info_dialogbox.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../data/models/data/getattendance_data.dart';

class AttendanceDetailPage extends StatefulWidget {
  final String date;
  final String? checkIn;
  final String? checkOut;
  final String workingHours;
  final bool? latein;
  final bool? earlyout;

  AttendanceDetailPage({
    required this.date,
    this.checkIn,
    this.checkOut,
    this.latein,
    this.earlyout,
    required this.workingHours,
  });

  @override
  State<AttendanceDetailPage> createState() => _AttendanceDetailPageState();
}

class _AttendanceDetailPageState extends State<AttendanceDetailPage> {
  late String _currentDate;
  GetAttendanceData? _attendance;

  @override
  void initState() {
    super.initState();
    _currentDate = widget.date;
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
            context.pop();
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
                          height: 190,
                          width: 160,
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
                                    widget.latein!
                                        ? Icons.error
                                        : Icons
                                            .subdirectory_arrow_right_rounded,
                                    color: widget.latein!
                                        ? Color(0XFFFFFB760)
                                        : Color(0XFFF00AFEF),
                                  ),
                                  Text(
                                    widget.checkIn ?? "-----",
                                    style: TextStyle(
                                        fontFamily: 'roboto',
                                        color: widget.latein!
                                            ? Color(0xfffFF4949)
                                            : Color(0xfff73CC73)),
                                  )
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
                                    widget.earlyout!
                                        ? Icons.error
                                        : Icons
                                            .subdirectory_arrow_right_rounded,
                                    color: widget.earlyout!
                                        ? Color(0XFFFFFB760)
                                        : Color(0XFFF00AFEF),
                                  ),
                                  Text(
                                    widget.checkOut ?? "-----",
                                    style: TextStyle(
                                        fontFamily: 'roboto',
                                        color: widget.earlyout!
                                            ? Color(0xfffFF4949)
                                            : Color(0xfff73CC73)),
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
                                  color: Color(0xfff3D3E8A),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: 50,
                      ),
                      SizedBox(height: 50),
                      if (widget.checkIn != null && widget.checkIn!.isNotEmpty)
                        if (widget.latein != null) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.latein!
                                    ? "Hey! You are "
                                    : "Great! You are ",
                                style: GoogleFonts.raleway(
                                  color: Color(0xfff2F52A2),
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                widget.latein! ? "Late " : "On-time!",
                                style: GoogleFonts.raleway(
                                  color: widget.latein!
                                      ? Color(0xfffFF4949)
                                      : Color(0xfff73CC73),
                                  fontSize: 14,
                                ),
                              ),
                              if (widget.latein!)
                                Text(
                                  "today!",
                                  style: GoogleFonts.raleway(
                                    color: Color(0xfff2F52A2),
                                    fontSize: 14,
                                  ),
                                ),
                            ],
                          ),
                        ] else
                          SizedBox.shrink(),
                    ],
                  ),
                ),
              ),
            ]),
          ),
          //  BottomContainer()
        ],
      ),
    );
  }
}
