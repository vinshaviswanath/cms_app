import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Attendancewidget extends StatelessWidget {
  const Attendancewidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        context.pushNamed("attendance");
      },
      child: Container(
        width: width * 0.44,
        height: height * 0.26,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 211, 210, 214),
              Color(0xFFFB9D5FF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 75,
                height: 75,
                decoration: BoxDecoration(
                    color: Color(0xFFFABBFDF),
                    borderRadius: BorderRadius.circular(20)),
                child: Icon(
                  Icons.calendar_month_sharp,
                  size: 50,
                  color: Color(0xFFF5777AC),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Attendance',
                style: GoogleFonts.raleway(
                  color: Color(0xFFF5777AC),
                  fontSize: 19,
                ),
              ),
              SizedBox(height: 10),
              CircleAvatar(
                backgroundColor: Color(0XFFF869FC5),
                radius: 15,
                child: IconButton(
                  onPressed: () {
                    context.pushNamed("attendance");
                  },
                  color: Colors.white,
                  icon: Icon(
                    Icons.arrow_forward_ios,
                    color: Theme.of(context)
                        .iconTheme
                        .copyWith(color: Colors.white)
                        .color,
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
