import 'package:cms/data/models/data/fetch_support_data.dart';
import 'package:cms/domain/repositories/fetch_support_repository.dart';
import 'package:flutter/material.dart';

import '../../data/models/fetch_support_model.dart';

class FetchSupportProvider with ChangeNotifier {
  final FetchSupportRepository repository;

  FetchSupportProvider({required this.repository});

  int page = 1;
  String statusMessage = '';
  bool _isLoading = false;
  bool get isloading => _isLoading;
  String _SearchQuery = "";
  String get searchQuery => _SearchQuery;

  FetchSupportDtos? _support;
  FetchSupportDtos? get support => _support;
  String _filter = '';
  String get filter => _filter;

  List<FetchsupportData> get filteredData {
    final viewData = _support?.fetchSupportdata ?? [];
    if (_SearchQuery.isEmpty && _filter.isEmpty) {
      return viewData;
    }
    final query = _SearchQuery.toLowerCase();
    return viewData.where((data) {
      final matchesQuery =
          (data.product?.toLowerCase().contains(query) ?? false) ||
              (data.companyName?.toLowerCase().contains(query) ?? false) ||
              (data.contactPerson?.toLowerCase().contains(query) ?? false) ||
              (data.supportStatus?.toLowerCase().contains(query) ?? false) ||
              (data.place?.toLowerCase().contains(query) ?? false);

      final matchesFilter = _filter.isEmpty ||
          (data.supportStatus?.toLowerCase() == _filter.toLowerCase());

      return matchesQuery && matchesFilter;
    }).toList();
  }

  Future<FetchSupportDtos?> fetchSupports() async {
    _isLoading = true;
    notifyListeners();
    try {
      final fetchedSupports =
          await repository.fetchSupports(page, 300, filter: _filter);
      _support = fetchedSupports;

      notifyListeners();

      return fetchedSupports;
    } catch (e) {
      statusMessage = 'Error fetching supports: $e';

      throw (e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateSearchQuery(String query) {
    _SearchQuery = query;
    notifyListeners();
  }

  void setFilter(String filter) {
    _filter = filter;
    notifyListeners();
    fetchSupports();
  }
}
