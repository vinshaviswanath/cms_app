import '../../data/models/holidays_list_model.dart';

abstract class HolidaysListRepository {
  Future<HolidaysDtos?> fetchHolidays();
}
