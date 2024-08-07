import '../../domain/repositories/get_attendance_repository.dart';
import '../data_sources/get_attendance_datasource.dart';
import '../models/getattendance_model.dart';

class GetAttendanceRepositoryImpl implements GetAttendanceRepository {
  GetAttendanceDatasource datasource;
  GetAttendanceRepositoryImpl(this.datasource);

  @override
  Future<GetAttendanceDtos?> fetchAttendance(
      String fromDate, String toDate) async {
    try {
      return datasource.fetchAttendance(fromDate, toDate);
    } catch (e) {
      throw (e);
    }
  }
}
