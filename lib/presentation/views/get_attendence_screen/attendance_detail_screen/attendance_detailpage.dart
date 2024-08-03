import 'package:animations/animations.dart';
import 'package:cms/presentation/views/get_attendence_screen/attendance_detail_screen/info_dialogbox.dart';
import 'package:fluid_dialog/fluid_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
        title: Row(
          children: [
            Text(
              'Attendance',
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
                          height: 192,
                          width: 180,
                          child: AttendancedetailDialogbox(),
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
