// To parse this JSON data, do
//
//     final loginwithPinResponse = loginwithPinResponseFromJson(jsonString);

import 'dart:convert';

LoginwithPinResponse loginwithPinResponseFromJson(String str) => LoginwithPinResponse.fromJson(json.decode(str));

String loginwithPinResponseToJson(LoginwithPinResponse data) => json.encode(data.toJson());

class LoginwithPinResponse {
    D? d;

    LoginwithPinResponse({
        this.d,
    });

    factory LoginwithPinResponse.fromJson(Map<String, dynamic> json) => LoginwithPinResponse(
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
        data: json["DATA"] == null ? [] : List<List<Datum>>.from(json["DATA"]!.map((x) => List<Datum>.from(x.map((x) => Datum.fromJson(x))))),
    );

    Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null ? [] : List<dynamic>.from(data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
    };
}

class Datum {
    int? userId;
    String? empCode;
    String? title;
    String? firstName;
    String? middleName;
    String? lastName;
    String? username;
    dynamic mobile;
    dynamic email;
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

    Datum({
        this.userId,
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
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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
    );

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
    };
}
