class AttendanceApprovalRequest {
  final String date;
  final String inTime;
  final String outTime;
  final String location;
  final String remark;
  final String attendancetype;
  AttendanceApprovalRequest({
    required this.date,
    required this.inTime,
    required this.outTime,
    required this.location,
    required this.remark,
    required this.attendancetype,
  });
  Map<String, dynamic> toJson(int userId) {
    return {
      "request": [
        {"Key": "type", "Value": "Create_AttendanceApprovalRequest"},
        {"Key": "mid", "Value": "0"},
        {"Key": "EmpID", "Value": userId},
        {"Key": "Date", "Value": date},
        {"Key": "InTime", "Value": inTime},
        {"Key": "OutTime", "Value": outTime},
        {"Key": "location", "Value": location},
        {"Key": "Remark", "Value": remark},
        {"Key": "vType", "Value": attendancetype},
      ]
    };
  }
}
