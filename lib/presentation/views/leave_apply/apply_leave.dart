import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApplyLeave extends StatefulWidget {
  @override
  _ApplyLeaveState createState() => _ApplyLeaveState();
}

class _ApplyLeaveState extends State<ApplyLeave> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _startDateController = TextEditingController();
  TextEditingController _endDateController = TextEditingController();
  TextEditingController _reasonController = TextEditingController();
  bool _isLoading = false;
  late String _errorMessage;

  @override
  void initState() {
    super.initState();
    _errorMessage = '';
  }

  Future<void> _leaveapply() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final response = await http.post(
        Uri.parse(
            'http://manvish.mnets.in/API/CommanAPIRequest.aspx/ReceiveRequest'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "request": [
            {"Key": "type", "Value": "Leave_CreateLeaveApplication"},
            {"Key": "mid", "Value": "0"},
            {"Key": "EmpID", "Value": "7"},
            {"Key": "LeaveType", "Value": "2"},
            {"Key": "StartDate", "Value": _startDateController.text},
            {"Key": "EndDate", "Value": _endDateController.text},
            {"Key": "StartHalf", "Value": "No"},
            {"Key": "EndtHalf", "Value": "No"},
            {"Key": "Reason", "Value": _reasonController.text},
            {"Key": "FileID", "Value": "0"},
          ]
        }),
      );

      if (response.statusCode == 200) {
        // Handle success response
        print('Leave apply successful');
      } else {
        // Handle error response
        setState(() {
          _errorMessage = 'Failed to apply leave: ${response.reasonPhrase}';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Leave Apply'),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    _buildDateField(
                      controller: _startDateController,
                      label: 'Start Date',
                      hintText: 'Select Start Date',
                    ),
                    _buildDateField(
                      controller: _endDateController,
                      label: 'End Date',
                      hintText: 'Select End Date',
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
                    _errorMessage.isNotEmpty
                        ? Text(
                            _errorMessage,
                            style: TextStyle(color: Colors.red),
                          )
                        : Container(),
                    SizedBox(height: 20),
                    Column(
                      children: [
                        ElevatedButton(
                          onPressed: _leaveapply,
                          child: Text('Apply'),
                        ),
                        // ElevatedButton(
                        //     onPressed: () {
                        //       Navigator.of(context).push(
                        //         MaterialPageRoute(
                        //           builder: (context) => AppliedLeavesPage(),
                        //         ),
                        //       );
                        //     },
                        //     child: Text("applied leaves"))
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String label,
    required String hintText,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        suffixIcon: Icon(Icons.calendar_today),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please select $label';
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
          controller.text = DateFormat('dd-MMM-yyyy').format(pickedDate);
        }
      },
    );
  }
}
