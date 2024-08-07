import 'package:cms/presentation/views/get_attendence_screen/attendace_approval_screen/attendance_list_screen/attendance_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AttendaceListDialogbox extends StatefulWidget {
  const AttendaceListDialogbox({Key? key}) : super(key: key);

  @override
  State<AttendaceListDialogbox> createState() => _AttendaceListDialogboxState();
}

class _AttendaceListDialogboxState extends State<AttendaceListDialogbox> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => AttendanceListPage(),
              ));
            },
            child: Text(
              'Attendance List',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
        ],
      ),
    );
  }
}
