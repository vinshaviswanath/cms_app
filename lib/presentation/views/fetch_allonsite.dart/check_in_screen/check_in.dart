import 'dart:async';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/data/fetch_allonsite_data.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart' as launcher;

import '../../../../domain/request/checkin_request.dart';
import '../../../../domain/request/checkout_request.dart';
import '../../../logic/onsite_provider.dart';

class CheckInPage extends StatefulWidget {
  final FetchAllOnsiteData onsite;

  CheckInPage({required this.onsite});

  @override
  State<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends State<CheckInPage> {
  bool isCheckedIn = false;
  bool isCheckOut = false;
  bool isTimerRunning = false;
  Timer? _timer;
  bool isExpanded = false;
  int _seconds = 0;
  String totalDuration = '';
  String? checkInTime = '';
  String? checkOutTime = '';
  DateTime? checkInDate;
  DateTime? checkOutDate;
  List<String> executives = ['Executive 1', 'Executive 2', 'Executive 3'];
  List<bool> selectedExecutives = [false, false, false];
  bool isCheckoutDone = false;
  final TextEditingController remarkController = TextEditingController();

  void _startTimer() {
    setState(() {
      isTimerRunning = true;
      checkInDate = DateTime.now();
      checkInTime = DateFormat('hh:mm a').format(checkInDate!);
    });
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() {
      isTimerRunning = false;
      checkOutDate = DateTime.now();
      checkOutTime = DateFormat('hh:mm a').format(checkOutDate!);
    });
  }

  // String _calculateTotalDuration() {
  //   DateTime checkIn = widget.onsite.inTime;
  //   DateTime checkOut = widget.onsite.outTime;
  //   print("in......${checkIn}");
  //   print("out.${checkOut}");

  //   Duration difference = checkOut.difference(checkIn);
  //   print("diffrence........${difference}");
  //   return _formatDuration(difference.inHours, difference.inMinutes % 60,
  //       difference.inSeconds % 60);
  // }

  String _formatDuration(int hours, int minutes, int seconds) {
    return '${hours.toString().padLeft(2, '0')}hr ${minutes.toString().padLeft(2, '0')}min ${seconds.toString().padLeft(2, '0')}sec';
  }

  Widget _buildDurationText(int hours, int minutes, int seconds) {
    List<InlineSpan> spans = [];
    if (hours > 0) {
      spans.add(
        TextSpan(
          text: '${hours.toString().padLeft(2, '0')}',
          style: TextStyle(
            fontFamily: 'roboto',
            fontSize: 50, // Value size
            color: Color(0XFFF98A6BE),
          ),
        ),
      );
      spans.add(
        TextSpan(
          text: 'hr ',
          style: TextStyle(
            fontFamily: 'roboto',
            fontSize: 22, // Label size
            color: Color(0XFFF98A6BE),
          ),
        ),
      );
    }

    if (minutes > 0 || hours > 0) {
      spans.add(
        TextSpan(
          text: '${minutes.toString().padLeft(2, '0')}',
          style: TextStyle(
            fontFamily: 'roboto',
            fontSize: 50, // Value size
            color: Color(0XFFF98A6BE),
          ),
        ),
      );
      spans.add(
        TextSpan(
          text: 'min ',
          style: TextStyle(
            fontFamily: 'roboto',
            fontSize: 22, // Label size
            color: Color(0XFFF98A6BE),
          ),
        ),
      );
    }

    if (seconds > 0 || minutes > 0 || hours > 0) {
      spans.add(
        TextSpan(
          text: '${seconds.toString().padLeft(2, '0')}',
          style: TextStyle(
            fontFamily: 'roboto',
            fontSize: 50, // Value size
            color: Color(0XFFF98A6BE),
          ),
        ),
      );
      spans.add(
        TextSpan(
          text: 'sec',
          style: TextStyle(
            fontFamily: 'roboto',
            fontSize: 22, // Label size
            color: Color(0XFFF98A6BE),
          ),
        ),
      );
    }

    return RichText(
      text: TextSpan(
        children: spans,
        style: TextStyle(
          fontFamily: 'roboto',
          color: Color(0XFFF98A6BE),
        ),
      ),
    );
  }

