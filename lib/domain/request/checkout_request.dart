import 'package:intl/intl.dart';

class CheckOutRequest {
  final String empid;
  final DateTime date;
  final String time;
  final String remarks;
  final int siteId;
  CheckOutRequest({
    required this.empid,
    required this.date,
    required this.time,
    required this.remarks,
    required this.siteId,
  });
  Map<String, dynamic> toJson(int userId) {
    print("checkout siteid${siteId}");
    return {
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "OnsitePunchOut"},
        {"Key": "UserID", "Value": userId},
        {"Key": "SiteID", "Value": siteId},
        {
          "Key": "EMPID",
          "Value": "[{\"EmpID\":7},{\"EmpID\":1036},{\"EmpID\":1037}]"
        },
        {"Key": "Date", "Value": DateFormat("dd-MMM-yyyy").format(date)},
        {
          "Key": "Time",
          "Value": time,
        },
        {"Key": "Remarks", "Value": remarks}
      ]
    };
  }
}
