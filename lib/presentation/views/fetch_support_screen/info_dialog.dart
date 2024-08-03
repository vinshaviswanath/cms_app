import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SupportDialogbox extends StatefulWidget {
  const SupportDialogbox({Key? key}) : super(key: key);

  @override
  State<SupportDialogbox> createState() => _SupportDialogboxState();
}

class _SupportDialogboxState extends State<SupportDialogbox> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          GestureDetector(
            onTap: () async {},
            child: Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.calendar_month,
                  color: Color(0xFFF3D3E8A),
                  size: 14,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'Search by Date',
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
              Navigator.of(context).pop();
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
                  'Completed',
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
              Navigator.of(context).pop();
            },
            child: Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.back_hand_rounded,
                  color: Color(0XFFFE57979),
                  size: 14,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'On Hold',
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
              Navigator.of(context).pop();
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
          Divider(
            endIndent: 10,
            indent: 10,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Row(
              children: [
                SizedBox(
                  width: 10,
                ),
                Icon(
                  Icons.cancel_outlined,
                  color: Color(0XFFF8F8F8F),
                  size: 14,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  'Cancelled',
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
