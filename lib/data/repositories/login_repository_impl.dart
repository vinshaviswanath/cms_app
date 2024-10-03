import 'package:cms/data/data_sources/login_datasource.dart';
import 'package:cms/data/models/login_BioPin_model.dart';
import 'package:cms/data/models/login_model.dart';
import 'package:cms/domain/repositories/login_repository.dart';
import 'package:cms/domain/request/login_request.dart';

class LoginRepositoryImpl implements LoginRepository {
  Logindatasource logindatasource;
  LoginRepositoryImpl(this.logindatasource);

  @override
  Future<LoginDtos?> login(LoginRequest loginRequest) {
    return logindatasource.login(loginRequest);
  }

  @override
  Future<LoginBioPinDtos?> loginWithBio() async {
    try {
      return await logindatasource.loginWithBio();
    } catch (e) {
      print(" error bio login user");
      throw (e);
    }
  }

  @override
  Future<LoginBioPinDtos?> loginWithPin() {
    return logindatasource.loginWithPin();
  }
}
