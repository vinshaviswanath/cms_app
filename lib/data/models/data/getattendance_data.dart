class GetAttendanceData {
  int? id;
  int? empId;
  String? date;
  String? intime;
  String? outtime;
  TType? attType;
  int? attStatus;
  // String? inTime;
  String? outTime;
  TType? requestType;
  String? place;
  String? remark;
  String? createdOn;
  Status? status;
  String? actionOn;
  String? actionBy;
  String? leaveStartDate;
  String? leaveEndDate;
  double? totalDays;
  String? morningHalf;
  String? noonHalf;
  String? reason;
  String? appRemark;
  String? LeaveStatus;
  String? LeaveType;
  String? LateIn;
  String? EarlyOut;
  String? Holiday;
  GetAttendanceData({
    this.id,
    this.empId,
    this.date,
    this.intime,
    this.outtime,
    this.attType,
    this.attStatus,
    //  this.inTime,
    this.outTime,
    this.requestType,
    this.place,
    this.remark,
    this.createdOn,
    this.status,
    this.actionOn,
    this.actionBy,
    this.leaveStartDate,
    this.leaveEndDate,
    this.totalDays,
    this.morningHalf,
    this.noonHalf,
    this.reason,
    this.appRemark,
    this.LeaveStatus,
    this.LeaveType,
    this.LateIn,
    this.EarlyOut,
    this.Holiday,
  });
  factory GetAttendanceData.fromJson(Map<String, dynamic> json) =>
      GetAttendanceData(
          id: json["ID"] ?? 0,
          empId: json["EmpID"] ?? 0,
          date: json["Date"] ?? "",
          intime: json["Intime"],
          outtime: json["Outtime"],
          attType:
              json["AttType"] == null ? null : tTypeValues.map[json["AttType"]],
          attStatus: json["AttStatus"],
          // inTime: json["InTime"],
          outTime: json["OutTime"],
          requestType: json["RequestType"] == null
              ? null
              : tTypeValues.map[json["RequestType"]],
          place: json["Place"],
          remark: json["Remark"],
          createdOn: json["CreatedOn"],
          status:
              json["Status"] == null ? null : statusValues.map[json["Status"]],
          actionOn: json["ActionOn"],
          actionBy: json["ActionBy"],
          leaveStartDate: json["LeaveStartDate"],
          leaveEndDate: json["LeaveEndDate"],
          totalDays: json["TotalDays"]?.toDouble(),
          morningHalf: json["MorningHalf"],
          noonHalf: json["NoonHalf"],
          reason: json["Reason"],
          appRemark: json["AppRemark"],
          LeaveStatus: json["LeaveStatus"],
          LeaveType: json["LeaveType"],
          LateIn: json["LateIn"],
          EarlyOut: json["EarlyOut"],
          Holiday: json["Holiday"]);
  Map<String, dynamic> toJson() => {
        "ID": id,
        "EmpID": empId,
        "Date": date,
        "Intime": intime,
        "Outtime": outtime,
        "AttType": attType == null ? null : tTypeValues.reverse[attType],
        "AttStatus": attStatus,
        //  "InTime": inTime,
        "OutTime": outTime,
        "RequestType":
            requestType == null ? null : tTypeValues.reverse[requestType],
        "Place": place,
        "Remark": remark,
        "CreatedOn": createdOn,
        "Status": status == null ? null : statusValues.reverse[status],
        "ActionOn": actionOn,
        "ActionBy": actionBy,
        "LeaveStartDate": leaveStartDate,
        "LeaveEndDate": leaveEndDate,
        "TotalDays": totalDays,
        "MorningHalf": morningHalf,
        "NoonHalf": noonHalf,
        "Reason": reason,
        "AppRemark": appRemark,
        "LeaveStatus": LeaveStatus,
        "LeaveType": LeaveType,
        "LateIn": LateIn,
        "EarlyOut": EarlyOut,
        "Holiday": Holiday,
      };
}

enum TType {
  LANA,
  ONSITE_REQUEST,
  PUNCHING_MISSED,
  SATURDAY_OFF,
  WORK_FROM_HOME
}

final tTypeValues = EnumValues({
  "LANA": TType.LANA,
  "Onsite Request": TType.ONSITE_REQUEST,
  "Punching Missed": TType.PUNCHING_MISSED,
  "Saturday Off": TType.SATURDAY_OFF,
  "Work From Home": TType.WORK_FROM_HOME
});

enum Status { APPROVED, PENDING }

final statusValues =
    EnumValues({"Approved": Status.APPROVED, "Pending": Status.PENDING});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;
  EnumValues(this.map);
  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
