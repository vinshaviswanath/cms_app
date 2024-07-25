import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AttendanceDetailPage extends StatelessWidget {
  final String date;
  final String? checkIn;
  final String? checkOut;
  final String workingHours;

  AttendanceDetailPage({
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.workingHours,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Attendance'),
        backgroundColor: Color(0xFFF2F5FC),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Date: ${DateFormat('dd-MMM-yyyy').format(DateFormat('dd-MMM-yyyy').parse(date))}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Check-In: ${checkIn ?? '-----'}',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              'Check-Out: ${checkOut ?? '-----'}',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              'Working Hours: $workingHours',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
