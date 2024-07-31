import 'dart:async';
import 'dart:convert';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/data/fetch_allonsite_data.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart' as launcher;

class CheckInPage extends StatefulWidget {
  final FetchAllOnsiteData onsite;

  CheckInPage({required this.onsite});

  @override
  State<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends State<CheckInPage> {
  bool isExpanded = false;
  Timer? _timer;
  int _seconds = 0;
  bool _isTimerRunning = false;
  String? _checkInDate;
  String? _checkInTime;
  bool _ischecked = false;

  void _checkboxchanged(bool? newValue) {
    setState(() {
      _ischecked = newValue ?? false;
    });
  }

  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  void _startTimer() {
    _timer?.cancel();
    setState(() {
      _seconds = 0;
      _isTimerRunning = true;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });

    _sendCheckInRequest();
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() {
      _isTimerRunning = false;
    });
  }

  void _sendCheckInRequest() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    final userId = prefs.getInt('userId');
    final now = DateTime.now();
    final formattedDate = DateFormat('dd-MM-yyyy').format(now);
    final formattedTime = DateFormat('hh:mm a').format(now);
    print('Time: $formattedTime');

    setState(() {
      _checkInDate = formattedDate;
      _checkInTime = formattedTime;
      dateController.text = formattedDate;
      timeController.text = formattedTime;
    });

    final siteId = prefs.getInt('site_id');

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final url = Uri.parse(
        'http://manvish.mnets.in/API/CommanAPIRequest.aspx/ReceiveRequest');
    final body = jsonEncode({
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "OnsitePunchIn"},
        {"Key": "UserID", "Value": userId},
        {"Key": "SiteID", "Value": siteId},
        {
          "Key": "EMPID",
          "Value": "[{\"EmpID\":7},{\"EmpID\":1036},{\"EmpID\":1037}]"
        },
        {"Key": "Date", "Value": formattedDate},
        {"Key": "Time", "Value": formattedTime}
      ]
    });

    try {
      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);

        print(responseData);
      } else {
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception: $e');
    }
// getuserprofile(empid);

//   }

