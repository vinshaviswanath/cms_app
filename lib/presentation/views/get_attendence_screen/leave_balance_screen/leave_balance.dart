import 'package:cms/presentation/views/get_attendence_screen/attendance.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../data/models/data/leave_balance_data.dart';
import '../../../logic/leave_balance_provider.dart';

class LeaveBalancePage extends StatefulWidget {
  @override
  _LeaveBalancePageState createState() => _LeaveBalancePageState();
}

class _LeaveBalancePageState extends State<LeaveBalancePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<LeaveBalanceProvider>(context, listen: false)
          .fetchLeaveBalances();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Leave Balances'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => AttendancePage(),
            ));
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
              child: Stack(
            children: [
              Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Consumer<LeaveBalanceProvider>(
                  builder: (context, provider, child) {
                    final leaveBalances = provider.leaveBalance?.data ?? [];

                    if (leaveBalances.isEmpty) {
                      return Center(
                          child: Text('No leave balances available.'));
                    }

                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Column(
                          children: [
                            Table(
                              border: TableBorder(
                                horizontalInside: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                verticalInside: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                top: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                bottom: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                left: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                                right: BorderSide(
                                  width: 1,
                                  color: Color(0xfffEAEAEA),
                                ),
                              ),
                              columnWidths: {
                                0: FlexColumnWidth(0.2),
                                1: FlexColumnWidth(0.5),
                                2: FlexColumnWidth(0.35),
                              },
                              children: [
                                TableRow(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('Sl No',
                                          style: TextStyle(fontSize: 13),
                                          textAlign: TextAlign.center),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('Leave Type',
                                          style: TextStyle(fontSize: 13),
                                          textAlign: TextAlign.center),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text('Leave Balance',
                                          style: TextStyle(fontSize: 13),
                                          textAlign: TextAlign.center),
                                    ),
                                  ],
                                ),
                                ...leaveBalances.asMap().entries.map((entry) {
                                  int index =
                                      entry.key + 1; // For serial number
                                  LeaveBalanceData leaveBalance = entry.value;
                                  return TableRow(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(index.toString(),
                                            style: GoogleFonts.raleway(
                                                fontSize: 12,
                                                color: Color(0xfff919191)),
                                            textAlign: TextAlign.center),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                            leaveBalance.leaveType ?? '',
                                            style: GoogleFonts.raleway(
                                                fontSize: 12,
                                                color: Color(0xfff919191)),
                                            textAlign: TextAlign.center),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                            (leaveBalance.leaveBalance! % 1 ==
                                                    0)
                                                ? leaveBalance.leaveBalance!
                                                    .toInt()
                                                    .toString()
                                                : leaveBalance.leaveBalance
                                                    .toString(),
                                            style: GoogleFonts.raleway(
                                                fontSize: 12,
                                                color: Color(0xfff919191)),
                                            textAlign: TextAlign.center),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          )),
        ],
      ),
    );
  }
}
