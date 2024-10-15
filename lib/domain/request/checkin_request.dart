import 'dart:convert';

import 'package:intl/intl.dart';

class CheckinRequest {
  final List<String> empIds;
  final DateTime date;
  final String time;
  final int siteId;
  CheckinRequest({
    required this.empIds,
    required this.date,
    required this.time,
    required this.siteId,
  });
  Map<String, dynamic> toJson(int userId) {
    print("checkin siteid${siteId}");
    List<Map<String, dynamic>> empIdList = empIds.map((id) {
      return {"EmpID": id};
    }).toList();
    String empIdJsonString = jsonEncode(empIdList);
    print("empIdList: $empIdList");
    print("EMPID JSON String: $empIdJsonString");

    return {
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "OnsitePunchIn"},
        {"Key": "UserID", "Value": userId.toString()},
        {"Key": "SiteID", "Value": siteId},
        {"Key": "EMPID", "Value": empIdJsonString},
        {"Key": "Date", "Value": DateFormat("dd-MMM-yyyy").format(date)},
        {"Key": "Time", "Value": time}
      ],
    };
  }
}
