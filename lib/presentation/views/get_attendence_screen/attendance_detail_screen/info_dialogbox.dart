import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AttendancedetailDialogbox extends StatefulWidget {
  const AttendancedetailDialogbox({Key? key}) : super(key: key);

  @override
  State<AttendancedetailDialogbox> createState() =>
      _AttendancedetailDialogboxState();
}

class _AttendancedetailDialogboxState extends State<AttendancedetailDialogbox> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {},
            child: Text(
              'Onsite Marking',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {},
            child: Text(
              'Work From Home',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {},
            child: Text(
              'Punching Missed',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {},
            child: Text(
              'Permitted Leave',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {},
            child: Text(
              'Leave',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
        ],
      ),
    );
  }
}
