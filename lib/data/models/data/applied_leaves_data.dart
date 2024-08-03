class AppliedLeavesData {
  int? id;
  int? empId;
  String? leaveStartDate;
  String? leaveEndDate;
  double? totalDays;
  String? morningHalf;
  String? noonHalf;
  String? reason;
  String? createdOn;
  String? status;
  String? appRemark;
  String? actionOn;
  String? actionBy;
  String? leavetype;

  AppliedLeavesData(
      {this.id,
      this.empId,
      this.leaveStartDate,
      this.leaveEndDate,
      this.totalDays,
      this.morningHalf,
      this.noonHalf,
      this.reason,
      this.createdOn,
      this.status,
      this.appRemark,
      this.actionOn,
      this.actionBy,
      this.leavetype});

  factory AppliedLeavesData.fromJson(Map<String, dynamic> json) =>
      AppliedLeavesData(
          id: json["ID"],
          empId: json["EmpID"],
          leaveStartDate: json["LeaveStartDate"],
          leaveEndDate: json["LeaveEndDate"],
          totalDays: json["TotalDays"]?.toDouble(),
          morningHalf: json["MorningHalf"],
          noonHalf: json["NoonHalf"],
          reason: json["Reason"],
          createdOn: json["CreatedOn"],
          status: json["Status"],
          appRemark: json["AppRemark"],
          actionOn: json["ActionOn"],
          actionBy: json["ActionBy"],
          leavetype: json["LeaveType"]);

  Map<String, dynamic> toJson() => {
        "ID": id,
        "EmpID": empId,
        "LeaveStartDate": leaveStartDate,
        "LeaveEndDate": leaveEndDate,
        "TotalDays": totalDays,
        "MorningHalf": morningHalf,
        "NoonHalf": noonHalf,
        "Reason": reason,
        "CreatedOn": createdOn,
        "Status": status,
        "AppRemark": appRemark,
        "ActionOn": actionOn,
        "ActionBy": actionBy,
        "LeaveType": leavetype,
      };
}
