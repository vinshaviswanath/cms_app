import 'package:cms/data/models/data/fetch_lead_data.dart';
import 'package:cms/data/models/fetch_lead_model.dart';
import 'package:flutter/material.dart';

import '../../domain/repositories/fetch_lead_repositories.dart';

class FetchLeadProvider with ChangeNotifier {
  final FetchLeadRepository repository;
  FetchLeadProvider({required this.repository});

  int page = 1;
  String statusMessage = '';
  bool _isLoading = false;
  bool get isloading => _isLoading;
  String _SearchQuery = "";
  String get searchQuery => _SearchQuery;
  FetchLeadDtos? _leads;
  FetchLeadDtos? get leads => _leads;
  String _filter = '';
  String get filter => _filter;

  List<FetchLeadData> get filterdData {
    final viewData = _leads?.data ?? [];
    if (_SearchQuery.isEmpty && _filter.isEmpty) {
      return viewData;
    }
    final query = _SearchQuery.toLowerCase();
    return viewData.where((data) {
      final matchesQuery =
          (data.companyName?.toLowerCase().contains(query) ?? false) ||
              (data.leadStatus?.toLowerCase().contains(query) ?? false) ||
              (data.productName?.toLowerCase().contains(query) ?? false) ||
              (data.productType?.toLowerCase().contains(query) ?? false) ||
              (data.contactPerson?.toLowerCase().contains(query) ?? false) ||
              (data.createdOn?.toLowerCase().contains(query) ?? false);
      final matchesFilter = _filter.isEmpty ||
          (data.leadStatus?.toLowerCase() == _filter.toLowerCase());

      return matchesQuery && matchesFilter;
    }).toList();
  }

  Future<FetchLeadDtos?> fetchLeads() async {
    _isLoading = true;
    notifyListeners();
    try {
      final fetchedLeads =
          await repository.fetchLeads(page, 300, filter: _filter);
      _leads = fetchedLeads;
      notifyListeners();
      return fetchedLeads;
    } catch (e) {
      statusMessage = 'Error fetching leads: $e';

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
    fetchLeads();
  }
}
