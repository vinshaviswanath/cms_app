import '../../data/models/attendance_list_model.dart';

abstract class AttendanceListRepository {
  Future<AttendanceListDtos?> attendancelist();
}
