import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomContainer extends StatefulWidget {
  const BottomContainer({super.key});

  @override
  State<BottomContainer> createState() => _BottomContainerState();
}

class _BottomContainerState extends State<BottomContainer> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: height * 0.07,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(16),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: width * 0.45,
                height: height * 0.07,
                child: ElevatedButton(
                  onPressed: () {
                    context.pushNamed("attendanceapproval");
                  },
                  child: Text(
                    'Mark Attendance',
                    style: GoogleFonts.raleway(fontSize: 14),
                  ),
                ),
              ),
              SizedBox(
                width: width * 0.45,
                height: height * 0.07,
                child: ElevatedButton(
                  onPressed: () {
                    context.pushNamed("applyleave");
                  },
                  child: Text(
                    'Apply Leave',
                    style: GoogleFonts.raleway(fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
