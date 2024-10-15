class AppliedLeaveRequest {
  final String fromDate;
  final String toDate;
  AppliedLeaveRequest({
    required this.fromDate,
    required this.toDate,
  });

  Map<String, dynamic> toJson(int userId) {
    return {
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "LeaveList"},
        {"Key": "UserID", "Value": userId},
        {"Key": "FromDate", "Value": fromDate},
        {"Key": "ToDate", "Value": toDate}
      ]
    };
  }
}
