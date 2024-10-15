import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../logic/score_provider.dart';

class MyscoreWidget extends StatefulWidget {
  const MyscoreWidget({super.key});

  @override
  State<MyscoreWidget> createState() => _MyscoreWidgetState();
}

class _MyscoreWidgetState extends State<MyscoreWidget> {
  @override
  void initState() {
    super.initState();
    Provider.of<ScoreProvider>(context, listen: false).myscore();
  }

  @override
  Widget build(BuildContext context) {
    final myScores = Provider.of<ScoreProvider>(context).myscores?.data ?? [];

    return Container(
      width: MediaQuery.of(context).size.width * 0.90,
      height: 90,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 244, 249, 252),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: myScores.length,
              itemBuilder: (context, index) {
                final score = myScores[index];
                return Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xfffDFDFDF),
                          width: 1,
                        ),
                      ),
                      child: Tooltip(
                        message: score.info,
                        decoration: BoxDecoration(
                          border: Border.all(width: .05),
                          color:
                              Colors.white, // Background color of the tooltip
                          borderRadius: BorderRadius.circular(
                              4), // Optional: rounded corners
                        ),
                        textStyle: GoogleFonts.raleway(
                          color: Color(0xfff3D3E8A),
                          fontSize: 10, // Optional: customize font size
                        ),
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: Color(0xfffFFEBE9),
                          child: Text(
                            '${score.perc}%',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
