import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LeadEnqwidget extends StatelessWidget {
  const LeadEnqwidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (BuildContext context) {
            return Container(
              padding: EdgeInsets.all(4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      context.pushNamed("createLead");
                      context.pop();
                    },
                    child: Text('Lead'),
                    style: ElevatedButton.styleFrom(minimumSize: Size(150, 40)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.pushNamed("productypes");
                      context.pop();
                    },
                    child: Text('Enquiry'),
                    style: ElevatedButton.styleFrom(minimumSize: Size(150, 40)),
                  ),
                ],
              ),
            );
          },
        );
      },
      child: Container(
        width: width * 0.44,
        height: height * 0.26,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 211, 210, 214), Color(0xFFFB9E5F2)],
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
                    color: Color(0xFFF8AC4D4),
                    borderRadius: BorderRadius.circular(20)),
                child: Icon(
                  Icons.person,
                  size: 50,
                  color: Color(0xFFF4D90A2),
                ),
              ),
              SizedBox(height: 8),
              Column(
                children: [
                  Text(
                    'Lead/Enq',
                    style: GoogleFonts.raleway(
                      color: Color(0xFFF5FA9BC),
                      fontSize: 19,
                    ),
                  ),
                  Text(
                    "Generation",
                    style: GoogleFonts.raleway(
                      color: Color(0xFFF5FA9BC),
                      fontSize: 19,
                    ),
                  )
                ],
              ),
              SizedBox(height: 10),
              CircleAvatar(
                backgroundColor: Color(0xFFF8AC4D4),
                radius: 15,
                child: IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (BuildContext context) {
                        return Container(
                          padding: EdgeInsets.all(4.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  context.pushNamed("createLead");
                                  context.pop();
                                },
                                child: Text('Lead'),
                                style: ElevatedButton.styleFrom(
                                    minimumSize: Size(150, 40)),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  context.pushNamed("productypes");
                                  context.pop();
                                },
                                child: Text('Enquiry'),
                                style: ElevatedButton.styleFrom(
                                    minimumSize: Size(150, 40)),
                              ),
                            ],
                          ),
                        );
                      },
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
