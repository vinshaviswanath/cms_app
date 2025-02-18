import 'package:animations/animations.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendace_approval_screen/attendance_list_screen/info_dialogBox.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/contants.dart';
import '../../../../logic/attendance_list_propvider.dart';
import '../../attendance.dart';

class AttendanceListPage extends StatefulWidget {
  @override
  _AttendanceListPageState createState() => _AttendanceListPageState();
}

class _AttendanceListPageState extends State<AttendanceListPage> {
  String? _currentStatusFilter;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AttendanceListProvider>(context, listen: false)
          .attendancelist();
    });
  }

  String _formatDate(String date) {
    DateTime dateTime = DateFormat('dd-MMM-yyyy').parse(date);
    String day = DateFormat('EEE').format(dateTime).toUpperCase();
    String formattedDate = DateFormat('dd').format(dateTime);
    return '$formattedDate\n$day';
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final attendancelistprovider = Provider.of<AttendanceListProvider>(context);
    Status statusDisplay = Status();
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: WidgetStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            Text(
              'Attendance List',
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
                        height: 80,
                        width: 150,
                        child: AttendanceListDialogbox(
                          onFilterSelected: (status) {
                            setState(() {
                              _currentStatusFilter = status;
                              attendancelistprovider.setSelectedStatus(status);
                            });
                          },
                        ),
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
      body: Column(
        children: [
          if (_currentStatusFilter != null)
            GestureDetector(
              onTap: () {
                setState(() {
                  _currentStatusFilter = null;
                  attendancelistprovider.setSelectedStatus(null);
                });
              },
              child: IntrinsicWidth(
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                      color: Color(0xfff2F52A2),
                      borderRadius: BorderRadius.circular(32)),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          ' $_currentStatusFilter',
                          style: GoogleFonts.raleway(
                              color: Colors.white, fontSize: 12),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        CircleAvatar(
                          backgroundColor: Color(0xfff00AFEF),
                          radius: 7,
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 10,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          SizedBox(
            height: 10,
          ),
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
                  child: Consumer<AttendanceListProvider>(
                      builder: (context, attendancelistprovder, child) {
                    final attendanceLists =
                        attendancelistprovder.filteredAttendancelist;
                    if (attendanceLists.isNotEmpty) {
                      return ListView.builder(
                        itemCount: attendanceLists.length,
                        itemBuilder: (context, index) {
                          final attendancelistdata = attendanceLists[index];
                          if (attendancelistdata == null ||
                              attendanceLists.isEmpty) {
                            return Center(
                              child: Text(
                                'Not result found..',
                                style: GoogleFonts.raleway(
                                  fontSize: 16,
                                  color: Color(0xFF3D3E8A),
                                ),
                              ),
                            );
                          }

                          final currentMonth = DateFormat('MMM').format(
                              DateFormat('dd-MMM-yyyy')
                                  .parse(attendancelistdata.date!));
                          final currentYear = DateFormat('yyyy').format(
                              DateFormat('dd-MMM-yyyy')
                                  .parse(attendancelistdata.date!));
                          bool showMonthDivider = false;
                          if (index == 0) {
                            showMonthDivider =
                                true; // Always show for the first item
                          } else {
                            final previousMonth = DateFormat('MMM').format(
                                DateFormat('dd-MMM-yyyy')
                                    .parse(attendanceLists[index - 1].date!));

                            final previousYear = DateFormat('yyyy').format(
                                DateFormat('dd-MMM-yyyy')
                                    .parse(attendanceLists[index - 1].date!));
                            if (currentMonth != previousMonth ||
                                currentYear != previousYear) {
                              showMonthDivider =
                                  true; // Show divider if month or year changes
                            }
                          }
                          return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (showMonthDivider)
                                  Padding(
                                    padding: const EdgeInsets.all(2),
                                    child: Center(
                                      child: Text(
                                        '$currentMonth $currentYear',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall!
                                            .copyWith(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                Padding(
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
                                                  color: containerColors[index %
                                                      containerColors.length],
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                                child: Center(
                                                  child: Text.rich(
                                                      TextSpan(children: [
                                                    TextSpan(
                                                      text: _formatDate(
                                                              attendancelistdata
                                                                  .date!)
                                                          .split('\n')[0],
                                                      // Date part
                                                      style: TextStyle(
                                                        fontSize: 24,
                                                        fontFamily: 'roboto',
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                                              attendancelistdata
                                                                  .date!)
                                                          .split(
                                                              '\n')[1], // Day part
                                                      style:
                                                          GoogleFonts.raleway(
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
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Flexible(
                                                          child: Text(
                                                            attendancelistdata
                                                                .remark!,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  right: 15,
                                                                  top: 5),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              context.pushNamed(
                                                                  "attendancelistdetail",
                                                                  extra: {
                                                                    'attendancelistdetail':
                                                                        attendancelistdata
                                                                  });
                                                            },
                                                            child: CircleAvatar(
                                                              backgroundColor:
                                                                  Color(
                                                                      0xFFFD1D1D1),
                                                              radius: 12,
                                                              child: Icon(
                                                                Icons
                                                                    .arrow_forward_ios,
                                                                color: Theme.of(
                                                                        context)
                                                                    .iconTheme
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white)
                                                                    .color,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Text(
                                                      'Attendance Type:${attendancelistdata.requestType}',
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodySmall,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Text(
                                                          'Status: ',
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodySmall,
                                                        ),
                                                        Container(
                                                          height: 18,
                                                          width: 68,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: statusDisplay
                                                                .getStatusColor(
                                                                    attendancelistdata
                                                                        .status),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        9),
                                                            border: Border.all(
                                                              color: statusDisplay
                                                                  .getStatusBorderColor(
                                                                      attendancelistdata
                                                                          .status),
                                                            ),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              '${attendancelistdata.status}',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFFF7B7B7B),
                                                                fontSize: 11,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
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
                                    )),
                              ]);
                        },
                      );
                    }
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                            height: 150,
                            width: 150,
                            child: Image.asset("assets/images/9264822.jpg")),
                        Text(
                          'No result found..',
                          style: GoogleFonts.raleway(
                            fontSize: 10,
                            color: Color(0xFF3D3E8A),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                //        ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
