import 'package:cms/data/models/login_model.dart';
import 'package:cms/domain/request/login_request.dart';

abstract class LoginRepository {
  Future<LoginDtos?> login(LoginRequest loginRequest);
}
