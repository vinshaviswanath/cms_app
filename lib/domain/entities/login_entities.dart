import 'package:cms/data/models/login_model.dart';

class LoginEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<List<LoginDtos>>? data;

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

  LoginEntities({
    this.type,
    this.status,
    this.message,
    this.id,
    this.data,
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
}
