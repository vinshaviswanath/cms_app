import 'package:cms/data/data_sources/get_attendence.dart';
import 'package:cms/data/models/get_attence.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AttendancePage extends StatefulWidget {
  @override
  _AttendancePageState createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  final _formKey = GlobalKey<FormState>();
  final _fromDateController = TextEditingController();
  final _toDateController = TextEditingController();
  late ApiService _apiService;
  GetAttendenceResponse? _attendanceResponse;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _apiService = ApiService();
  }

  Future<void> _fetchAttendance() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
      try {
        final response = await _apiService.fetchAttendance(
          _fromDateController.text,
          _toDateController.text,
        );
        setState(() {
          _attendanceResponse = response;
          print("Attendance data received: ${_attendanceResponse!.d}");
        });
      } catch (e) {
        setState(() {
          _error = e.toString();
          print("Error fetching attendance: $_error");
        });
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _fromDateController.dispose();
    _toDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Attendance Tracker'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _fromDateController,
                    decoration: InputDecoration(labelText: 'From Date'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a from date';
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
                        _fromDateController.text =
                            DateFormat('yyyy-MM-dd').format(pickedDate);
                      }
                    },
                  ),
                  TextFormField(
                    controller: _toDateController,
                    decoration: InputDecoration(labelText: 'To Date'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a to date';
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
                        _toDateController.text =
                            DateFormat('yyyy-MM-dd').format(pickedDate);
                      }
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _fetchAttendance,
                    child: Text('Fetch Attendance'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : _error != null
                    ? Text(
                        'Error: $_error',
                        style: TextStyle(color: Colors.red),
                      )
                    : _attendanceResponse != null &&
                            _attendanceResponse!.d != null &&
                            _attendanceResponse!.d!.data != null &&
                            _attendanceResponse!.d!.data!.isNotEmpty &&
                            _attendanceResponse!.d!.data![0].isNotEmpty
                        ? Expanded(
                            child: ListView.builder(
                              itemCount:
                                  _attendanceResponse!.d!.data![0].length,
                              itemBuilder: (context, index) {
                                Datum attendance =
                                    _attendanceResponse!.d!.data![0][index];
                                return ListTile(
                                  title: Text('Date: ${attendance.date}'),
                                  subtitle: Text(
                                      'In: ${attendance.intime}, Out: ${attendance.outtime}'),
                                  // trailing: Text(attendance.attType.toString()),
                                );
                              },
                            ),
                          )
                        : Container(
                            child: Text('No attendance data available'),
                          ),
          ],
        ),
      ),
    );
  }
}
