import 'package:cms/presentation/views/get_attendence_screen/leave_balance_screen/leave_balance.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../applied_leave_screen/applied_leaves.dart';

class LeaveDialogbox extends StatefulWidget {
  const LeaveDialogbox({Key? key}) : super(key: key);

  @override
  State<LeaveDialogbox> createState() => _LeaveDialogboxState();
}

class _LeaveDialogboxState extends State<LeaveDialogbox> {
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
                builder: (context) => AppliedLeavesPage(),
              ));
            },
            child: Text(
              'Applied Leaves',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
          Divider(),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => LeaveBalancePage(),
              ));
            },
            child: Text(
              'Leave Balance',
              style:
                  GoogleFonts.raleway(fontSize: 14, color: Color(0XFFF707070)),
            ),
          ),
        ],
      ),
    );
  }
}
