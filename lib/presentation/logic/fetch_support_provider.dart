import 'package:cms/data/models/fetch_support_model.dart';
import 'package:cms/domain/repositories/fetch_support_repository.dart';
import 'package:flutter/material.dart';

class FetchSupportProvider with ChangeNotifier {
  final FetchSupportRepository repository;

  FetchSupportProvider({required this.repository});
  int page = 1;
  String statusMessage = '';

  FetchSupportDtos? _support;
  FetchSupportDtos? get support => _support;

  Future<FetchSupportDtos?> fetchSupports() async {
    try {
      final fetchedSupports = await repository.fetchSupports(page, 15);
      _support = fetchedSupports;

      notifyListeners();

      return fetchedSupports;
    } catch (e) {
      statusMessage = 'Error fetching supports: $e';

      throw (e);
    }
  }
}
