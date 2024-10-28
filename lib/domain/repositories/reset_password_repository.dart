import 'package:cms/data/models/reset_password_model.dart';

abstract class ResetPasswordRepository {
  Future<ResetPasswordDtos?> resetpassword(String Username);
}
