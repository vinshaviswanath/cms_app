import 'package:cms/data/data_sources/reset_password_datasource.dart';
import 'package:cms/data/models/reset_password_model.dart';
import 'package:cms/domain/repositories/reset_password_repository.dart';

class ResetPasswordRepositoryImpl implements ResetPasswordRepository {
  ResetPasswordDatasource resetPasswordDatasource;
  ResetPasswordRepositoryImpl(this.resetPasswordDatasource);
  @override
  Future<ResetPasswordDtos?> resetpassword(String Username) {
    return resetPasswordDatasource.resetpassword(Username);
  }
}
