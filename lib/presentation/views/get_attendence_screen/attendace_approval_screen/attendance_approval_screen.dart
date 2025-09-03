import 'package:animations/animations.dart';
import 'package:cms/data/models/attendence_approval_model.dart';
import 'package:cms/domain/request/attendance_approval_request.dart';
import 'package:cms/presentation/logic/attendance_approval_provider.dart';
import 'package:cms/presentation/logic/attendance_list_propvider.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendace_approval_screen/info_dialogBox.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../logic/get_attendance_provider.dart';

class AttendanceApproval extends StatefulWidget {
  final String leaveType;
  final String date;
  AttendanceApproval({required this.leaveType, required this.date});

  @override
  _AttendanceApprovalState createState() => _AttendanceApprovalState();
}

class _AttendanceApprovalState extends State<AttendanceApproval> {
  TextEditingController _placeController = TextEditingController();
  TextEditingController _dateController = TextEditingController();
  TextEditingController _inTimeController = TextEditingController();
  TextEditingController _outTimeController = TextEditingController();
  TextEditingController _remarkController = TextEditingController();
  bool _inTimeChecked = false;
  bool _outTimeChecked = false;
  bool _isSubmitting = false;

  String? _selectedAttendanceType;
  final List<String> _attendanceTypes = [
    'Onsite Marking',
    'Work From Home',
    'Punching Missed',
    'Permitted Leave',
    'Saturday Off'
  ];

  @override
  void initState() {
    super.initState();
    if (_attendanceTypes.contains(widget.leaveType)) {
      _selectedAttendanceType = widget.leaveType;
      final DateTime parsedDate = DateFormat('dd-MMM-yyyy').parse(widget.date);
      print("${widget.date}");
      _dateController.text = DateFormat('dd-MMM-yyyy').format(parsedDate);
      print("Formatted date in initState: ${_dateController.text}");
    } else {
      _selectedAttendanceType = null;
    }
  }

