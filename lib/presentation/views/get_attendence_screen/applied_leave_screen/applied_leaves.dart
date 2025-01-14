import 'package:animations/animations.dart';

import 'package:cms/presentation/logic/applied_leaves_provider.dart';
import 'package:cms/presentation/views/get_attendence_screen/applied_leave_screen/info_dialogbox.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/contants.dart';

class AppliedLeavesPage extends StatefulWidget {
  @override
  _AppliedLeavesPageState createState() => _AppliedLeavesPageState();
}

class _AppliedLeavesPageState extends State<AppliedLeavesPage> {
  String? _currentStatusFilter;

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

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final appliedleaveprovider = Provider.of<AppliedLeaveProvider>(context);
    Status statusDisplay = Status();
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            //  context.pushNamed("attendance");
            Navigator.pop(context);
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
                        height: 80,
                        width: 150,
                        child: AppliedLeaveDialogbox(
                          onFilterSelected: (status) {
                            setState(() {
                              _currentStatusFilter = status;
                              appliedleaveprovider.setSelectedStatus(status);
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
                    Icons.tune_outlined,
                    color: Color(0xfff2F52A2),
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

                  appliedleaveprovider.setSelectedStatus(null);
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
                  child: Consumer<AppliedLeaveProvider>(
                      builder: (context, appliedleaveprovder, child) {
                    final appliedleavedata =
                        appliedleaveprovder.filteredAppliedLeaves;

                    if (appliedleavedata.isNotEmpty) {
                      return ListView.builder(
                        itemCount: appliedleavedata.length,
                        itemBuilder: (context, index) {
                          final leavedata = appliedleavedata[index];
                          if (leavedata == null || appliedleavedata.isEmpty) {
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
                                  .parse(leavedata.leaveStartDate!));
                          final currentYear = DateFormat('yyyy').format(
                              DateFormat('dd-MMM-yyyy')
                                  .parse(leavedata.leaveStartDate!));
                          bool showMonthDivider = false;
                          if (index == 0) {
                            showMonthDivider =
                                true; // Always show for the first item
                          } else {
                            final previousMonth = DateFormat('MMM').format(
                                DateFormat('dd-MMM-yyyy').parse(
                                    appliedleavedata[index - 1]
                                        .leaveStartDate!));

                            final previousYear = DateFormat('yyyy').format(
                                DateFormat('dd-MMM-yyyy').parse(
                                    appliedleavedata[index - 1]
                                        .leaveStartDate!));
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
                                    padding: const EdgeInsets.only(
                                        left: 20, right: 5),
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
                                                      text: _formatDate(leavedata
                                                              .leaveStartDate!)
                                                          .split('\n')[0],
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
                                                      text: _formatDate(leavedata
                                                              .leaveStartDate!)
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
                                                            leavedata.reason!,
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
                                                                  "leavedetail",
                                                                  extra: {
                                                                    'leaves':
                                                                        leavedata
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
                                                      'Leave Type:${leavedata.leavetype}',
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
                                                                    leavedata
                                                                        .status),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        9),
                                                            border: Border.all(
                                                              color: statusDisplay
                                                                  .getStatusBorderColor(
                                                                      leavedata
                                                                          .status),
                                                            ),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              '${leavedata.status}',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFFF7B7B7B),
                                                                fontSize: 11,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Spacer(),
                                                        Container(
                                                          width: 60,
                                                          height: 18,
                                                          decoration:
                                                              BoxDecoration(
                                                            border: Border.all(
                                                              color: (leavedata
                                                                              .morningHalf ==
                                                                          "Yes" ||
                                                                      leavedata
                                                                              .noonHalf ==
                                                                          "Yes")
                                                                  ? Color(
                                                                      0xfff00AFEF)
                                                                  : Color(
                                                                      0xfff2F52A2),
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: Text(
                                                            (leavedata.morningHalf ==
                                                                        "Yes" ||
                                                                    leavedata
                                                                            .noonHalf ==
                                                                        "Yes")
                                                                ? "  Half Day  "
                                                                : "  Full Day  ",
                                                            style: GoogleFonts
                                                                .raleway(
                                                              color: (leavedata
                                                                              .morningHalf ==
                                                                          "Yes" ||
                                                                      leavedata
                                                                              .noonHalf ==
                                                                          "Yes")
                                                                  ? Color(
                                                                      0xfff00AFEF)
                                                                  : Color(
                                                                      0xfff2F52A2),
                                                              fontSize: 11,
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
