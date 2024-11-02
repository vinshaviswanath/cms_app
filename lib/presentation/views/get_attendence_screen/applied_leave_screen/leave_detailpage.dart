import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/data/applied_leaves_data.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LeaveDetailpage extends StatelessWidget {
  AppliedLeavesData leavedetail;

  LeaveDetailpage({required this.leavedetail});

  @override
  Widget build(BuildContext context) {
    Status statusDisplay = Status();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF2F5FC),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          '${leavedetail.leaveStartDate}',
          style: TextStyle(
            fontSize: 24,
            fontFamily: 'roboto',
            color: Color(0xFF3D3E8A),
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28)),
              ),
              height: MediaQuery.of(context).size.height * 0.730,
              width: double.infinity,
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.065),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Text(
                      leavedetail.reason ?? "",
                      style: GoogleFonts.raleway(
                          color: Color(0XFFF3D3E8A),
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25),
                    child: Row(
                      children: [
                        Text("Leave Type : ",
                            style: GoogleFonts.raleway(
                              color: Color(0xfff98A6BE),
                              fontSize: 11,
                            )),
                        SizedBox(
                          width: 5,
                        ),
                        Text('${leavedetail.leavetype}',
                            style: GoogleFonts.raleway(
                                color: Color(0xfff98A6BE),
                                fontSize: 11,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25),
                    child: Row(
                      children: [
                        Text("Date Applied : ",
                            style: GoogleFonts.raleway(
                              color: Color(0xfff98A6BE),
                              fontSize: 11,
                            )),
                        SizedBox(
                          width: 5,
                        ),
                        Text('${leavedetail.createdOn}',
                            style: TextStyle(
                              fontFamily: 'roboto',
                              color: Color(0XFFF3D3E8A),
                              fontSize: 13,
                            )),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25),
                    child: Row(
                      children: [
                        Text("Leave Start : ",
                            style: GoogleFonts.raleway(
                              color: Color(0xfff98A6BE),
                              fontSize: 11,
                            )),
                        SizedBox(
                          width: 5,
                        ),
                        Text('${leavedetail.leaveStartDate}',
                            style: TextStyle(
                              fontFamily: 'roboto',
                              color: Color(0XFFF3D3E8A),
                              fontSize: 13,
                            )),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  if (leavedetail.leaveEndDate != leavedetail.leaveEndDate)
                    Padding(
                      padding: const EdgeInsets.only(left: 25),
                      child: Row(
                        children: [
                          Text("Leave End : ",
                              style: GoogleFonts.raleway(
                                color: Color(0xfff98A6BE),
                                fontSize: 11,
                              )),
                          SizedBox(
                            width: 5,
                          ),
                          Text('${leavedetail.leaveEndDate}',
                              style: TextStyle(
                                fontFamily: 'roboto',
                                color: Color(0XFFF3D3E8A),
                                fontSize: 13,
                              )),
                        ],
                      ),
                    ),
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 25),
                    child: Row(
                      children: [
                        Text(
                          "Status : ",
                          style: GoogleFonts.raleway(
                            color: Color(0XFFF98A6BE),
                            fontSize: 11,
                          ),
                        ),
                        Container(
                          height: 18,
                          width: 68,
                          decoration: BoxDecoration(
                            color: statusDisplay
                                .getStatusColor(leavedetail.status),
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(
                              color: statusDisplay
                                  .getStatusBorderColor(leavedetail.status),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '${leavedetail.status}',
                              style: TextStyle(
                                color: Color(0xFFF7B7B7B),
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Divider(
                    indent: 20,
                    endIndent: 20,
                    color: Color(0xFFFD1D1D1),
                  ),
                  if (leavedetail.status == 'Approved') ...[
                    Padding(
                      padding: const EdgeInsets.only(left: 25),
                      child: Row(
                        children: [
                          Text("Approved On : ",
                              style: GoogleFonts.raleway(
                                color: Color(0xfff98A6BE),
                                fontSize: 11,
                              )),
                          SizedBox(
                            width: 5,
                          ),
                          Text('${leavedetail.actionOn ?? ""}',
                              style: TextStyle(
                                fontFamily: 'roboto',
                                color: Color(0XFFF3D3E8A),
                                fontSize: 13,
                              )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 25),
                      child: Row(
                        children: [
                          Text("Approved By : ",
                              style: GoogleFonts.raleway(
                                color: Color(0xfff98A6BE),
                                fontSize: 11,
                              )),
                          SizedBox(
                            width: 5,
                          ),
                          Text('${leavedetail.actionBy ?? ""}',
                              style: GoogleFonts.raleway(
                                color: Color(0xfff98A6BE),
                                fontSize: 10,
                              )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text("Details :",
                                  style: GoogleFonts.raleway(
                                      color: Color(0XFFF2F52A2),
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold))),
                          IntrinsicHeight(
                            child: Container(
                              width: double.infinity,
                              child: Text(
                                leavedetail.appRemark!,
                                style: GoogleFonts.raleway(
                                    fontSize: 12, color: Color(0XFFF98A6BE)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                child: Center(
                  child: Text(
                    leavedetail.leaveStartDate!.isNotEmpty
                        ? leavedetail.leaveStartDate!.substring(0, 2)
                        : "!",
                    style: TextStyle(
                      fontFamily: 'roboto',
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 50,
                    ),
                  ),
                ),
                height: MediaQuery.of(context).size.height * 0.113,
                width: MediaQuery.of(context).size.width * 0.241,
                decoration: BoxDecoration(
                    color: Color(0xFFA2BAFF),
                    borderRadius: BorderRadius.circular(18)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