  Future<void> _showExecutiveDialog() async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Allocate Executives'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: executives.asMap().entries.map((entry) {
              int index = entry.key;
              String executive = entry.value;
              return CheckboxListTile(
                title: Text(executive),
                value: selectedExecutives[index],
                onChanged: (bool? value) {
                  setState(() {
                    selectedExecutives[index] = value ?? false;
                  });
                },
              );
            }).toList(),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _startTimer();
                _checkedIn();
              },
              child: Text('Done'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _checkIn() async {
    _showExecutiveDialog();
  }

  Future<void> _checkOut() async {
    _stopTimer();
    setState(() {
      isCheckOut = true;
      isCheckoutDone = true;
      checkOutDate = DateTime.now();
      checkOutTime = DateFormat('hh:mm a').format(checkOutDate!);
      //  totalDuration = _calculateTotalDuration();
      print("total ....................${totalDuration}");
    });
    await _checkedOut();
  }

  Future<void> _checkedIn() async {
    final checkinRequest = CheckinRequest(
        empid: "",
        date: checkInDate!,
        time: checkInTime!,
        siteId: widget.onsite.id!);
    print("checinreq...............${checkinRequest}");

    final onsiteProvider = Provider.of<OnsiteProvider>(context, listen: false);
    final response = await onsiteProvider.sendCheckInRequest(checkinRequest);

    print("response messeage...............${response?.message}");
    if (response != null && response.status == 1) {
      setState(() {
        isCheckedIn = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.message ?? "Check-in successful")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response?.message ?? "Check-in failed")),
      );
    }
  }

  Future<void> _checkedOut() async {
    print("/////////////");
    if (checkOutDate == null) {
      print('no checkoutdate');
    } else {
      print(checkOutDate);
    }
    if (checkOutDate == null) {
      print("no checkoutdate");
    } else {
      print(checkOutDate);
    }

    _stopTimer();
    final checkOutRequest = CheckOutRequest(
        empid: "",
        date: checkOutDate!,
        time: checkOutTime!,
        remarks: remarkController.text,
        siteId: widget.onsite.id!);
    print("checkoutreq...............${checkOutRequest}");

    final onsiteProvider = Provider.of<OnsiteProvider>(context, listen: false);
    final response = await onsiteProvider.sendCheckOutRequest(checkOutRequest);
    print("response messeage...............${response?.message}");
    if (response != null && response.status == 1) {
      setState(() {
        isCheckedIn = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.message ?? "Check-Out successful")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response?.message ?? "Check-out failed")),
      );
    }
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

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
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
              child: SingleChildScrollView(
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
                              fontFamily: 'roboto',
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
                          widget.onsite.date ?? "",
                          style: TextStyle(
                              fontFamily: 'roboto',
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
                          "Checked In : ",
                          style: GoogleFonts.raleway(
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                              color: Color(0XFFF98A6BE)),
                        ),
                        Text(
                          widget.onsite.inTime ?? "",
                          style: TextStyle(
                              fontFamily: 'roboto',
                              fontSize: 11,
                              color: Color(0XFFF98A6BE)),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 5,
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
                          "Checked Out : ",
                          style: GoogleFonts.raleway(
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                              color: Color(0XFFF98A6BE)),
                        ),
                        Text(
                          widget.onsite.outTime ?? "",
                          style: TextStyle(
                              fontFamily: 'roboto',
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
                        if (isTimerRunning && !isCheckOut)
                          Text(
                            "Duration",
                            style: GoogleFonts.raleway(
                                color: Color(0XFFF98A6BE), fontSize: 11),
                          ),
                        if (isTimerRunning && !isCheckOut)
                          _buildDurationText(_seconds ~/ 3600,
                              (_seconds % 3600) ~/ 60, _seconds % 60),
                        if (isCheckOut)
                          if (widget.onsite.status == "Complete")
                            Text(
                              "Total Duration",
                              style: GoogleFonts.raleway(
                                  color: Color(0XFFF98A6BE), fontSize: 11),
                            ),
                        if (widget.onsite.status == "Complete")
                          // widget.onsite.inTime != null &&
                          //         widget.onsite.outTime != null
                          //     ? _buildDurationText(
                          //         widget.onsite.outTime!
                          //             .difference(widget.onsite.inTime!)
                          //             .inHours,
                          //         (widget.onsite.outTime!
                          //                 .difference(widget.onsite.inTime!)
                          //                 .inMinutes) %
                          //             60,
                          //         widget.onsite.outTime!
                          //                 .difference(widget.onsite.inTime!)
                          //                 .inSeconds %
                          //             60,
                          //       )
                          Text("timespent${widget.onsite.TimeSpent}"),
                        if (!isCheckOut)
                          Visibility(
                            visible: isTimerRunning,
                            child: Container(
                              width: width * 0.95,
                              height: 130,
                              decoration: BoxDecoration(
                                  color: Color(0xffffF4F5F7),
                                  borderRadius: BorderRadius.circular(15)),
                              child: TextFormField(
                                controller: remarkController,
                                decoration: InputDecoration(
                                  hintText: "Remarks",
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(16),
                                ),
                              ),
                            ),
                          ),
                        SizedBox(height: 10),
                        if (!isCheckoutDone)
                          if (widget.onsite.status != "Complete")
                            SizedBox(
                              height: 37,
                              width: 150,
                              child: ElevatedButton(
                                onPressed: isCheckedIn ? _checkOut : _checkIn,
                                child: Text(
                                  isCheckedIn ? "Check-Out" : "Check-In",
                                  style: GoogleFonts.raleway(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isTimerRunning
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
                                              ?.resolve(
                                                  {MaterialState.pressed}) ??
                                          Color(0XFFF45C87E),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                      ],
                    )),
                    if (isCheckOut || widget.onsite.status == "Complete")
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Remarks :",
                            style: GoogleFonts.raleway(
                                color: Color(0xffff98A6BE),
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            remarkController.text,
                            style: GoogleFonts.raleway(
                              color: Color(0xffff98A6BE),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
