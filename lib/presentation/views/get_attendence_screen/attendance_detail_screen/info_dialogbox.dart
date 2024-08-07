import 'package:cms/presentation/views/get_attendence_screen/attendace_approval_screen/attendance_approval_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AttendancedetailDialogbox extends StatefulWidget {
  final String date;
  const AttendancedetailDialogbox({Key? key, required this.date})
      : super(key: key);

  @override
  State<AttendancedetailDialogbox> createState() =>
      _AttendancedetailDialogboxState();
}

class _AttendancedetailDialogboxState extends State<AttendancedetailDialogbox> {
  void _navigateToApprovalPage(
      BuildContext context, String leaveType, String date) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AttendanceApproval(
          leaveType: leaveType,
          date: date,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              _navigateToApprovalPage(context, 'Onsite Marking', widget.date);
            },
            child: Text(
              'Onsite Marking',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {
              _navigateToApprovalPage(context, 'Work From Home', widget.date);
            },
            child: Text(
              'Work From Home',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {
              _navigateToApprovalPage(context, 'Punching Missed', widget.date);
            },
            child: Text(
              'Punching Missed',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {
              _navigateToApprovalPage(context, 'Permitted Leave', widget.date);
            },
            child: Text(
              'Permitted Leave',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {
              _navigateToApprovalPage(context, 'Saturday Off', widget.date);
            },
            child: Text(
              'Saturday Off',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
        ],
      ),
    );
  }
}