//   Future<void>getuserprofile(String empid)async{
  }

  @override
  void dispose() {
    _timer?.cancel();
    dateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  String get _formattedTime {
    final hours = (_seconds ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((_seconds % 3600) ~/ 60).toString().padLeft(2, '0');
    final seconds = (_seconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  void _showCheckInDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Choose Co-Visitors',
            style: GoogleFonts.raleway(
                color: Color(0xfff2F52A2),
                fontWeight: FontWeight.bold,
                fontSize: 16),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Checkbox(value: _ischecked, onChanged: _checkboxchanged),
                  CircleAvatar(
                    radius: 13,
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text("exe"),
                ],
              ),
              Divider(
                indent: 0,
                endIndent: 0,
              ),
            ],
          ),
          actions: <Widget>[
            Center(
              child: SizedBox(
                height: 36,
                width: 86,
                child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      _startTimer();
                    },
                    child: Text(
                      "Done",
                      style: GoogleFonts.raleway(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    style: Theme.of(context).elevatedButtonTheme.style),
              ),
            )
          ],
        );
      },
    );
  }

  void _launchPhoneCall(String phoneNumber) async {
    String url = 'tel:$phoneNumber';
    Uri uri = Uri.parse(url);

    if (await launcher.canLaunchUrl(uri)) {
      await launcher.launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }

  // void _launchLocationInMaps(String place) async {
  //   try {
  //     final encodedQuery = Uri.encodeComponent(place);
  //     final url = 'https://www.google.com/maps/search/$encodedQuery';
  //     print("...................${encodedQuery}");

  //     final uri = Uri.parse(url);

  //     if (await canLaunchUrl(uri)) {
  //       await launchUrl(uri);
  //     } else {
  //       print('Could not launch $url');
  //     }
  //   } catch (e) {
  //     print('Error launching Google Maps: $e');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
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
          'Work Details',
          style: GoogleFonts.raleway(
              fontSize: 24,
              color: Color(0xfff2F52A2),
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28), topRight: Radius.circular(28)),
            ),
            height: double.infinity,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Customer Name :",
                    style: GoogleFonts.raleway(
                      color: Color(0XFFF98A6BE),
                      fontSize: 11,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    widget.onsite.customerName ?? "",
                    style: GoogleFonts.raleway(
                        color: Color(0xfff2F52A2),
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Contact Person :",
                    style: GoogleFonts.raleway(
                      color: Color(0XFFF98A6BE),
                      fontSize: 11,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '${widget.onsite.contactPerson}, ',
                        style: GoogleFonts.raleway(
                            color: Color(0XFFF98A6BE),
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        widget.onsite.contactNumber ?? "",
                        style: TextStyle(
                            fontFamily: 'Courier',
                            color: Color(0XFFF98A6BE),
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () {
                          _launchPhoneCall(widget.onsite.contactNumber ?? "");
                        },
                        child: CircleAvatar(
                          radius: 13,
                          backgroundColor: Color(0XFFF45C87E),
                          child: Icon(
                            Icons.call,
                            color: Colors.white,
                            size: 13,
                          ),
                        ),
                      ),
                      // SizedBox(
                      //   width: 8,
                      // ),
                      // GestureDetector(
                      //   onTap: () {
                      //     _launchLocationInMaps(widget.onsite.place ?? "");
                      //   },
                      //   child: CircleAvatar(
                      //     radius: 13,
                      //     backgroundColor: Color(0XFFF2F52A2),
                      //     child: Icon(
                      //       Icons.location_on_outlined,
                      //       color: Colors.white,
                      //       size: 13,
                      //     ),
                      //   ),
                      // )
                    ],
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  IntrinsicHeight(
                    child: Container(
                      width: width * 0.95,
                      // height: 29,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                        color: Color(0XFFFF4F5F7),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "Address :",
                                  style: GoogleFonts.raleway(
                                      color: Color(0XFFF98A6BE),
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isExpanded = !isExpanded;
                                    });
                                  },
                                  child: Icon(
                                    isExpanded
                                        ? Icons.keyboard_arrow_up_sharp
                                        : Icons.keyboard_arrow_down_sharp,
                                    color: Color(0xfff919191),
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Visibility(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                widget.onsite.place ?? "",
                                style: GoogleFonts.raleway(
                                    fontSize: 11, color: Color(0XFFF98A6BE)),
                              ),
                            ),
                            visible: isExpanded,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Task :",
                    style: GoogleFonts.raleway(
                        fontSize: 11, color: Color(0XFFF98A6BE)),
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Text(
                    widget.onsite.remarks ?? "",
                    style: GoogleFonts.raleway(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0XFFF2F52A2)),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    children: [
                      Text(
                        "Allocated by :",
                        style: GoogleFonts.raleway(
                            fontSize: 11, color: Color(0XFFF98A6BE)),
                      ),
                      Spacer(),
                      Text(
                        widget.onsite.allocatedBy ?? "",
                        style: GoogleFonts.raleway(
                            fontSize: 11, color: Color(0XFFF98A6BE)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        "Date :",
                        style: GoogleFonts.raleway(
                            fontSize: 11, color: Color(0XFFF98A6BE)),
                      ),
                      Spacer(),
                      Text(
                        _checkInDate ?? "",
                        style: TextStyle(
                            fontFamily: 'courier',
                            fontSize: 11,
                            color: Color(0XFFF98A6BE)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        "Status :",
                        style: GoogleFonts.raleway(
                            fontSize: 11, color: Color(0XFFF98A6BE)),
                      ),
                      Spacer(),
                      IntrinsicWidth(
                        child: Container(
                          height: 18,
                          decoration: BoxDecoration(
                            color: statusDisplay
                                .getStatusColor(widget.onsite.status),
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(
                              color: statusDisplay
                                  .getStatusBorderColor(widget.onsite.status),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '   ${widget.onsite.status}   ',
                              style: TextStyle(
                                color: Color(0xFFF7B7B7B),
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        "Co-Visitors ",
                        style: GoogleFonts.raleway(
                            fontSize: 11, color: Color(0XFFF98A6BE)),
                      ),
                      Spacer(),
                      Text(
                        "exe",
                        style: GoogleFonts.raleway(
                            fontSize: 11, color: Color(0XFFF98A6BE)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.alarm_on,
                        size: 20,
                        color: Color(0xfff2F52A2),
                      ),
                      SizedBox(
                        width: 2,
                      ),
                      Text(
                        "Checked In :",
                        style: GoogleFonts.raleway(
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            color: Color(0XFFF98A6BE)),
                      ),
                      Text(
                        _checkInTime ?? "",
                        style: TextStyle(
                            fontFamily: 'courier',
                            fontSize: 11,
                            color: Color(0XFFF98A6BE)),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Center(
                      child: Column(
                    children: [
                      Text(
                        "Duration",
                        style:
                            TextStyle(color: Color(0XFFF98A6BE), fontSize: 11),
                      ),
                      SizedBox(height: 10),
                      Text(
                        _formattedTime,
                        style: TextStyle(
                            fontFamily: 'courier',
                            fontSize: 24,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 37,
                        width: 150,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_isTimerRunning) {
                              _stopTimer();
                            } else {
                              _showCheckInDialog();
                            }
                          },
                          child: Text(
                            _isTimerRunning ? "Check-Out" : "Check-In",
                            style: GoogleFonts.raleway(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isTimerRunning
                                ? Colors.red
                                : Theme.of(context)
                                        .elevatedButtonTheme
                                        .style!
                                        .copyWith(
                                          backgroundColor:
                                              MaterialStatePropertyAll(
                                            Color(0XFFF45C87E),
                                          ),
                                        )
                                        .backgroundColor
                                        ?.resolve({MaterialState.pressed}) ??
                                    Color(0XFFF45C87E),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      )
                    ],
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
