import 'package:cms/data/data_sources/holidays_list_datasource.dart';
import 'package:cms/data/models/holidays_list_model.dart';
import 'package:cms/domain/repositories/holidayslist_repository.dart';

class HolidaysListRepositoryImpl implements HolidaysListRepository {
  HolidaysListDatasource datasource;
  HolidaysListRepositoryImpl(this.datasource);

  @override
  Future<HolidaysDtos?> fetchHolidays() async {
    try {
      return datasource.fetchHolidays();
    } catch (e) {
      throw (e);
    }
  }
}
