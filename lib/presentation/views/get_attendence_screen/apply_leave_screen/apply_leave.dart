import 'package:animations/animations.dart';
import 'package:cms/data/models/apply_leaves_model.dart';
import 'package:cms/presentation/views/get_attendence_screen/apply_leave_screen/info_dialogbox.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../domain/request/apply_leave_request.dart';
import '../../../logic/apply_leave_provider.dart';
import '../../../logic/leave_balance_provider.dart';

class ApplyLeave extends StatefulWidget {
  @override
  _ApplyLeaveState createState() => _ApplyLeaveState();
}

class _ApplyLeaveState extends State<ApplyLeave> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _startDateController = TextEditingController();
  TextEditingController _endDateController = TextEditingController();
  TextEditingController _reasonController = TextEditingController();
  String? _selectedLeaveType;
  bool _startHalfDay = false;
  bool _endHalfDay = false;

  @override
  void initState() {
    super.initState();
    Provider.of<LeaveBalanceProvider>(context, listen: false)
        .fetchLeaveBalances();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          style: Theme.of(context).iconButtonTheme.style?.copyWith(
                  iconColor: MaterialStatePropertyAll(
                Color(0xFF3D3E8A),
              )),
          onPressed: () {
            context.pop(context);
          },
        ),
        backgroundColor: Color(0xFFF2F5FC),
        title: Row(
          children: [
            Text(
              'Leave Application',
              style: GoogleFonts.raleway(
                fontSize: 24,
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
                          height: 80,
                          width: 140,
                          child: LeaveDialogbox(),
                        ),
                      ),
                    ),
                  );
                },
                icon: Icon(
                  Icons.sort,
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
                      child: TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                            hintText: 'Name',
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
                    SizedBox(
                      height: 10,
                    ),
                    Consumer<LeaveBalanceProvider>(
                      builder: (context, provider, child) {
                        final leavedata = provider.leaveBalance?.data;
                        if (leavedata == null) {
                          return Center(child: CircularProgressIndicator());
                        }
                        return SizedBox(
                          width: width * 25,
                          height: 44,
                          child: DropdownButtonFormField<String>(
                            value: _selectedLeaveType,
                            decoration: InputDecoration(
                                hintText: 'Leave Type',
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
                            items: leavedata
                                .map((leaveType) => DropdownMenuItem<String>(
                                      child: Text(
                                        leaveType.leaveType ?? "",
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      value: leaveType.id.toString(),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedLeaveType = value;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please select a leave type';
                              }
                              return null;
                            },
                            dropdownColor: Colors.white,
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: width * 25,
                      height: 44,
                      child: TextFormField(
                        controller: _startDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                            hintText: 'Leave From',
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
                            return 'Please select start date';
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
                                      onSurface: Color(0xFFF98A6BE),
                                    ),
                                    textButtonTheme: TextButtonThemeData(
                                      style: TextButton.styleFrom(),
                                    )),
                                child: child!,
                              );
                            },
                          );
                          if (pickedDate != null) {
                            _startDateController.text =
                                DateFormat('dd-MMM-yyyy').format(pickedDate);
                          }
                        },
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: width * 25,
                      height: 44,
                      child: TextFormField(
                        controller: _endDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: 'Leave To',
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
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select start date';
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
                                      onSurface: Color(0xFFF98A6BE),
                                    ),
                                    textButtonTheme: TextButtonThemeData(
                                      style: TextButton.styleFrom(),
                                    )),
                                child: child!,
                              );
                            },
                          );
                          if (pickedDate != null) {
                            _endDateController.text =
                                DateFormat('dd-MMM-yyyy').format(pickedDate);
                          }
                        },
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Morning Half Day',
                              style: GoogleFonts.raleway(
                                  color: Color(0xFFF98A6BE), fontSize: 14),
                            ),
                            Transform.scale(
                              scale: 0.5,
                              child: Switch(
                                activeColor: Color(0xFFF00AFEF),
                                inactiveThumbColor: Colors.grey,
                                value: _startHalfDay,
                                onChanged: (value) {
                                  setState(() {
                                    _startHalfDay = value;
                                    if (value) {
                                      _endHalfDay = false;
                                    }
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Evening Half Day',
                              style: GoogleFonts.raleway(
                                  color: Color(0xFFF98A6BE), fontSize: 14),
                            ),
                            Transform.scale(
                              scale: 0.5,
                              child: Switch(
                                activeColor: Color(0xFFF00AFEF),
                                inactiveThumbColor: Colors.grey,
                                value: _endHalfDay,
                                onChanged: (value) {
                                  setState(() {
                                    _endHalfDay = value;
                                    if (value) {
                                      _startHalfDay = false;
                                    }
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      width: width * 25,
                      height: 129,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextFormField(
                        controller: _reasonController,
                        maxLines: null,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          hintText: 'Reason',
                          hintStyle: GoogleFonts.raleway(
                              color: Color(0xFFF98A6BE), fontSize: 14),
                          fillColor: Color(0xFFFF4F5F7),
                          filled: true,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: width * 25,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_nameController.text.isEmpty ||
                              _startDateController.text.isEmpty ||
                              _endDateController.text.isEmpty ||
                              _reasonController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Please enter the fields"),
                              ),
                            );
                            return;
                          }
                          final applyleaveprovider =
                              Provider.of<ApplyLeaveProvider>(context,
                                  listen: false);

                          ApplyLeaveDtos? response = await applyleaveprovider
                              .leaveapply(ApplyLeaveRequest(
                                  leavetype:
                                      int.parse(_selectedLeaveType ?? ""),
                                  startDate: _startDateController.text,
                                  endDate: _endDateController.text,
                                  startHalf: _startHalfDay,
                                  endHalf: _endHalfDay,
                                  reason: _reasonController.text));

                          if (response != null && response.status == 1) {
                            context.pop();

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(response.message ?? ""),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(response?.message ?? "")),
                            );
                          }
                        },
                        child: Text('Apply'),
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
}
