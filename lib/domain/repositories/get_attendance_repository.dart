import '../../data/models/getattendance_model.dart';

abstract class GetAttendanceRepository {
  Future<GetAttendanceDtos?> fetchAttendance(String fromDate, String toDate);
}
