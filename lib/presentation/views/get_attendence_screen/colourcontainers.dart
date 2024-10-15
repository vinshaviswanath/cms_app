import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../logic/get_attendance_provider.dart';

class ColourContainers extends StatefulWidget {
  const ColourContainers({super.key});

  @override
  State<ColourContainers> createState() => _ColourContainersState();
}

class _ColourContainersState extends State<ColourContainers> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final attendanceProvider =
        Provider.of<GetAttendanceProvider>(context, listen: false);
    attendanceProvider.fetchHolidayCount();
    attendanceProvider.fetchLateCount();
    attendanceProvider.fetchearlyOutCount();
    attendanceProvider.fetcPresentCount();
    attendanceProvider.countOnsiteRequest();
    attendanceProvider.countSaturdayOff();
    attendanceProvider.workFromHomeCount();
    attendanceProvider.fetchLeaveCount();
    attendanceProvider.sunday;
    attendanceProvider.absent;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final attendanceProvider =
        Provider.of<GetAttendanceProvider>(context, listen: false);
    final holidayCount = attendanceProvider.fetchHolidayCount();
    final latecount = attendanceProvider.fetchLateCount();
    final earlyOutcount = attendanceProvider.fetchearlyOutCount();
    final presentcount = attendanceProvider.fetcPresentCount();
    final onsiteCount = attendanceProvider.countOnsiteRequest();
    final satofCount = attendanceProvider.countSaturdayOff();
    final wfhCount = attendanceProvider.workFromHomeCount();
    final leaveCount = attendanceProvider.fetchLeaveCount();
    final sundayCount = attendanceProvider.sunday;
    final absentCount = attendanceProvider.absent;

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
              color: Color(0xfffDC3545),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Icon(
                    Icons.move_to_inbox,
                    size: 14,
                  ),
                  Text(
                    "${leaveCount}",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Leave",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "${satofCount}",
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
                    "$latecount",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Late",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "${earlyOutcount}",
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
              color: Color(0xfff28A745),
            ),
            height: height * 0.13,
            width: width * 0.18,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Icon(
                    Icons.front_hand,
                    size: 14,
                  ),
                  Text(
                    "${presentcount}",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Present",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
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
                    "${onsiteCount}",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Onsite",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "${wfhCount}",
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
                    "${sundayCount}",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    "Weekends",
                    style: TextStyle(fontSize: 6, color: Colors.white),
                  ),
                  Text(
                    "$holidayCount",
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
