// To parse this JSON data, do
//
//     final loginResponse = loginResponseFromJson(jsonString);

import 'dart:convert';

import 'package:cms/domain/entities/login_entities.dart';

LoginDtos loginResponseFromJson(String str) =>
    LoginDtos.fromJson(json.decode(str));

String loginResponseToJson(LoginDtos data) => json.encode(data.toJson());

class LoginDtos extends LoginEntities {
  LoginDtos({
    String? type,
    int? status,
    int? id,
    String? message,
    List<List<LoginDtos>>? data,
    int? userId,
    String? empCode,
    String? title,
    String? firstName,
    String? middleName,
    String? lastName,
    String? username,
    String? mobile,
    String? email,
    String? cmpEmail,
    String? cmpMobile,
    int? photoFileId,
    int? isEmployee,
    String? usertype,
    String? empRoles,
    int? isMgr,
    int? plannerAccess,
    int? mConnectAccess,
    int? mFundAccess,
    int? mConnectId,
    String? token,
    String? tokenExpiry,
  }) : super(
          type: type,
          status: status,
          id: id,
          message: message,
          data: data,
          userId: userId,
          empCode: empCode,
          title: title,
          firstName: firstName,
          middleName: middleName,
          lastName: lastName,
          username: username,
          mobile: mobile,
          email: email,
          cmpEmail: cmpEmail,
          cmpMobile: cmpMobile,
          photoFileId: photoFileId,
          isEmployee: isEmployee,
          usertype: usertype,
          empRoles: empRoles,
          isMgr: isMgr,
          plannerAccess: plannerAccess,
          mConnectAccess: mConnectAccess,
          mFundAccess: mFundAccess,
          mConnectId: mConnectId,
          token: token,
          tokenExpiry: tokenExpiry,
        );

  factory LoginDtos.fromJson(Map<String, dynamic> json) => LoginDtos(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"] == null
            ? []
            : List<List<LoginDtos>>.from(json["DATA"]!.map((x) =>
                List<LoginDtos>.from(x.map((x) => LoginDtos.fromJson(x))))),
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
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data == null
            ? []
            : List<dynamic>.from(
                data!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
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
