import 'package:intl/intl.dart';

class CheckinRequest {
  final String empid;
  final DateTime date;
  final String time;
  final int siteId;
  CheckinRequest({
    required this.empid,
    required this.date,
    required this.time,
    required this.siteId,
  });
  Map<String, dynamic> toJson(int userId) {
    print("checkin siteid${siteId}");
    return {
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "OnsitePunchIn"},
        {"Key": "UserID", "Value": userId.toString()},
        {"Key": "SiteID", "Value": siteId},
        {
          "Key": "EMPID",
          "Value": "[{\"EmpID\":7},{\"EmpID\":1036},{\"EmpID\":1037}]"
        },
        {"Key": "Date", "Value": DateFormat("dd-MMM-yyyy").format(date)},
        {"Key": "Time", "Value": time}
      ],
    };
  }
}
