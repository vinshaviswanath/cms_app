import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ActionDialogbox extends StatefulWidget {
  const ActionDialogbox({Key? key}) : super(key: key);

  @override
  State<ActionDialogbox> createState() => _ActionDialogboxState();
}

class _ActionDialogboxState extends State<ActionDialogbox> {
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
              'Saturday Off',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {},
            child: Text(
              'Sectional Holiday',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
        ],
      ),
    );
  }
}
