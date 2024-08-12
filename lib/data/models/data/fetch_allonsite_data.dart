class FetchAllOnsiteData {
  int? slNo;
  int? id;
  String? date;
  String? time;
  String? visitType;
  String? customerName;
  String? address;
  String? place;
  String? contactPerson;
  String? contactNumber;
  String? remarks;
  String? siteStatus;
  String? allocatedBy;
  String? allocatedOn;
  dynamic inTime;
  dynamic outTime;
  dynamic siteRemark;
  dynamic siteRating;
  dynamic siteFeedback;
  dynamic feedBackDate;
  String? status;
  String? allocatedExe;
  int? TimeSpent;

  FetchAllOnsiteData({
    this.slNo,
    this.id,
    this.date,
    this.time,
    this.visitType,
    this.customerName,
    this.address,
    this.place,
    this.contactPerson,
    this.contactNumber,
    this.remarks,
    this.siteStatus,
    this.allocatedBy,
    this.allocatedOn,
    this.inTime,
    this.outTime,
    this.siteRemark,
    this.siteRating,
    this.siteFeedback,
    this.feedBackDate,
    this.status,
    this.allocatedExe,
    this.TimeSpent,
  });
  factory FetchAllOnsiteData.fromJson(Map<String, dynamic> json) =>
      FetchAllOnsiteData(
        slNo: json["SlNo"],
        id: json["ID"],
        date: json["Date"],
        time: json["time"],
        visitType: json["VisitType"],
        customerName: json["CustomerName"],
        address: json["Address"],
        place: json["Place"],
        contactPerson: json["ContactPerson"],
        contactNumber: json["ContactNumber"],
        remarks: json["Remarks"],
        siteStatus: json["SiteStatus"],
        allocatedBy: json["AllocatedBy"],
        allocatedOn: json["AllocatedOn"],
        inTime: json["InTime"],
        outTime: json["OutTime"],
        siteRemark: json["SiteRemark"],
        siteRating: json["SiteRating"],
        siteFeedback: json["SiteFeedback"],
        feedBackDate: json["FeedBackDate"],
        status: json["Status"],
        allocatedExe: json["AllocatedExe"],
        TimeSpent: json["TimeSpent"],
      );

  Map<String, dynamic> toJson() => {
        "SlNo": slNo,
        "ID": id,
        "Date": date,
        "time": time,
        "VisitType": visitType,
        "CustomerName": customerName,
        "Address": address,
        "Place": place,
        "ContactPerson": contactPerson,
        "ContactNumber": contactNumber,
        "Remarks": remarks,
        "SiteStatus": siteStatus,
        "AllocatedBy": allocatedBy,
        "AllocatedOn": allocatedOn,
        "InTime": inTime,
        "OutTime": outTime,
        "SiteRemark": siteRemark,
        "SiteRating": siteRating,
        "SiteFeedback": siteFeedback,
        "FeedBackDate": feedBackDate,
        "Status": status,
        "AllocatedExe": allocatedExe,
        "TimeSpent": TimeSpent,
      };
}
