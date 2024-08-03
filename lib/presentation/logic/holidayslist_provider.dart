import 'package:cms/data/models/holidays_list_model.dart';
import 'package:cms/domain/repositories/holidayslist_repository.dart';
import 'package:flutter/material.dart';

class HolidaysListProvider with ChangeNotifier {
  final HolidaysListRepository repository;
  HolidaysListProvider({required this.repository});

  HolidaysDtos? holiday;
  HolidaysDtos? get _holiday => holiday;

  Future<HolidaysDtos?> fetchHolidays() async {
    try {
      final holidays = await repository.fetchHolidays();
      holiday = holidays;
      notifyListeners();
      return holidays;
    } catch (e) {
      throw (e);
    }
  }
}
