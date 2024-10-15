import 'package:cms/data/models/data/fetch_allonsite_data.dart';
import 'package:cms/data/models/fetch_allonsite_model.dart';
import 'package:cms/domain/repositories/fetch_allonsite_repository.dart';
import 'package:flutter/material.dart';

class FetchaAllOnsiteProvider with ChangeNotifier {
  final FetchAllOnsiteRepository repository;
  FetchaAllOnsiteProvider({required this.repository});

  int page = 1;
  int pageSize = 10;
  String statusMessage = '';
  bool _isLoading = false;
  bool get isloading => _isLoading;
  String _searchQuery = '';

  String get searchQuery => _searchQuery;

  FetchALLOnsiteDtos? _onsite;
  FetchALLOnsiteDtos? get allonsites => _onsite;
  String _filter = '';
  String get filter => _filter;

  List<FetchAllOnsiteData> get filteredData {
    final viewData = _onsite?.data ?? [];
    if (_searchQuery.isEmpty && _filter.isEmpty) {
      return viewData;
    }

    final query = _searchQuery.toLowerCase();
    return viewData.where((data) {
      final matchesQuery =
          (data.customerName?.toLowerCase().contains(query) ?? false) ||
              (data.contactPerson?.toLowerCase().contains(query) ?? false) ||
              (data.status?.toLowerCase().contains(query) ?? false) ||
              (data.allocatedExe?.toLowerCase().contains(query) ?? false);
      final matchesFilter = _filter.isEmpty ||
          (data.status?.toLowerCase() == _filter.toLowerCase());
      return matchesQuery && matchesFilter;
    }).toList();
  }

  Future<FetchALLOnsiteDtos?> fetchallonsite() async {
    _isLoading = true;
    notifyListeners();
    try {
      final fetchallonsites =
          await repository.fetchallonsite(page, 300, filter: _filter);
      _onsite = fetchallonsites;
      notifyListeners();
      return fetchallonsites;
    } catch (e) {
      statusMessage = 'Error fetching supports: $e';

      throw (e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilter(String filter) {
    _filter = filter;
    notifyListeners();
    fetchallonsite();
  }
}
