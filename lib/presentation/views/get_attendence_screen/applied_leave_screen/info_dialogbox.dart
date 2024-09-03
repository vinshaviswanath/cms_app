import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppliedLeaveDialogbox extends StatelessWidget {
  final Function(String) onFilterSelected;

  const AppliedLeaveDialogbox({Key? key, required this.onFilterSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {},
            child: Row(
                //   children: [
                //     SizedBox(
                //       width: 10,
                //     ),
                //     Icon(
                //       Icons.calendar_month,
                //       color: Color(0xFFF3D3E8A),
                //       size: 14,
                //     ),
                //     SizedBox(
                //       width: 5,
                //     ),
                //     Text(
                //       'Search by Date',
                //       style: GoogleFonts.raleway(
                //           fontSize: 14, color: Color(0XFFF707070)),
                //     ),
                //   ],
                ),
          ),
          // Divider(
          //   endIndent: 10,
          //   indent: 10,
          // ),
          GestureDetector(
            onTap: () {
              Navigator.of(context, rootNavigator: true).pop();

              onFilterSelected("Approved");
            },
            child: Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.check_circle_outlined,
                  color: Color(0XFFF6AB26A),
                  size: 14,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'Approved',
                  style: GoogleFonts.raleway(
                      fontSize: 14, color: Color(0XFFF707070)),
                ),
              ],
            ),
          ),
          Divider(
            endIndent: 10,
            indent: 10,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context, rootNavigator: true).pop();

              onFilterSelected("Pending");
            },
            child: Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.timelapse_rounded,
                  color: Color(0XFFFFCEA851),
                  size: 14,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'Pending',
                  style: GoogleFonts.raleway(
                      fontSize: 14, color: Color(0XFFF707070)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
