import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/models/data/fetch_allonsite_data.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:popover/popover.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart' as launcher;

import '../../../../data/data_sources/profilepic_allonsite.dart';
import '../../../../data/models/fileupload_model.dart';
import '../../../../domain/request/checkin_request.dart';
import '../../../../domain/request/checkout_request.dart';
import '../../../logic/flile_upload_provider.dart';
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
  bool isCheckoutDone = false;

  bool _isLoading = false;
  List<File> selectedFiles = [];
  List<double> uploadPercentages = [];
  List<Employee> employees = [];
  List<String> _checkedEmployeeIds = [];
  List<bool> _isCheckedList = [];

  final TextEditingController remarkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isCheckedList = List<bool>.filled(employees.length, false);

    if (widget.onsite.status == "Check In") {
      checkInTime = widget.onsite.inTime;
      _startTimer();
    } else if (widget.onsite.status == "Complete") {
      checkInTime = widget.onsite.inTime;
      checkOutTime = widget.onsite.outTime;
    }
  }

  Future<void> _pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'doc', 'pdf'],
      );

      if (result != null) {
        for (PlatformFile file in result.files) {
          File newFile = File(file.path!);
          setState(() {
            selectedFiles.add(newFile);
            uploadPercentages.add(0.0);
          });

          for (int i = 0; i <= 100; i += 10) {
            await Future.delayed(Duration(milliseconds: 500));
            setState(() {
              uploadPercentages[selectedFiles.indexOf(newFile)] = i / 100;
            });
          }
          setState(() {
            uploadPercentages[selectedFiles.indexOf(newFile)] = 1.0;
          });
        }
      }
    } on PlatformException catch (e) {
      print('File picking failed: $e');
    }
  }

  Future<void> _uploadFiles(List<File> files) async {
    final fileUploadProvider =
        Provider.of<FileUploadProvider>(context, listen: false);
    setState(() {
      _isLoading = true;
    });

    try {
      List<int> uploadedFileIds = [];
      for (File file in files) {
        print("File path: ${file.path}");
        FileuploadDtos? response = await fileUploadProvider.uploadFile(
            appName: 'CMS',
            fileType: 'Checkin',
            refId: 0,
            file: file,
            fileids: uploadedFileIds);

        if (response != null && response.id != null) {
          uploadedFileIds.add(response.id!);
          print("uploaded fileids..........${uploadedFileIds}");
          setState(() {
            int index = selectedFiles.indexOf(file);
            uploadPercentages[index] = 1.0;
          });
          print("Successfully uploaded file with ID: ${response.id}");
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content:
                  Text("Failed to upload file: ${file.path.split('/').last}"),
            ),
          );
        }
      }
    } catch (e) {
      print("Error uploading files: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error uploading files."),
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _startTimer() {
    setState(() {
      isTimerRunning = true;
      if (widget.onsite.status == "Check In") {
        checkInTime = widget.onsite.inTime;
        //  print("..............intime.......${checkInTime}");

        DateFormat dateFormat = DateFormat('hh:mm:ss a');
        DateTime startDateTime = dateFormat.parse(checkInTime!);

        DateTime currentDate = DateTime.now();
        String currentTime = DateFormat('hh:mm:ss a').format(currentDate);
        DateTime endDateTime = dateFormat.parse(currentTime);

        Duration difference = endDateTime.difference(startDateTime);
        //    print("..............difference${difference}");

        _seconds = difference.inSeconds;
      } else {
        checkInDate = DateTime.now();
        checkInTime = DateFormat('hh:mm:ss a').format(checkInDate!);
      }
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
      checkOutTime = DateFormat('hh:mm:ss a').format(checkOutDate!);
    });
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

  Future<void> _showExecutiveDialog(context, List<Employee> employees) async {
    List<bool> _isCheckedList = List<bool>.filled(employees.length, false);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              title: Text(
                'Choose Co-Visitors',
                style: GoogleFonts.raleway(
                    color: Color(0xfff2F52A2),
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: ListBody(
                  children: employees.map((employee) {
                    int index = employees.indexOf(employee);
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Transform.scale(
                            scale: 1,
                            child: Checkbox(
                              value: _isCheckedList[index],
                              onChanged: (bool? value) {
                                setState(() {
                                  _isCheckedList[index] = value ?? false;
                                  if (_isCheckedList[index]) {
                                    if (!_checkedEmployeeIds
                                        .contains(employee.empID.toString())) {
                                      _checkedEmployeeIds
                                          .add(employee.empID.toString());
                                    }
                                  } else {
                                    _checkedEmployeeIds
                                        .remove(employee.empID.toString());
                                  }

                                  print(
                                      'Checked IDs.........: $_checkedEmployeeIds');
                                });
                              },
                              activeColor: Colors.blue,
                              checkColor: Colors.white,
                            ),
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          CircleAvatar(
                            radius: 13,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundImage: NetworkImage(
                                "http://manvish.mnets.in/GetImage.aspx?EmpID=${employee.empID}",
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              employee.empName,
                              style: GoogleFonts.raleway(
                                color: Color(0xfff707070),
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              actions: [
                Center(
                  child: SizedBox(
                    height: 36,
                    width: 86,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_checkedEmployeeIds.isEmpty) {
                          // Show a warning inside the dialog
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  "Please select at least one employee to check in."),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return; // Do not close the dialog
                        }

                        // Close the dialog and continue
                        Navigator.of(context).pop();
                        print('Checked Employee IDs: $_checkedEmployeeIds');
                        _startTimer();
                        _checkedIn();
                      },
                      child: Center(
                          child: Text(
                        'Done',
                        style: GoogleFonts.raleway(fontSize: 14),
                      )),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _checkIn(List<Employee> employees) async {
    _showExecutiveDialog(context, employees);
  }

  Future<void> _checkOut() async {
    _stopTimer();

    await _checkedOut();
  }

  Future<void> _checkedIn() async {
    // if (_checkedEmployeeIds.isEmpty) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(
    //         content: Text("Please select at least one employee to check in.")),
    //   );
    //   return;
    // }
    final List<String> checkedEmployeeIds =
        _checkedEmployeeIds.map((id) => id.toString()).toList();

    final checkinRequest = CheckinRequest(
        empIds: checkedEmployeeIds,
        date: checkInDate!,
        time: checkInTime!,
        siteId: widget.onsite.id!);
    print("checinreq...............${checkinRequest}");

    final onsiteProvider = Provider.of<OnsiteProvider>(context, listen: false);
    final response = await onsiteProvider.sendCheckInRequest(checkinRequest);

    print("response messeage...............${response?.message}");
    if (response != null && response.status == 1) {
      // _startTimer();
      setState(() {
        isCheckedIn = true;
        widget.onsite.status = "Check In";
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
    if (checkOutDate == null || checkOutDate == null) {
      return;
    }

    if (_checkedEmployeeIds.isEmpty) {
      final allocatedExe = widget.onsite.allocatedExe;
      if (allocatedExe != null && allocatedExe.isNotEmpty) {
        try {
          List<dynamic> allocatedList = jsonDecode(allocatedExe);
          List<String> empIds =
              allocatedList.map((exe) => exe['EmpID'].toString()).toList();
          _checkedEmployeeIds.addAll(empIds);

          print("Added allocatedExe EmpIDs to _checkedEmployeeIds: $empIds");
        } catch (e) {
          print("Error parsing allocatedExe: $e");
        }
      } else {
        print(
            "allocatedExe is null or empty, cannot add to _checkedEmployeeIds");
      }
    }

    final checkOutRequest = CheckOutRequest(
        empIds: _checkedEmployeeIds,
        date: checkOutDate!,
        time: checkOutTime!,
        remarks: remarkController.text,
        siteId: widget.onsite.id!);
    print("checkoutreq...............${checkOutRequest}");

    final onsiteProvider = Provider.of<OnsiteProvider>(context, listen: false);
    final response = await onsiteProvider.sendCheckOutRequest(checkOutRequest);
    print("response messeage...............${response?.message}");
    if (response != null && response.status == 1) {
      for (var file in selectedFiles) {
        await _uploadFiles(selectedFiles);
      }
      setState(() {
        isCheckedIn = false;
      });
      _calculateDuration(checkInTime!, checkOutTime!);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response.message ?? "Check-Out successful")),
      );
      showDialog(
        context: context,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: SizedBox(
            width: 200, // Adjust the width as needed
            height: 80, // Adjust the height as needed
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    context.pushNamed("attendanceapproval");
                    Navigator.of(context).pop();
                  },
                  child: Text("Mark your attendance"),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(200, 40),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response?.message ?? "Check-out failed")),
      );
    }
  }

  String _calculateDuration(String checkInTime, String checkOutTime) {
    try {
      if (checkInTime.isEmpty || checkOutTime.isEmpty) {
        return "Invalid time format";
      }

      DateFormat format = DateFormat("hh:mm:ss a");
      DateTime checkIn = format.parseStrict(checkInTime);
      DateTime checkOut = format.parseStrict(checkOutTime);

      Duration duration = checkOut.difference(checkIn);
      String formattedDuration =
          duration.toString().split('.').first.padLeft(8, "0");

      return formattedDuration;
    } catch (e) {
      return "Invalid time format";
    }
  }

  Widget _buildTotalDurationText() {
    return Text(
      "Total Duration",
      style: GoogleFonts.raleway(
        color: Color(0XFFF98A6BE),
        fontSize: 11,
      ),
    );
  }

  Widget _buildDuration(String duration) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text:
                duration.substring(0, 2), // Extract hours (first 2 characters)
            style: TextStyle(
              fontFamily: 'roboto',
              color: Color(0xFF707070),
              fontSize: 50, // Larger font size for the hour value
            ),
          ),
          TextSpan(
            text: 'hr:', // Hour label
            style: GoogleFonts.raleway(
              color: Color(0xFF707070),
              fontSize: 20, // Smaller font size for the hour label
            ),
          ),
          TextSpan(
            text: duration.substring(
                3, 5), // Extract minutes (characters 4 and 5)
            style: TextStyle(
              fontFamily: 'roboto',
              color: Color(0xFF707070),
              fontSize: 50, // Larger font size for the minute value
            ),
          ),
          TextSpan(
            text: 'min:', // Minute label
            style: GoogleFonts.raleway(
              color: Color(0xFF707070),
              fontSize: 20, // Smaller font size for the minute label
            ),
          ),
          TextSpan(
            text: duration.substring(
                6, 8), // Extract seconds (characters 7 and 8)
            style: TextStyle(
              fontFamily: 'roboto',
              color: Color(0xFF707070),
              fontSize: 50, // Larger font size for the second value
            ),
          ),
          TextSpan(
            text: 'sec', // Second label
            style: GoogleFonts.raleway(
              color: Color(0xFF707070),
              fontSize: 20, // Smaller font size for the second label
            ),
          ),
        ],
      ),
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

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    Status statusDisplay = Status();
    String status = widget.onsite.status?.trim() ?? '';
    String? exe = widget.onsite.allocatedExe;
    List<dynamic> decodedResponse = jsonDecode(exe!);
    List<Employee> employees =
        decodedResponse.map((item) => Employee.fromJson(item)).toList();
    String duration = _calculateDuration(checkInTime ?? "", checkOutTime ?? "");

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
            context.pop();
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
                              fontSize: 12,
                              color: Color.fromARGB(255, 62, 87, 108)),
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
                                  widget.onsite.address ?? "",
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
                              fontSize: 12,
                              color: Color.fromARGB(255, 62, 87, 108)),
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
                          "Co-Visitors   ",
                          style: GoogleFonts.raleway(
                              fontSize: 11, color: Color(0XFFF98A6BE)),
                        ),
                        Spacer(),
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (int i = 0; i < employees.length; i++)
                                Align(
                                  widthFactor: 0.5,
                                  child: CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Color(0xfff2F52A2),
                                    child: CircleAvatar(
                                      radius: 11.5,
                                      backgroundImage: NetworkImage(
                                          "http://manvish.mnets.in/GetImage.aspx?EmpID=${employees[i].empID}"),
                                    ),
                                  ),
                                )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        if (widget.onsite.status == "Complete") ...[
                          Builder(
                            builder: (context) {
                              return GestureDetector(
                                onTap: () {
                                  showPopover(
                                    context: context,
                                    bodyBuilder: (context) =>
                                        _employeePopover(employees),
                                    direction: PopoverDirection.bottom,
                                    backgroundColor: Colors.white,
                                    width: 250,
                                  );
                                },
                                child: const Icon(
                                  Icons.arrow_drop_down,
                                  size: 20,
                                  color: Color(0xfff919191),
                                ),
                              );
                            },
                          )
                        ]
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
                          checkInTime ?? "",
                          style: TextStyle(
                              fontFamily: 'roboto',
                              fontSize: 12,
                              color: Color.fromARGB(255, 62, 87, 108)),
                        ),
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
                          checkOutTime ?? "",
                          style: TextStyle(
                              fontFamily: 'roboto',
                              fontSize: 12,
                              color: Color.fromARGB(255, 62, 87, 108)),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: Column(
                        children: [
                          if (isTimerRunning && !isCheckOut) ...[
                            Text(
                              "Duration",
                              style: GoogleFonts.raleway(
                                  color: Color(0XFFF98A6BE), fontSize: 11),
                            ),
                            _buildDurationText(_seconds ~/ 3600,
                                (_seconds % 3600) ~/ 60, _seconds % 60),
                          ],
                          if (status == "Complete") ...[
                            _buildTotalDurationText(),
                            SizedBox(height: 8),
                            _buildDuration(duration),
                            SizedBox(height: 8),
                          ] else
                            Text(""),
                          if (!isCheckOut)
                            Visibility(
                              visible: isTimerRunning,
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.95,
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
                          SizedBox(
                            height: 5,
                          ),
                          if (!isCheckOut)
                            Visibility(
                              visible: isTimerRunning,
                              child: Row(
                                children: [
                                  Text(
                                    "Attach Files",
                                    style: GoogleFonts.raleway(
                                        color: Color(0xFFF2F52A2),
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Spacer(),
                                  Container(
                                    height: 37,
                                    width: 37,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Color(0xFFF98A6BE)),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Center(
                                      child: GestureDetector(
                                        onTap: _pickFile,
                                        child: Icon(
                                          Icons.attach_file,
                                          color: Color(0xFFF98A6BE),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          SizedBox(
                            width: 3,
                          ),
                          if (selectedFiles.isNotEmpty)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children:
                                  List.generate(selectedFiles.length, (index) {
                                File file = selectedFiles[index];
                                double uploadPercentage =
                                    uploadPercentages[index] * 100;

                                return Padding(
                                  padding: const EdgeInsets.all(3.0),
                                  child: DottedBorder(
                                    color: Color(0xFFF98A6BE),
                                    borderType: BorderType.RRect,
                                    radius: Radius.circular(10),
                                    child: Container(
                                      height: 49,
                                      width: 345,
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(5.0),
                                            child: Container(
                                              width: 38,
                                              height: 38,
                                              decoration: BoxDecoration(
                                                  color: Color(0xFFFF2F5FC),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 4,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              ConstrainedBox(
                                                constraints: BoxConstraints(
                                                  maxWidth: 200,
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 5),
                                                  child: Text(
                                                    file.path.split('/').last,
                                                    style: TextStyle(
                                                        color:
                                                            Color(0XFFF00AFEF),
                                                        fontSize: 12),
                                                    overflow: TextOverflow
                                                        .ellipsis, // Handle overflow
                                                    maxLines:
                                                        1, // Limit text to one line
                                                  ),
                                                ),
                                              ),
                                              if (uploadPercentage < 100)
                                                SizedBox(
                                                  width: 200,
                                                  child:
                                                      LinearProgressIndicator(
                                                    backgroundColor:
                                                        Color(0XfffDFDFDF),
                                                    color: Color(0xFFF00AFEF),
                                                    value: uploadPercentages[
                                                        index],
                                                  ),
                                                ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 6),
                                                child: Text(
                                                  '${_getFileSize(file)}',
                                                  style: TextStyle(
                                                      color: Color(0XFFF98A6BE),
                                                      fontSize: 8),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Spacer(),
                                          if (uploadPercentage == 100)
                                            IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  selectedFiles.removeAt(index);
                                                  uploadPercentages
                                                      .removeAt(index);
                                                });
                                              },
                                              icon: Icon(
                                                Icons.delete,
                                                color: Color(0xFFF98A6BE),
                                                size: 14,
                                              ),
                                            ),
                                          if (uploadPercentage < 100)
                                            IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  selectedFiles.removeAt(index);
                                                  uploadPercentages
                                                      .removeAt(index);
                                                });
                                              },
                                              icon: Icon(
                                                Icons.close,
                                                color: Color(0xFFF98A6BE),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          SizedBox(height: 10),
                          if (!isCheckoutDone)
                            if (widget.onsite.status == "Pending")
                              SizedBox(
                                height: 37,
                                width: 150,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    await _checkIn(employees);
                                  },
                                  child: Text(
                                    "Check-In",
                                    style: GoogleFonts.raleway(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        Color(0XFFF45C87E), // Green button
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              )
                            else if (widget.onsite.status == "Check In")
                              SizedBox(
                                height: 37,
                                width: 150,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    await _checkOut();
                                    setState(() {
                                      widget.onsite.status = "Complete";
                                    });
                                  },
                                  child: Text(
                                    "Check-Out",
                                    style: GoogleFonts.raleway(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        Colors.red, // Red button for check-out
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                          if (widget.onsite.status == "Complete")
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Remarks :",
                                  style: GoogleFonts.raleway(
                                      fontSize: 11,
                                      color: Color(0xfff2F52A2),
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.onsite.siteRemark ?? "",
                                  style: GoogleFonts.raleway(
                                    fontSize: 11,
                                    color: Color(0xffff98A6BE),
                                  ),
                                ),
                              ])
                        ],
                      ),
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

  String _getFileSize(File file) {
    int bytes = file.lengthSync();
    double kb = bytes / 1024;
    if (kb < 1024) {
      return '${kb.toStringAsFixed(2)} KB';
    } else {
      double mb = kb / 1024;
      return '${mb.toStringAsFixed(2)} MB';
    }
  }

  Widget _employeePopover(List<Employee> employees) {
    double calculateHeight(int count) {
      if (count <= 0) return 0;

      const double firstItemHeight = 60;
      const double extraItemHeight = 60;
      const double maxHeight = 300;

      final totalHeight = firstItemHeight + (count - 1) * extraItemHeight;

      return totalHeight > maxHeight ? maxHeight : totalHeight.toDouble();
    }

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: calculateHeight(employees.length),
        minWidth: 250,
        maxWidth: 250,
      ),
      child: employees.length > 5
          ? ListView.builder(
              shrinkWrap: true,
              itemCount: employees.length,
              itemBuilder: (context, index) {
                final employee = employees[index];
                return ListTile(
                  leading: CircleAvatar(
                    radius: 14,
                    backgroundImage: NetworkImage(
                      "http://manvish.mnets.in/GetImage.aspx?EmpID=${employee.empID}",
                    ),
                  ),
                  title: Text(
                    employee.empName,
                    style: GoogleFonts.raleway(
                      fontSize: 14,
                      color: const Color(0xfff707070),
                    ),
                  ),
                );
              },
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: employees.map((employee) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 14,
                    backgroundImage: NetworkImage(
                      "http://manvish.mnets.in/GetImage.aspx?EmpID=${employee.empID}",
                    ),
                  ),
                  title: Text(
                    employee.empName,
                    style: GoogleFonts.raleway(
                      fontSize: 14,
                      color: const Color(0xfff707070),
                    ),
                  ),
                );
              }).toList(),
            ),
    );
  }
}
