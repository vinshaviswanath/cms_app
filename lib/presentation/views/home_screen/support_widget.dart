import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Supportwidget extends StatelessWidget {
  const Supportwidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        context.pushNamed("createsupport");
      },
      child: Container(
        width: width * 0.44,
        height: height * 0.26,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 211, 210, 214),
              Color(0XFFFCCE8C1),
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
                    color: Color(0xFFFB6C9AD),
                    borderRadius: BorderRadius.circular(20)),
                child: Icon(
                  Icons.headset_mic_rounded,
                  size: 50,
                  color: Color(0xFFF83AB74),
                ),
              ),
              SizedBox(height: 8),
              Column(
                children: [
                  Text(
                    'Support',
                    style: GoogleFonts.raleway(
                      color: Color(0xFFF83AB74),
                      fontSize: 19,
                    ),
                  ),
                  Text(
                    'Registration',
                    style: GoogleFonts.raleway(
                      color: Color(0xFFF83AB74),
                      fontSize: 19,
                    ),
                  )
                ],
              ),
              SizedBox(height: 10),
              CircleAvatar(
                backgroundColor: Color(0xFFFB6C9AD),
                radius: 15,
                child: IconButton(
                  onPressed: () {
                    context.pushNamed("createsupport");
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
