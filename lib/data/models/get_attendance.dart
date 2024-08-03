import 'dart:convert';

GetAttendanceResponse getAttendenceResponseFromJson(String str) =>
    GetAttendanceResponse.fromJson(json.decode(str));

String getAttendenceResponseToJson(GetAttendanceResponse data) =>
    json.encode(data.toJson());

class GetAttendanceResponse {
  D? d;

  GetAttendanceResponse({
    this.d,
  });

  factory GetAttendanceResponse.fromJson(Map<String, dynamic> json) =>
      GetAttendanceResponse(
        d: json["d"] == null ? null : D.fromJson(json["d"]),
      );

  Map<String, dynamic> toJson() => {
        "d": d?.toJson(),
      };
}

class D {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<Datum>>? data;

  D({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });

  factory D.fromJson(Map<String, dynamic> json) => D(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? null
            : List<List<Datum>>.from(json["DATA"]
                .map((x) => List<Datum>.from(x.map((x) => Datum.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? null
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class Datum {
  int? id;
  int? empId;
  String? date;
  String? intime;
  String? outtime;
  TType? attType;
  int? attStatus;
  String? inTime;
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

  Datum({
    this.id,
    this.empId,
    this.date,
    this.intime,
    this.outtime,
    this.attType,
    this.attStatus,
    this.inTime,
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
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["ID"],
        empId: json["EmpID"],
        date: json["Date"],
        intime: json["Intime"],
        outtime: json["Outtime"],
        attType:
            json["AttType"] == null ? null : tTypeValues.map[json["AttType"]],
        attStatus: json["AttStatus"],
        inTime: json["InTime"],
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
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "EmpID": empId,
        "Date": date,
        "Intime": intime,
        "Outtime": outtime,
        "AttType": attType == null ? null : tTypeValues.reverse[attType],
        "AttStatus": attStatus,
        "InTime": inTime,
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
