import 'package:cms/data/data_sources/applied_leaves_datasource.dart';
import 'package:cms/data/models/applied_leaves_model.dart';
import 'package:cms/domain/repositories/applied_leaves_repository.dart';

class AppliedLeaveRepositoryImpl implements AppliedLeaveRepository {
  final AppliedLeavesDatasource datasource;
  AppliedLeaveRepositoryImpl(this.datasource);

  @override
  Future<AppliedLeavesDtos?> appliedleaves() async {
    try {
      return datasource.appliedleaves();
    } catch (e) {}
    return null;
  }
}
