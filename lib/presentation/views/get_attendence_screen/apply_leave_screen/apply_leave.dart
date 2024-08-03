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
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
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
    return Scaffold(
      appBar: AppBar(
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
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              Consumer<LeaveBalanceProvider>(
                builder: (context, provider, child) {
                  final leavedata = provider.leaveBalance?.data;
                  if (leavedata == null) {
                    return Center(child: CircularProgressIndicator());
                  }
                  return DropdownButtonFormField<String>(
                    value: _selectedLeaveType,
                    decoration: InputDecoration(
                      labelText: 'Leave Type',
                      hintText: 'Select Leave Type',
                    ),
                    items: leavedata
                        .map((leaveType) => DropdownMenuItem<String>(
                              child: Text(leaveType.leaveType ?? ""),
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
                  );
                },
              ),
              TextFormField(
                controller: _startDateController,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Leave From',
                  hintText: 'Select Start Date',
                  suffixIcon: Icon(Icons.calendar_today),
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
                  );
                  if (pickedDate != null) {
                    _startDateController.text =
                        DateFormat('dd-MMM-yyyy').format(pickedDate);
                  }
                },
              ),
              TextFormField(
                controller: _endDateController,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Leave To',
                  hintText: 'Select End Date',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select end date';
                  }
                  return null;
                },
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2101),
                  );
                  if (pickedDate != null) {
                    _endDateController.text =
                        DateFormat('dd-MMM-yyyy').format(pickedDate);
                  }
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Morning Half Day'),
                  Switch(
                    value: _startHalfDay,
                    onChanged: (value) {
                      setState(() {
                        _startHalfDay = value;
                      });
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Evening Half Day'),
                  Switch(
                    value: _endHalfDay,
                    onChanged: (value) {
                      setState(() {
                        _endHalfDay = value;
                      });
                    },
                  ),
                ],
              ),
              TextFormField(
                controller: _reasonController,
                decoration: InputDecoration(
                  labelText: 'Reason',
                  hintText: 'Enter Reason',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a reason';
                  }
                  return null;
                },
                maxLines: 3,
              ),
              SizedBox(height: 20),
              ElevatedButton(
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
                      Provider.of<ApplyLeaveProvider>(context, listen: false);
                  final leaveprovider =
                      Provider.of<LeaveBalanceProvider>(context, listen: false);

                  ApplyLeaveDtos? response =
                      await applyleaveprovider.leaveapply(ApplyLeaveRequest(
                          leavetype: int.parse(_selectedLeaveType ?? ""),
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
            ],
          ),
        ),
      ),
    );
  }
}
