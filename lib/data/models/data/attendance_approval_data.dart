class AttendanceData {
  int? id;
  String? date;
  String? inTime;
  String? outTime;
  String? place;
  String? remark;
  String? vType;
  int? createdBy;
  String? createdOn;
  String? createdOnTime;
  String? status;
  int? actionBy;
  String? actionOn;
  String? actionOnTime;
  String? createdName;
  String? actionName;
  String? actionRemark;
  String? inTime1;
  String? outTime1;
  int? empId;

  AttendanceData({
    this.id,
    this.date,
    this.inTime,
    this.outTime,
    this.place,
    this.remark,
    this.vType,
    this.createdBy,
    this.createdOn,
    this.createdOnTime,
    this.status,
    this.actionBy,
    this.actionOn,
    this.actionOnTime,
    this.createdName,
    this.actionName,
    this.actionRemark,
    this.inTime1,
    this.outTime1,
    this.empId,
  });

  factory AttendanceData.fromJson(Map<String, dynamic> json) => AttendanceData(
        id: json["ID"],
        date: json["Date"],
        inTime: json["InTime"],
        outTime: json["OutTime"],
        place: json["Place"],
        remark: json["Remark"],
        vType: json["vType"],
        createdBy: json["CreatedBy"],
        createdOn: json["CreatedOn"],
        createdOnTime: json["CreatedOnTime"],
        status: json["Status"],
        actionBy: json["ActionBy"],
        actionOn: json["ActionOn"],
        actionOnTime: json["ActionOnTime"],
        createdName: json["CreatedName"],
        actionName: json["ActionName"],
        actionRemark: json["ActionRemark"],
        inTime1: json["InTime1"],
        outTime1: json["OutTime1"],
        empId: json["EmpID"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "Date": date,
        "InTime": inTime,
        "OutTime": outTime,
        "Place": place,
        "Remark": remark,
        "vType": vType,
        "CreatedBy": createdBy,
        "CreatedOn": createdOn,
        "CreatedOnTime": createdOnTime,
        "Status": status,
        "ActionBy": actionBy,
        "ActionOn": actionOn,
        "ActionOnTime": actionOnTime,
        "CreatedName": createdName,
        "ActionName": actionName,
        "ActionRemark": actionRemark,
        "InTime1": inTime1,
        "OutTime1": outTime1,
        "EmpID": empId,
      };
}
