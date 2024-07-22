import 'package:flutter/material.dart';

class ColourContainers extends StatefulWidget {
  const ColourContainers({super.key});

  @override
  State<ColourContainers> createState() => _ColourContainersState();
}

class _ColourContainersState extends State<ColourContainers> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            height: height * 0.13,
            width: width * 0.18,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color(0xfff28A745),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Icon(
                    Icons.front_hand,
                    size: 14,
                  ),
                  Text(
                    "7",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Present",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "1",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Absent",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  )
                ],
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color.fromARGB(255, 232, 174, 2),
            ),
            height: height * 0.13,
            width: width * 0.18,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Icon(
                    Icons.timelapse_sharp,
                    size: 14,
                  ),
                  Text(
                    "7",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Late",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "1",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Early Leave",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  )
                ],
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color(0xfffDC3545),
            ),
            height: height * 0.13,
            width: width * 0.18,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Icon(
                    Icons.move_to_inbox,
                    size: 14,
                  ),
                  Text(
                    "7",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Leave",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "1",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Saturday off",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  )
                ],
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color(0xfff17A2B8),
            ),
            height: height * 0.13,
            width: width * 0.18,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Icon(
                    Icons.person_pin_rounded,
                    size: 14,
                  ),
                  Text(
                    "7",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Onsite",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "1",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "WFH",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  )
                ],
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color(0xfffDF7440),
            ),
            height: height * 0.13,
            width: width * 0.18,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Icon(
                    Icons.flag,
                    size: 14,
                  ),
                  Text(
                    "7",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Weekends",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "1",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Holidays",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
