import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../fetch_allonsite.dart/fetch_allonsite.dart';

class Onsitewidget extends StatelessWidget {
  const Onsitewidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 158,
      height: 208,
      decoration: BoxDecoration(
        color: Color(0xFFFE2D3F9),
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
                  color: Color(0xFFFBEA9E0),
                  borderRadius: BorderRadius.circular(20)),
              child: Icon(
                Icons.edit_note_sharp,
                size: 50,
                color: Color(0xFFF7E5BB8),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Onsite',
              style: GoogleFonts.raleway(
                color: Color(0xFFF7E5BB8),
                fontSize: 19,
              ),
            ),
            SizedBox(height: 10),
            CircleAvatar(
              backgroundColor: Color(0xFFFBEA9E0),
              radius: 15,
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FetchAllOnsite(),
                    ),
                  );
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
            )
          ],
        ),
      ),
    );
  }
}
