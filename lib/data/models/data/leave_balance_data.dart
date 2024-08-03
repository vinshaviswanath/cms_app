class LeaveBalanceData {
  int? id;
  String? leaveType;
  double? leaveBalance;

  LeaveBalanceData({
    this.id,
    this.leaveType,
    this.leaveBalance,
  });

  factory LeaveBalanceData.fromJson(Map<String, dynamic> json) =>
      LeaveBalanceData(
        id: json["ID"],
        leaveType: json["LeaveType"],
        leaveBalance: json["LeaveBalance"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "LeaveType": leaveType,
        "LeaveBalance": leaveBalance,
      };
}
