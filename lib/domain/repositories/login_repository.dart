import 'package:cms/data/models/login_model.dart';
import 'package:cms/domain/request/login_request.dart';

import '../../data/models/login_BioPin_model.dart';

abstract class LoginRepository {
  Future<LoginDtos?> login(LoginRequest loginRequest);
  Future<LoginBioPinDtos?> loginWithPin();
  Future<LoginBioPinDtos?> loginWithBio();
}
