import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AttendanceApprovalPage extends StatefulWidget {
  @override
  _AttendanceApprovalPageState createState() => _AttendanceApprovalPageState();
}

class _AttendanceApprovalPageState extends State<AttendanceApprovalPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _dateController = TextEditingController();
  TextEditingController _inTimeController = TextEditingController();
  TextEditingController _outTimeController = TextEditingController();
  TextEditingController _locationController = TextEditingController();
  TextEditingController _remarkController = TextEditingController();
  bool _isLoading = false;
  late String _errorMessage;

  @override
  void initState() {
    super.initState();
    _errorMessage = '';
  }

  Future<void> _submitAttendanceApproval() async {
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
            {"Key": "type", "Value": "Create_AttendanceApprovalRequest"},
            {"Key": "mid", "Value": "0"},
            {"Key": "EmpID", "Value": "7"},
            {"Key": "Date", "Value": _dateController.text},
            {"Key": "InTime", "Value": _inTimeController.text},
            {"Key": "OutTime", "Value": _outTimeController.text},
            {"Key": "location", "Value": _locationController.text},
            {"Key": "Remark", "Value": _remarkController.text},
            {"Key": "vType", "Value": "Onsite Request"},
          ]
        }),
      );

      if (response.statusCode == 200) {
        // Handle success response
        print('Attendance approval request submitted successfully');
        // Optionally navigate to another screen or show a success message
      } else {
        // Handle error response
        setState(() {
          _errorMessage = 'Failed to submit request: ${response.reasonPhrase}';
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
        title: Text('Attendance Approval'),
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
                      controller: _dateController,
                      label: 'Date',
                      hintText: 'Select Date',
                    ),
                    _buildTimeField(
                      controller: _inTimeController,
                      label: 'In Time',
                      hintText: 'Select In Time',
                    ),
                    _buildTimeField(
                      controller: _outTimeController,
                      label: 'Out Time',
                      hintText: 'Select Out Time',
                    ),
                    TextFormField(
                      controller: _locationController,
                      decoration: InputDecoration(
                        labelText: 'Location',
                        hintText: 'Enter Location',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter location';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: _remarkController,
                      decoration: InputDecoration(
                        labelText: 'Remark',
                        hintText: 'Enter Remark',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a remark';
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
                    ElevatedButton(
                      onPressed: _submitAttendanceApproval,
                      child: Text('Submit'),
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
          controller.text = DateFormat('yyyy-MM-dd').format(pickedDate);
        }
      },
    );
  }

  Widget _buildTimeField({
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
        suffixIcon: Icon(Icons.access_time),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please select $label';
        }
        return null;
      },
      onTap: () async {
        TimeOfDay? pickedTime = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        );
        if (pickedTime != null) {
          controller.text = pickedTime.format(context);
        }
      },
    );
  }
}
