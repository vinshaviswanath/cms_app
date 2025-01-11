class LoginData {
  int? userId;
  String? empCode;
  String? title;
  String? firstName;
  String? middleName;
  String? lastName;
  String? username;
  String? mobile;
  String? email;
  String? cmpEmail;
  String? cmpMobile;
  int? photoFileId;
  int? isEmployee;
  String? usertype;
  String? empRoles;
  int? isMgr;
  int? plannerAccess;
  int? mConnectAccess;
  int? mFundAccess;
  int? mConnectId;
  String? token;
  String? tokenExpiry;
  int? showTask;
  int? taskCount;
  LoginData(
      {this.userId,
      this.empCode,
      this.title,
      this.firstName,
      this.middleName,
      this.lastName,
      this.username,
      this.mobile,
      this.email,
      this.cmpEmail,
      this.cmpMobile,
      this.photoFileId,
      this.isEmployee,
      this.usertype,
      this.empRoles,
      this.isMgr,
      this.plannerAccess,
      this.mConnectAccess,
      this.mFundAccess,
      this.mConnectId,
      this.token,
      this.tokenExpiry,
      this.showTask,
      this.taskCount});
  factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
      userId: json["UserID"],
      empCode: json["EmpCode"],
      title: json["Title"],
      firstName: json["FirstName"],
      middleName: json["MiddleName"],
      lastName: json["LastName"],
      username: json["Username"],
      mobile: json["Mobile"],
      email: json["Email"],
      cmpEmail: json["CmpEmail"],
      cmpMobile: json["CmpMobile"],
      photoFileId: json["PhotoFileID"],
      isEmployee: json["IsEmployee"],
      usertype: json["Usertype"],
      empRoles: json["EmpRoles"],
      isMgr: json["IsMgr"],
      plannerAccess: json["PlannerAccess"],
      mConnectAccess: json["mConnectAccess"],
      mFundAccess: json["mFundAccess"],
      mConnectId: json["mConnectID"],
      token: json["Token"],
      tokenExpiry: json["TokenExpiry"],
      showTask: json["ShowTask"],
      taskCount: json["TaskCount"]);

  Map<String, dynamic> toJson() => {
        "UserID": userId,
        "EmpCode": empCode,
        "Title": title,
        "FirstName": firstName,
        "MiddleName": middleName,
        "LastName": lastName,
        "Username": username,
        "Mobile": mobile,
        "Email": email,
        "CmpEmail": cmpEmail,
        "CmpMobile": cmpMobile,
        "PhotoFileID": photoFileId,
        "IsEmployee": isEmployee,
        "Usertype": usertype,
        "EmpRoles": empRoles,
        "IsMgr": isMgr,
        "PlannerAccess": plannerAccess,
        "mConnectAccess": mConnectAccess,
        "mFundAccess": mFundAccess,
        "mConnectID": mConnectId,
        "Token": token,
        "TokenExpiry": tokenExpiry,
        "ShowTask": showTask,
        "TaskCount": taskCount
      };
}
