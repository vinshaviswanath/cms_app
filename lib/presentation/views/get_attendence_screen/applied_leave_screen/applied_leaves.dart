import 'package:animations/animations.dart';
import 'package:cms/presentation/logic/applied_leaves_provider.dart';
import 'package:cms/presentation/views/get_attendence_screen/applied_leave_screen/info_dialogbox.dart';
import 'package:cms/presentation/views/get_attendence_screen/applied_leave_screen/leave_detailpage.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendance.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/contants.dart';

class AppliedLeavesPage extends StatefulWidget {
  @override
  _AppliedLeavesPageState createState() => _AppliedLeavesPageState();
}

class _AppliedLeavesPageState extends State<AppliedLeavesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppliedLeaveProvider>(context, listen: false).appliedleaves();
    });
  }

  String _formatDate(String date) {
    DateTime dateTime = DateFormat('dd-MMM-yyyy').parse(date);
    String day = DateFormat('EEE').format(dateTime).toUpperCase();
    String formattedDate = DateFormat('dd').format(dateTime);
    return '$formattedDate\n$day';
  }

  String _getDayType(bool startHalfDay, bool endHalfDay) {
    if (startHalfDay || endHalfDay) {
      return 'Half Day';
    }
    return 'Full Day';
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    Status statusDisplay = Status();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => AttendancePage()));
          },
        ),
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            Text(
              'Applied Leaves',
              style: GoogleFonts.raleway(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3E8A),
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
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
                        height: 119,
                        width: 199,
                        child: AppliedLeaveDialogbox(),
                      ),
                    ),
                  ),
                );
              },
              child: Container(
                width: 39,
                height: 39,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.sort,
                    size: Theme.of(context).iconTheme.copyWith(size: 18).size,
                  ),
                ),
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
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
            child: Consumer<AppliedLeaveProvider>(
                builder: (context, appliedleaveprovder, child) {
              final appliedleavedata = appliedleaveprovder.leaves?.data;
              if (appliedleavedata != null) {
                return ListView.builder(
                  itemCount: appliedleavedata.length,
                  itemBuilder: (context, index) {
                    final leavedata = appliedleavedata[index];

                    return Padding(
                      padding: const EdgeInsets.only(left: 23),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {},
                            child: Row(
                              children: [
                                Container(
                                  width: 55,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    color: containerColors[
                                        index % containerColors.length],
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text.rich(TextSpan(children: [
                                      TextSpan(
                                        text: _formatDate(
                                                leavedata.leaveStartDate!)
                                            .split('\n')[0],
                                        // Date part
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontFamily: 'roboto',
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          height: 1.0,
                                        ),
                                      ),
                                      TextSpan(
                                        text: '\n',
                                        style: TextStyle(
                                            height:
                                                0.8), // New line between date and day
                                      ),
                                      TextSpan(
                                        text: _formatDate(
                                                leavedata.leaveStartDate!)
                                            .split('\n')[1], // Day part
                                        style: GoogleFonts.raleway(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ])),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              leavedata.reason!,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: 15, top: 5),
                                            child: GestureDetector(
                                              onTap: () {
                                                Navigator.of(context)
                                                    .push(MaterialPageRoute(
                                                  builder: (context) =>
                                                      LeaveDetailpage(
                                                          leavedetail:
                                                              leavedata),
                                                ));
                                              },
                                              child: CircleAvatar(
                                                backgroundColor:
                                                    Color(0xFFFD1D1D1),
                                                radius: 12,
                                                child: Icon(
                                                  Icons.arrow_forward_ios,
                                                  color: Theme.of(context)
                                                      .iconTheme
                                                      .copyWith(
                                                          color: Colors.white)
                                                      .color,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        'Leave Type:${leavedata.leavetype}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            'Status: ',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                          Container(
                                            height: 18,
                                            width: 68,
                                            decoration: BoxDecoration(
                                              color:
                                                  statusDisplay.getStatusColor(
                                                      leavedata.status),
                                              borderRadius:
                                                  BorderRadius.circular(9),
                                              border: Border.all(
                                                color: statusDisplay
                                                    .getStatusBorderColor(
                                                        leavedata.status),
                                              ),
                                            ),
                                            child: Center(
                                              child: Text(
                                                '${leavedata.status}',
                                                style: TextStyle(
                                                  color: Color(0xFFF7B7B7B),
                                                  fontSize: 11,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        'Day Type: ',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            indent: 10,
                            endIndent: 10,
                            color: Color(0xFFFD1D1D1),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }
              return Center(
                child: CircularProgressIndicator(),
              );
            }),
          ),
          //        ),
        ],
      ),
    );
  }
}
