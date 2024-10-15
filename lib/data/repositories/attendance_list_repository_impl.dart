import 'package:cms/data/data_sources/attendance_list_datasource.dart';
import 'package:cms/data/models/attendance_list_model.dart';
import 'package:cms/domain/repositories/attendance_list_repository.dart';

class AttendanceListRepositoryImpl implements AttendanceListRepository {
  final AttendanceListDatsource datsource;
  AttendanceListRepositoryImpl(this.datsource);

  @override
  Future<AttendanceListDtos?> attendancelist() async {
    try {
      return datsource.attendancelist();
    } catch (e) {}
    return null;
  }
}
