import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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
      child: GestureDetector(
        onTap: () {
          Navigator.of(context, rootNavigator: true).pop();

          context.pushNamed("attendancelist");
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Attendance List',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ],
        ),
      ),
    );
  }
}