  void _clearFields() {
    _placeController.clear();
    _dateController.clear();
    _inTimeController.clear();
    _outTimeController.clear();
    _remarkController.clear();
    setState(() {
      _selectedAttendanceType = null;
      _inTimeChecked = false;
      _outTimeChecked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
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
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            Text(
              'Attendance Approval',
              style: GoogleFonts.raleway(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3D3E8A),
              ),
            ),
            Spacer(),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              child: IconButton(
                onPressed: () {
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
                          height: 40,
                          width: 140,
                          child: AttendaceListDialogbox(),
                        ),
                      ),
                    ),
                  );
                },
                icon: Icon(
                  Icons.tune_outlined,
                  size: Theme.of(context).iconTheme.copyWith(size: 18).size,
                  color: Color(0xfff2F52A2),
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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: width * 25,
                      height: 44,
                      child: DropdownButtonFormField<String>(
                        borderRadius: BorderRadius.circular(15),
                        value: _selectedAttendanceType != ""
                            ? _selectedAttendanceType
                            : null,
                        decoration: InputDecoration(
                            hintText: 'Attendance Type',
                            hintStyle: GoogleFonts.raleway(
                                color: Color(0xFFF98A6BE), fontSize: 14),
                            fillColor: Color(0xFFFF4F5F7),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8)),
                        icon: Icon(
                          Icons.arrow_drop_down,
                          color: Color(0xfff2F52A2),
                        ),
                        items: _attendanceTypes.map((type) {
                          return DropdownMenuItem<String>(
                            value: type,
                            child: Text(type),
                          );
                        }).toList(),
                        onChanged: (String? newvalue) {
                          setState(() {
                            _selectedAttendanceType = newvalue;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select a Leave type';
                          }
                          return null;
                        },
                        dropdownColor: Colors.white,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Visibility(
                      visible: _selectedAttendanceType == 'Onsite Marking' ||
                          _selectedAttendanceType == 'Work From Home' ||
                          _selectedAttendanceType == 'Permitted Leave' ||
                          _selectedAttendanceType == 'Punching Missed' ||
                          _selectedAttendanceType == 'Saturday Off',
                      child: SizedBox(
                        width: width * 25,
                        height: 44,
                        child: TextFormField(
                          controller: _dateController,
                          readOnly: true,
                          decoration: InputDecoration(
                              hintText: 'Date',
                              hintStyle: GoogleFonts.raleway(
                                  color: Color(0xFFF98A6BE), fontSize: 14),
                              fillColor: Color(0xFFFF4F5F7),
                              filled: true,
                              suffixIcon: Icon(
                                Icons.calendar_month_outlined,
                                color: Color(0XFFF2F52A2),
                                size: 14,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide.none,
                              )),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select date';
                            }
                            return null;
                          },
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2101),
                              builder: (context, child) {
                                return Theme(
                                  data: ThemeData.light().copyWith(
                                      colorScheme: ColorScheme.light(
                                        primary: Color(
                                            0XFFF2F52A2), // header background color
                                        onPrimary:
                                            Colors.white, // header text color
                                        onSurface: Color(0xfff2F52A2),
                                      ),
                                      textButtonTheme: TextButtonThemeData(
                                        style: TextButton.styleFrom(),
                                      )),
                                  child: child!,
                                );
                              },
                            );
                            if (pickedDate != null) {
                              _dateController.text =
                                  DateFormat('dd-MMM-yyyy').format(pickedDate);
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Visibility(
                      visible: _selectedAttendanceType == 'Permitted Leave' ||
                          _selectedAttendanceType == 'Punching Missed',
                      child: Row(
                        children: [
                          Row(
                            children: [
                              Transform.scale(
                                scale: 0.8,
                                child: Checkbox(
                                  value: _inTimeChecked,
                                  onChanged: (bool? value) {
                                    setState(() {
                                      _inTimeChecked = value ?? false;
                                      _outTimeChecked = !_inTimeChecked;
                                    });
                                  },
                                ),
                              ),
                              Text(
                                _selectedAttendanceType == 'Punching Missed'
                                    ? "InTime"
                                    : "Late Coming",
                                style: GoogleFonts.raleway(fontSize: 13),
                              ),
                            ],
                          ),
                          Spacer(),
                          Row(
                            children: [
                              Transform.scale(
                                scale: 0.8,
                                child: Checkbox(
                                  value: _outTimeChecked,
                                  onChanged: (bool? value) {
                                    setState(() {
                                      _outTimeChecked = value ?? false;
                                      _inTimeChecked = !_outTimeChecked;
                                    });
                                  },
                                ),
                              ),
                              Text(
                                _selectedAttendanceType == 'Punching Missed'
                                    ? "OutTime"
                                    : "Early Going",
                                style: GoogleFonts.raleway(fontSize: 13),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: _selectedAttendanceType == 'Onsite Marking' ||
                          _selectedAttendanceType == 'Work From Home' ||
                          _selectedAttendanceType == 'Permitted Leave' ||
                          _selectedAttendanceType == 'Punching Missed',
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: width * 0.45,
                            height: 44,
                            child: TextFormField(
                              controller: _inTimeController,
                              enabled: _selectedAttendanceType ==
                                          'Permitted Leave' ||
                                      _selectedAttendanceType ==
                                          'Punching Missed'
                                  ? _inTimeChecked
                                  : true,
                              decoration: InputDecoration(
                                hintText: 'In Time',
                                hintStyle: GoogleFonts.raleway(
                                  color: Color(0xFFF98A6BE),
                                  fontSize: 14,
                                ),
                                fillColor: Color(0xFFFF4F5F7),
                                filled: true,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              readOnly: true,
                              onTap: () async {
                                TimeOfDay? pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                  builder: (context, child) {
                                    return Theme(
                                      data: ThemeData.light().copyWith(
                                        primaryColor: Color(0xfff2F52A2),
                                        timePickerTheme: TimePickerThemeData(
                                          hourMinuteTextStyle: TextStyle(
                                            fontSize: 24,
                                            color: Color(0xfff2F52A2),
                                          ),
                                          dialHandColor: Color(0xfff2F52A2),
                                          dialBackgroundColor: Colors
                                              .white, // Background color of the dial
                                          backgroundColor: Colors
                                              .white, // Background color of the picker
                                          dayPeriodTextColor:
                                              Color(0xfff2F52A2),
                                          hourMinuteTextColor:
                                              Color(0xfff2F52A2),
                                          helpTextStyle: TextStyle(
                                            fontSize: 16,
                                            color: Color(0xfff2F52A2),
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                        ),
                                        dialogTheme: DialogThemeData(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          backgroundColor: Colors
                                              .white, // Background color of the dialog
                                          contentTextStyle: TextStyle(
                                            fontSize: 16,
                                            color: Color(0xfff2F52A2),
                                          ),
                                        ),
                                      ),
                                      child: SizedBox(
                                        height:
                                            300, // Adjust the height of the dialog
                                        child: child,
                                      ),
                                    );
                                  },
                                );

                                if (pickedTime != null) {
                                  final formattedTime =
                                      pickedTime.format(context);
                                  _inTimeController.text = formattedTime;
                                } else {
                                  _inTimeController.text = "";
                                }
                              },
                            ),
                          ),
                          SizedBox(
                            width: width * 0.45,
                            height: 44,
                            child: TextFormField(
                              enabled: _selectedAttendanceType ==
                                          'Permitted Leave' ||
                                      _selectedAttendanceType ==
                                          'Punching Missed'
                                  ? _outTimeChecked
                                  : true,
                              controller: _outTimeController,
                              decoration: InputDecoration(
                                hintText: 'Out Time',
                                hintStyle: GoogleFonts.raleway(
                                  color: Color(0xFFF98A6BE),
                                  fontSize: 14,
                                ),
                                fillColor: Color(0xFFFF4F5F7),
                                filled: true,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              readOnly: true,
                              onTap: () async {
                                TimeOfDay? pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                  builder: (context, child) {
                                    return Theme(
                                      data: ThemeData.light().copyWith(
                                        primaryColor: Color(0xfff2F52A2),
                                        timePickerTheme: TimePickerThemeData(
                                          hourMinuteTextStyle: TextStyle(
                                            fontSize: 24,
                                            color: Color(0xfff2F52A2),
                                          ),
                                          dialHandColor: Color(0xfff2F52A2),
                                          dialBackgroundColor: Colors
                                              .white, // Background color of the dial
                                          backgroundColor: Colors
                                              .white, // Background color of the picker
                                          dayPeriodTextColor:
                                              Color(0xfff2F52A2),
                                          hourMinuteTextColor:
                                              Color(0xfff2F52A2),
                                          helpTextStyle: TextStyle(
                                            fontSize: 16,
                                            color: Color(0xfff2F52A2),
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                        ),
                                        dialogTheme: DialogThemeData(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          backgroundColor: Colors
                                              .white, // Background color of the dialog
                                          contentTextStyle: TextStyle(
                                            fontSize: 16,
                                            color: Color(0xfff2F52A2),
                                          ),
                                        ),
                                      ),
                                      child: SizedBox(
                                        height:
                                            300, // Adjust the height of the dialog
                                        child: child,
                                      ),
                                    );
                                  },
                                );

                                if (pickedTime != null) {
                                  final formattedTime =
                                      pickedTime.format(context);
                                  _outTimeController.text = formattedTime;
                                } else {
                                  _outTimeController.text = "";
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Visibility(
                      visible: _selectedAttendanceType == 'Onsite Marking',
                      child: SizedBox(
                        width: width * 25,
                        height: 44,
                        child: TextFormField(
                          controller: _placeController,
                          decoration: InputDecoration(
                              hintText: 'Place',
                              hintStyle: GoogleFonts.raleway(
                                  color: Color(0xFFF98A6BE), fontSize: 14),
                              fillColor: Color(0xFFFF4F5F7),
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide.none,
                              )),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Visibility(
                      visible: _selectedAttendanceType == 'Onsite Marking' ||
                          _selectedAttendanceType == 'Work From Home' ||
                          _selectedAttendanceType == 'Permitted Leave' ||
                          _selectedAttendanceType == 'Punching Missed' ||
                          _selectedAttendanceType == 'Saturday Off',
                      child: Container(
                        width: width * 25,
                        height: 129,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: TextFormField(
                          controller: _remarkController,
                          maxLines: 5,
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            hintText: 'Remark',
                            hintStyle: GoogleFonts.raleway(
                                color: Color(0xFFF98A6BE), fontSize: 14),
                            fillColor: Color(0xFFFF4F5F7),
                            filled: true,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                            width: 150,
                            height: 50,
                            child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey),
                                onPressed: () {
                                  _clearFields(); // Clear the fields
                                },
                                child: Text("Close"))),
                        SizedBox(
                          width: 150,
                          height: 50,
                          child: SizedBox(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange),
                              onPressed: _isSubmitting
                                  ? null
                                  : () async {
                                      if (_remarkController.text.isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content:
                                                Text("Please enter the fields"),
                                          ),
                                        );
                                        return;
                                      }
                                      setState(() {
                                        _isSubmitting = true;
                                      });
                                      try {
                                        final inTime =
                                            _inTimeController.text.isEmpty
                                                ? null
                                                : _inTimeController.text;

                                        final outTime =
                                            _outTimeController.text.isEmpty
                                                ? null
                                                : _outTimeController.text;

                                        final attendanceApprovalProvider =
                                            Provider.of<
                                                    AttendanceApprovalProvider>(
                                                context,
                                                listen: false);

                                        final attendance =
                                            Provider.of<GetAttendanceProvider>(
                                                context,
                                                listen: false);

                                        AttendanceApprovalDtos? response =
                                            await attendanceApprovalProvider
                                                .attendanceApproval(
                                                    AttendanceApprovalRequest(
                                                        date: _dateController
                                                            .text,
                                                        inTime: inTime ?? "",
                                                        outTime: outTime ?? "",
                                                        remark:
                                                            _remarkController
                                                                .text,
                                                        location:
                                                            _placeController
                                                                .text,
                                                        attendancetype:
                                                            _selectedAttendanceType ??
                                                                ""));

                                        if (response != null &&
                                            response.status == 1) {
                                          Provider.of<AttendanceListProvider>(
                                                  context,
                                                  listen: false)
                                              .attendancelist();
                                          context.pop();
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content:
                                                  Text(response.message ?? ""),
                                            ),
                                          );
                                          print(
                                              "....................${response.message ?? ""}");
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content:
                                                  Text(response?.message ?? ""),
                                            ),
                                          );
                                        }
                                      } catch (e) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                          content:
                                              Text("Error: ${e.toString()}"),
                                        ));
                                      } finally {
                                        setState(() {
                                          _isSubmitting = false;
                                        });
                                      }
                                    },
                              child: _isSubmitting
                                  ? CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text('Save'),
                            ),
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
