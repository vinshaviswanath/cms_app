class AttendanceListData {
  int? id;
  int? empId;
  String? date;
  String? inTime;
  String? outTime;
  String? requestType;
  String? place;
  String? remark;
  String? createdOn;
  String? status;
  String? actionOn;
  String? actionBy;

  AttendanceListData({
    this.id,
    this.empId,
    this.date,
    this.inTime,
    this.outTime,
    this.requestType,
    this.place,
    this.remark,
    this.createdOn,
    this.status,
    this.actionOn,
    this.actionBy,
  });

  factory AttendanceListData.fromJson(Map<String, dynamic> json) =>
      AttendanceListData(
        id: json["ID"],
        empId: json["EmpID"],
        date: json["Date"],
        inTime: json["InTime"],
        outTime: json["OutTime"],
        requestType: json["RequestType"],
        place: json["Place"],
        remark: json["Remark"],
        createdOn: json["CreatedOn"],
        status: json["Status"],
        actionOn: json["ActionOn"],
        actionBy: json["ActionBy"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "EmpID": empId,
        "Date": date,
        "InTime": inTime,
        "OutTime": outTime,
        "RequestType": requestType,
        "Place": place,
        "Remark": remark,
        "CreatedOn": createdOn,
        "Status": status,
        "ActionOn": actionOn,
        "ActionBy": actionBy,
      };
}
