class ApplyLeaveRequest {
  final int leavetype;
  final String startDate;
  final String endDate;
  final bool startHalf;
  final bool endHalf;
  final String reason;
  ApplyLeaveRequest({
    required this.leavetype,
    required this.startDate,
    required this.endDate,
    required this.startHalf,
    required this.endHalf,
    required this.reason,
  });

  Map<String, dynamic> toJson(int userId) {
    return {
      "request": [
        {"Key": "type", "Value": "Leave_CreateLeaveApplication"},
        {"Key": "mid", "Value": "0"},
        {"Key": "EmpID", "Value": userId},
        {"Key": "LeaveType", "Value": leavetype},
        {"Key": "StartDate", "Value": startDate},
        {"Key": "EndDate", "Value": endDate},
        {"Key": "StartHalf", "Value": startHalf ? "" : "Halfday"},
        {"Key": "EndtHalf", "Value": endHalf ? "" : "Halfday"},
        {"Key": "Reason", "Value": reason},
        {"Key": "FileID", "Value": "0"},
      ]
    };
  }
}
